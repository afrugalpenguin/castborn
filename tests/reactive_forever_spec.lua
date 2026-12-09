-- Reactive abilities on Forever (#368): C_Spell answers, and secret answers count as not shown

require("tests.mocks.wow_api")
_G.RAID_CLASS_COLORS = {}

local secrets = setmetatable({}, { __mode = "k" })
local function secret() local s = {} secrets[s] = true return s end
_G.issecretvalue = function(v) return secrets[v] == true end

local spellNames = { [7384] = "Overpower", [6572] = "Revenge" }
local usable, cooldowns = {}, {}

_G.GetSpellInfo = function(id) return spellNames[id] end
_G.GetSpellTexture = function(id) return "Interface\\Icons\\" .. tostring(id) end
_G.UnitClass = function() return "Warrior", "WARRIOR" end
_G.C_Spell = {
    IsSpellUsable = function(name) return usable[name], false end,
    GetSpellCooldown = function(name) return cooldowns[name] end,
}

dofile("Core.lua")
Castborn.isForever = true
dofile("Data/SpellData.lua")
dofile("Modules/ReactiveTracker.lua")
dofile("Modules/ReactiveTracker_Forever.lua")

local RT = Castborn.ReactiveTracker

describe("Reactive tracker on Forever", function()
    before_each(function()
        usable, cooldowns = {}, {}
    end)

    it("is ready when usable with no cooldown", function()
        usable.Overpower = true
        assert.is_true(RT:IsReady("Overpower"))
    end)

    it("is not ready when not usable", function()
        usable.Overpower = false
        assert.is_false(RT:IsReady("Overpower"))
    end)

    it("is not ready on a real cooldown, read from the flags while the times are secret", function()
        usable.Revenge = true
        cooldowns.Revenge = { startTime = secret(), duration = secret(), isActive = true, isOnGCD = false }
        assert.is_false(RT:IsReady("Revenge"))
    end)

    it("stays ready during the global cooldown", function()
        usable.Revenge = true
        cooldowns.Revenge = { startTime = secret(), duration = secret(), isActive = true, isOnGCD = true }
        assert.is_true(RT:IsReady("Revenge"))
    end)

    it("is not ready when usability is secret", function()
        usable.Overpower = secret()
        assert.is_false(RT:IsReady("Overpower"))
    end)

    it("is not ready when the cooldown flags are secret", function()
        usable.Overpower = true
        cooldowns.Overpower = { isActive = secret(), isOnGCD = secret() }
        assert.is_false(RT:IsReady("Overpower"))
    end)

    it("does not error when C_Spell gives nothing back", function()
        usable.Overpower = nil
        assert.has_no.errors(function() RT:IsReady("Overpower") end)
        assert.is_false(RT:IsReady("Overpower"))
    end)
end)
