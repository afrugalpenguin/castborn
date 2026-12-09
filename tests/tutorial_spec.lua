require("tests.mocks.wow_api")
_G.RAID_CLASS_COLORS = {}
dofile("Core.lua")
dofile("Data/SpellData.lua")
dofile("Systems/ClassDefaults.lua")

local function shownIds(Tutorial)
    local ids = {}
    for i, step in ipairs(Tutorial.steps) do
        if Tutorial:IsStepShown(i) then ids[#ids + 1] = step.id end
    end
    return ids
end

local function indexOf(Tutorial, id)
    for i, step in ipairs(Tutorial.steps) do
        if step.id == id then return i end
    end
end

describe("Tutorial steps", function()
    local originalUnitClass, playerClass

    local function load(class, forever)
        playerClass = class
        Castborn.unavailableOptions = nil
        dofile("Systems/Tutorial.lua")
        if forever then
            dofile("Systems/Compat_Forever.lua")
            dofile("Systems/Tutorial_Forever.lua")
        end
        return Castborn.Tutorial
    end

    before_each(function()
        originalUnitClass = _G.UnitClass
        _G.UnitClass = function() return playerClass, playerClass end
    end)

    after_each(function()
        _G.UnitClass = originalUnitClass
        Castborn.unavailableOptions = nil
    end)

    describe("on TBC", function()
        it("shows a mage the steps a mage can use", function()
            assert.are.same({
                "welcome", "player_castbar", "castbar_companions", "cooldowns", "items",
                "other_castbars", "dots", "procs", "interrupt", "absorbs", "armour",
                "progress", "customise", "complete",
            }, shownIds(load("MAGE")))
        end)

        it("shows a paladin the swing timer, armour and seals, but no interrupt or absorbs", function()
            assert.are.same({
                "welcome", "player_castbar", "castbar_companions", "cooldowns", "items",
                "other_castbars", "dots", "procs", "swing", "armour", "seals",
                "progress", "customise", "complete",
            }, shownIds(load("PALADIN")))
        end)

        it("keeps the highlight colour in step text gold, not the old blue", function()
            for _, step in ipairs(load("PALADIN").steps) do
                for _, field in ipairs({ "description", "tip" }) do
                    local text = step[field] or ""
                    assert.is_nil(text:lower():find("88ddff"), step.id .. " " .. field)
                end
            end
        end)

        it("shows totems only to shamans", function()
            assert.is_true(load("SHAMAN"):IsStepShown(indexOf(Castborn.Tutorial, "totems")))
            assert.is_false(load("MAGE"):IsStepShown(indexOf(Castborn.Tutorial, "totems")))
        end)

        it("shows the armour step to a warrior, for the food reminder", function()
            assert.is_true(load("WARRIOR"):IsStepShown(indexOf(Castborn.Tutorial, "armour")))
        end)

        it("shows the reactive abilities step only to warriors, after armour", function()
            local T = load("WARRIOR")
            local ids = shownIds(T)
            assert.is_true(T:IsStepShown(indexOf(T, "reactive")))
            local armourAt
            for i, id in ipairs(ids) do
                if id == "armour" then armourAt = i end
            end
            assert.are.equal("reactive", ids[armourAt + 1])
            assert.is_false(load("MAGE"):IsStepShown(indexOf(Castborn.Tutorial, "reactive")))
            assert.is_false(load("PALADIN"):IsStepShown(indexOf(Castborn.Tutorial, "reactive")))
        end)

        it("drops the five-second rule checkbox for a warrior", function()
            local T = load("WARRIOR")
            assert.are.same({ "gcd" }, T:GetShownKeys(T.steps[indexOf(T, "castbar_companions")]))
        end)

        it("keeps both companion checkboxes for a mage", function()
            local T = load("MAGE")
            assert.are.same({ "fsr", "gcd" }, T:GetShownKeys(T.steps[indexOf(T, "castbar_companions")]))
        end)

        it("counts only shown steps", function()
            local T = load("MAGE")
            local position, total = T:GetStepPosition(indexOf(T, "complete"))
            assert.are.equal(14, total)
            assert.are.equal(14, position)
        end)
    end)

    describe("on Forever", function()
        it("shows a mage only modules Forever loads", function()
            assert.are.same({
                "welcome", "player_castbar", "castbar_companions", "cooldowns", "items",
                "other_castbars", "procs", "interrupt", "armour", "progress", "customise", "complete",
            }, shownIds(load("MAGE", true)))
        end)

        it("shows a paladin the swing timer and seal tracker", function()
            assert.are.same({
                "welcome", "player_castbar", "castbar_companions", "cooldowns", "items",
                "other_castbars", "procs", "swing", "armour", "seals", "progress", "customise", "complete",
            }, shownIds(load("PALADIN", true)))
        end)

        it("shows the proc step now Forever loads the proc tracker", function()
            local T = load("MAGE", true)
            assert.is_true(T:IsStepShown(indexOf(T, "procs")))
        end)

        it("keeps both companion checkboxes for a mage", function()
            local T = load("MAGE", true)
            assert.are.same({ "fsr", "gcd" }, T:GetShownKeys(T.steps[indexOf(T, "castbar_companions")]))
        end)

        it("shows the reactive abilities step to a warrior", function()
            local T = load("WARRIOR", true)
            assert.is_true(T:IsStepShown(indexOf(T, "reactive")))
        end)

        it("drops the five-second rule checkbox for a warrior", function()
            local T = load("WARRIOR", true)
            assert.are.same({ "gcd" }, T:GetShownKeys(T.steps[indexOf(T, "castbar_companions")]))
        end)

        it("numbers the steps out of those shown", function()
            local T = load("MAGE", true)
            local position, total = T:GetStepPosition(indexOf(T, "other_castbars"))
            assert.are.equal(6, position)
            assert.are.equal(12, total)
        end)

        it("describes the interrupt tracker without the lockout", function()
            local T = load("MAGE", true)
            local step = T.steps[indexOf(T, "interrupt")]
            assert.is_nil(step.description:lower():find("lockout"))
            assert.is_nil(step.tip:lower():find("locked out"))
        end)

        it("does not tell Forever paladins that Judgement ends the seal", function()
            local T = load("PALADIN", true)
            local step = T.steps[indexOf(T, "seals")]
            assert.is_nil(step.description:find("Judgement"))
        end)

        it("shows the Cooldown Text step only when that module is loaded", function()
            local T = load("MAGE", true)
            assert.is_false(T:IsStepShown(indexOf(T, "cooldowntext")))
            Castborn.CooldownText = {}
            local shown = T:IsStepShown(indexOf(T, "cooldowntext"))
            Castborn.CooldownText = nil
            assert.is_true(shown)
        end)

        it("says the armour reminder checks out of combat", function()
            local T = load("MAGE", true)
            local step = T.steps[indexOf(T, "armour")]
            assert.is_truthy(step.description:find("out of combat"))
        end)
    end)

    describe("progress panel step", function()
        after_each(function()
            Castborn.ProgressPanel = nil
        end)

        it("switches the panel on and off with its own checkbox", function()
            local T = load("MAGE")
            assert.are.same({ "progress" }, T:GetShownKeys(T.steps[indexOf(T, "progress")]))
        end)

        it("applies the panel's settings when toggled, so Blizzard's bars come back at once", function()
            local applied = 0
            Castborn.ProgressPanel = { ApplySettings = function() applied = applied + 1 end }
            local T = load("MAGE")
            T.steps[indexOf(T, "progress")].onToggle()
            assert.are.equal(1, applied)
        end)
    end)
end)
