-- Cooldown groups belong to the character (#364): saved per character at logout, restored at
-- login. Logins go through Core's real ADDON_LOADED handler; saved variables are deep-copied
-- between sessions, as the game writes and reads them.

require("tests.mocks.wow_api")
_G.RAID_CLASS_COLORS = {}
_G.UnitRace = function() return "Human", "Human" end
_G.GetSpellInfo = function() return nil end
_G.GetSpellTexture = function() return nil end
_G.GetSpellCooldown = function() return 0, 0 end
_G.GetInventoryItemID = function() return nil end

-- Record frames that ask for PLAYER_LOGOUT, so a logout can be fired
local logoutFrames = {}
local realCreateFrame = _G.CreateFrame
_G.CreateFrame = function(...)
    local f = realCreateFrame(...)
    local register = f.RegisterEvent
    f.RegisterEvent = function(self, event)
        if event == "PLAYER_LOGOUT" then logoutFrames[#logoutFrames + 1] = self end
        return register(self, event)
    end
    return f
end

dofile("Core.lua")
dofile("Systems/Anchoring.lua")
dofile("Systems/Profiles.lua")
dofile("Systems/ClassDefaults.lua")
dofile("Data/SpellData.lua")
dofile("Modules/CooldownGroup.lua")
dofile("Modules/CooldownTracker.lua")

Castborn.Anchoring.MakeDraggable = function() end

local CT = Castborn.CooldownTracker

local function playAs(name, class)
    _G.UnitName = function() return name end
    _G.UnitClass = function() return class, class end
    Castborn.playerInfo = nil
end

local function login(db)
    _G.CastbornDB = db
    local mainFrame = _G.CastbornMain
    mainFrame.scripts.OnEvent(mainFrame, "ADDON_LOADED", "Castborn")
end

-- Fire PLAYER_LOGOUT and return the saved variables as the next session reads them
local function logout()
    for _, f in ipairs(logoutFrames) do
        local handler = f.scripts.OnEvent
        if handler then handler(f, "PLAYER_LOGOUT") end
    end
    return Castborn:DeepCopy(CastbornDB)
end

-- What READY does for the spell lists, in load order: ClassDefaults, then CooldownTracker
local function ready()
    Castborn.ClassDefaults:ApplyFirstRunDefaults()
    CT:LoadDefaultSpells()
end

local function groupIds()
    local out = {}
    for i, g in ipairs(CT:GetGroups()) do out[i] = g.id end
    return out
end

local function spellIds(groupId)
    local out = {}
    for i, s in ipairs(CT:GetGroup(groupId).spells) do out[i] = s.spellId end
    return out
end

-- One shared set of groups, as every version before per-character groups left it
local function sharedShape()
    return {
        cooldowns = {
            enabled = true,
            loadedForClass = "PALADIN",
            defaultsLoaded = Castborn.version,
            nextGroupId = 3,
            groups = {
                { id = "main", name = "Main", spells = {
                    { spellId = 20271, name = "Judgement", enabled = true, custom = true },
                } },
                { id = "g1", name = "Utility", spells = {
                    { spellId = 1044, name = "Blessing of Freedom", enabled = true },
                } },
                { id = "g2", name = "Defensive", spells = {
                    { spellId = 642, name = "Divine Shield", enabled = true },
                } },
            },
        },
    }
end

before_each(function()
    playAs("Pally", "PALADIN")
end)

describe("Per-character cooldown groups", function()
    it("registers for PLAYER_LOGOUT", function()
        assert.is_true(#logoutFrames > 0)
    end)

    it("keeps the existing groups on a character's first login", function()
        login(sharedShape())
        assert.are.same({ "main", "g1", "g2" }, groupIds())
        assert.are.same({ 20271 }, spellIds("main"))
    end)

    it("saves the groups under the character at logout", function()
        login(sharedShape())
        local saved = logout()
        local mine = saved.characters["Pally-TestRealm"].cooldowns
        assert.are.equal(3, #mine.groups)
        assert.are.equal("Utility", mine.groups[2].name)
        assert.are.equal(3, mine.nextGroupId)
        assert.are.equal("PALADIN", mine.loadedForClass)
    end)

    it("gives a second character a copy it can change without touching the first", function()
        login(sharedShape())
        local saved = logout()

        -- The warrior's first login copies the groups, then removes one
        playAs("Warr", "WARRIOR")
        login(saved)
        assert.are.same({ "main", "g1", "g2" }, groupIds())
        assert.is_true(CT:RemoveGroup("g2"))
        CT:AddGroup("Rage")
        saved = logout()

        -- The paladin still has its own three groups
        playAs("Pally", "PALADIN")
        login(saved)
        assert.are.same({ "main", "g1", "g2" }, groupIds())
        assert.are.equal("Defensive", CT:GetGroup("g2").name)
        assert.are.same({ 642 }, spellIds("g2"))
        saved = logout()

        -- And the warrior gets its own back
        playAs("Warr", "WARRIOR")
        login(saved)
        assert.are.same({ "main", "g1", "g3" }, groupIds())
        assert.are.equal("Rage", CT:GetGroup("g3").name)
        assert.are.equal(4, CastbornDB.cooldowns.nextGroupId)
    end)

    it("drops another class's and race's default spells from every group, keeping custom ones", function()
        local db = sharedShape()
        local utility = db.cooldowns.groups[2].spells
        utility[#utility + 1] = { spellId = 853, name = "Hammer of Justice", enabled = true }
        utility[#utility + 1] = { spellId = 20600, name = "Perception", enabled = true }        -- Human racial
        utility[#utility + 1] = { spellId = 7744, name = "Will of the Forsaken", enabled = true } -- Undead racial
        utility[#utility + 1] = { spellId = 99999, name = "Something Custom", enabled = true, custom = true }
        login(db)
        local saved = logout()

        playAs("Warr", "WARRIOR")
        login(saved)
        CT:LoadDefaultSpells()

        assert.are.same({ 20600, 99999 }, spellIds("g1"))
        assert.are.same({}, spellIds("g2"))
        local main = spellIds("main")
        assert.are.equal(20271, main[#main], "custom Judgement is kept")
        for _, id in ipairs(main) do
            assert.are_not.equal(642, id)
        end
    end)

    it("keeps the paladin's own defaults on the paladin", function()
        login(sharedShape())
        CT:LoadDefaultSpells()
        assert.are.same({ 1044 }, spellIds("g1"))
        assert.are.same({ 642 }, spellIds("g2"))
    end)

    it("keeps a spell that is also this class's default", function()
        local db = sharedShape()
        -- Utility gets Recklessness (1719), a warrior default, and Deterrence (19263), a hunter's
        db.cooldowns.groups[2].spells = {
            { spellId = 1719, name = "Recklessness", enabled = true },
            { spellId = 19263, name = "Deterrence", enabled = true },
        }
        playAs("Warr", "WARRIOR")
        login(db)
        CT:LoadDefaultSpells()
        assert.are.same({ 1719 }, spellIds("g1"))
        assert.are.same({}, spellIds("g2"))
    end)

    it("keeps each character's class marker, so a class swap does not reload defaults every login", function()
        login(sharedShape())
        local saved = logout()
        playAs("Warr", "WARRIOR")
        login(saved)
        CastbornDB.cooldowns.loadedForClass = "WARRIOR"
        saved = logout()

        playAs("Pally", "PALADIN")
        login(saved)
        assert.are.equal("PALADIN", CastbornDB.cooldowns.loadedForClass)
    end)

    it("leaves other per-character data alone", function()
        local db = sharedShape()
        db.characters = { ["Pally-TestRealm"] = { trackedFactions = { 530 } } }
        login(db)
        local saved = logout()
        assert.are.same({ 530 }, saved.characters["Pally-TestRealm"].trackedFactions)
        assert.is_table(saved.characters["Pally-TestRealm"].cooldowns)
    end)

    it("gives the character a profile's groups when the profile is applied", function()
        login(sharedShape())
        CastbornDB.profiles.Solo = { cooldowns = { enabled = true, groups = {
            { id = "main", name = "Main", spells = {} },
        } } }
        Castborn.Profiles:ApplyProfile("Solo")
        local saved = logout()

        login(saved)
        assert.are.same({ "main" }, groupIds())
    end)

    it("does not put per-character groups into a saved profile", function()
        login(sharedShape())
        logout()
        Castborn.Profiles:SaveCurrentToProfile("Copy")
        assert.is_nil(CastbornDB.profiles.Copy.characters)
        assert.are.equal(3, #CastbornDB.profiles.Copy.cooldowns.groups)
    end)

    it("keeps a character's order and unticked spells after playing another class (#374)", function()
        login(sharedShape())
        ready()
        local main = CT:GetMainGroup().spells
        local reversed = {}
        for i = #main, 1, -1 do reversed[#reversed + 1] = main[i] end
        CT:GetMainGroup().spells = reversed
        reversed[1].enabled = false
        local order = spellIds("main")
        local saved = logout()

        playAs("Shammy", "SHAMAN")
        login(saved)
        ready()
        saved = logout()

        playAs("Pally", "PALADIN")
        login(saved)
        ready()
        assert.are.same(order, spellIds("main"))
        assert.is_false(CT:GetMainGroup().spells[1].enabled)
    end)
end)
