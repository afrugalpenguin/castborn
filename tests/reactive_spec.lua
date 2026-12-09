-- Reactive abilities (#368): Overpower and Revenge shown while usable and off cooldown (TBC)

require("tests.mocks.wow_api")
_G.RAID_CLASS_COLORS = {}

local spellNames = { [7384] = "Overpower", [6572] = "Revenge" }
local usable, cooldowns = {}, {}
local now = 100

_G.GetSpellInfo = function(id) return spellNames[id] end
_G.GetSpellTexture = function(id) return "Interface\\Icons\\" .. tostring(id) end
_G.IsUsableSpell = function(name) return usable[name] == true, false end
_G.GetSpellCooldown = function(name)
    local cd = cooldowns[name]
    if cd then return cd[1], cd[2], 1 end
    return 0, 0, 1
end
_G.GetTime = function() return now end
_G.UnitClass = function() return "Warrior", "WARRIOR" end

dofile("Core.lua")
dofile("Data/SpellData.lua")
dofile("Modules/ReactiveTracker.lua")

local RT = Castborn.ReactiveTracker

local function shownNames()
    local out = {}
    for i, spell in ipairs(RT:GetShownSpells(CastbornDB.reactive)) do out[i] = spell.name end
    return out
end

describe("Reactive tracker", function()
    before_each(function()
        _G.CastbornDB = {}
        Castborn:FireCallback("INIT")
        usable, cooldowns = {}, {}
    end)

    it("lists Overpower and Revenge for warriors", function()
        local names = {}
        for i, spell in ipairs(RT:GetClassSpells("WARRIOR")) do names[i] = spell.name end
        assert.are.same({ "Overpower", "Revenge" }, names)
    end)

    it("lists nothing for other classes", function()
        assert.are.same({}, RT:GetClassSpells("MAGE"))
    end)

    it("shows nothing while neither ability is usable", function()
        assert.are.same({}, shownNames())
    end)

    it("shows an ability while it is usable", function()
        usable.Overpower = true
        assert.are.same({ "Overpower" }, shownNames())
    end)

    it("shows both, in list order", function()
        usable.Revenge, usable.Overpower = true, true
        assert.are.same({ "Overpower", "Revenge" }, shownNames())
    end)

    it("hides an ability on a real cooldown", function()
        usable.Revenge = true
        cooldowns.Revenge = { now - 1, 5 }
        assert.are.same({}, shownNames())
    end)

    it("keeps showing an ability during the global cooldown", function()
        usable.Overpower = true
        cooldowns.Overpower = { now, 1.5 }
        assert.are.same({ "Overpower" }, shownNames())
    end)

    it("never shows an ability the player unticked", function()
        usable.Overpower, usable.Revenge = true, true
        CastbornDB.reactive.spells.Revenge = false
        assert.are.same({ "Overpower" }, shownNames())
    end)

    it("queries by the client's spell name, so every rank counts", function()
        spellNames[7384] = "Overpower (client)"
        usable["Overpower (client)"] = true
        assert.are.same({ "Overpower" }, shownNames())
        spellNames[7384] = "Overpower"
    end)

    it("starts enabled with every ability ticked", function()
        assert.is_true(CastbornDB.reactive.enabled)
        assert.are.same({}, CastbornDB.reactive.spells)
    end)
end)
