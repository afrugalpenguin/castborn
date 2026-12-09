-- Modules/ReactiveTracker.lua
-- Overpower and Revenge, shown while they are usable. Neither puts a buff on the player, so
-- the proc tracker cannot see them; being usable (and off cooldown) is the window itself.
local ReactiveTracker = {}
Castborn.ReactiveTracker = ReactiveTracker

local CB = Castborn

local frame = nil
local icons = {}
local testModeActive = false

local SPACING = 4

local defaults = {
    enabled = true,
    iconSize = 40,
    point = "CENTER",
    xPct = 0,
    yPct = -0.12,
    spells = {},   -- [name] = false for abilities the player unticked
}

--------------------------------------------------------------------------------
-- Spells
--------------------------------------------------------------------------------

function ReactiveTracker:GetClassSpells(class)
    local data = Castborn.SpellData
    if not data or not data.reactive then return {} end
    return data:GetReactive(class)
end

-- The name this client knows the spell by, which covers every rank
function ReactiveTracker:GetQueryName(spell)
    return GetSpellInfo(spell.spellId) or spell.name
end

--------------------------------------------------------------------------------
-- Seams over spell state; ReactiveTracker_Forever.lua overrides them
--------------------------------------------------------------------------------

function ReactiveTracker:IsUsable(name)
    if not IsUsableSpell then return false end
    return IsUsableSpell(name) and true or false
end

-- A real cooldown, not the global one
function ReactiveTracker:IsOnCooldown(name)
    local _, duration = GetSpellCooldown(name)
    return duration ~= nil and duration > 1.5
end

function ReactiveTracker:IsReady(name)
    return self:IsUsable(name) and not self:IsOnCooldown(name)
end

-- The ticked spells that are ready, in list order
function ReactiveTracker:GetShownSpells(db)
    local shown = {}
    local unticked = db.spells or {}
    for _, spell in ipairs(self:GetClassSpells(CB:GetPlayerInfo().class)) do
        if unticked[spell.name] ~= false and self:IsReady(self:GetQueryName(spell)) then
            shown[#shown + 1] = spell
        end
    end
    return shown
end

--------------------------------------------------------------------------------
-- Display
--------------------------------------------------------------------------------

local function GetIcon(i)
    if not icons[i] then
        local masqueGroup = Castborn.Masque and Castborn.Masque.enabled and Castborn.Masque.groups.reactive or nil
        local size = CB.db.reactive.iconSize or 40
        local f = Castborn:CreateMasqueButton(frame, "Castborn_Reactive" .. i, size, masqueGroup, {
            clickThrough = true,
        })
        if f.cooldown then f.cooldown:Hide() end
        icons[i] = f
    end
    return icons[i]
end

-- Shown spells packed from the left; the frame keeps the width of every ability
local function Layout(spells)
    local size = CB.db.reactive.iconSize or 40
    for i, spell in ipairs(spells) do
        local f = GetIcon(i)
        f:SetSize(size, size)
        f:ClearAllPoints()
        f:SetPoint("LEFT", frame, "LEFT", (i - 1) * (size + SPACING), 0)
        if f.shownSpellId ~= spell.spellId then
            f.icon:SetTexture(GetSpellTexture(spell.spellId))
            f.shownSpellId = spell.spellId
        end
        f:Show()
    end
    for i = #spells + 1, #icons do
        icons[i]:Hide()
    end
end

local function SizeFrame()
    local db = CB.db.reactive
    local size = db.iconSize or 40
    local count = math.max(1, #ReactiveTracker:GetClassSpells(CB:GetPlayerInfo().class))
    frame:SetSize(count * size + (count - 1) * SPACING, size)
end

function ReactiveTracker:Refresh()
    if not frame or testModeActive then return end
    local db = CB.db.reactive
    if not db or not db.enabled then
        Layout({})
        return
    end
    Layout(self:GetShownSpells(db))
end

local function CreateTrackerFrame()
    local db = CB.db.reactive
    local f = CreateFrame("Frame", "Castborn_ReactiveTracker", UIParent)
    f:SetFrameStrata("MEDIUM")
    frame = f
    SizeFrame()
    if Castborn.Anchoring then
        Castborn.Anchoring:MakeDraggable(f, db, nil, "Reactive Abilities")
    end
    CB:ApplyPosition(f, "reactive")
    return f
end

-- Called by the options page when a setting changes
function ReactiveTracker:ApplySettings()
    if not frame then return end
    SizeFrame()
    for _, f in ipairs(icons) do
        local size = CB.db.reactive.iconSize or 40
        f:SetSize(size, size)
    end
    if Castborn.Masque and Castborn.Masque.enabled then
        Castborn.Masque:ReSkin("reactive")
    end
    if testModeActive then
        CB:TestReactive()
    else
        self:Refresh()
    end
end

--------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------

CB:RegisterCallback("INIT", function()
    CastbornDB.reactive = CB:MergeDefaults(CastbornDB.reactive or {}, defaults)
end)

CB:RegisterCallback("READY", function()
    if #ReactiveTracker:GetClassSpells(CB:GetPlayerInfo().class) == 0 then return end

    CreateTrackerFrame()
    CB:CreateThrottledUpdater(0.1, function() ReactiveTracker:Refresh() end)
    ReactiveTracker:Refresh()

    CB.TestManager:Register("ReactiveTracker",
        function() CB:TestReactive() end,
        function() CB:EndTestReactive() end
    )
end)

--------------------------------------------------------------------------------
-- Test Mode
--------------------------------------------------------------------------------

function CB:TestReactive()
    if not frame then return end
    testModeActive = true
    Layout(ReactiveTracker:GetClassSpells(CB:GetPlayerInfo().class))
end

function CB:EndTestReactive()
    testModeActive = false
    ReactiveTracker:Refresh()
end

Castborn:RegisterModule("ReactiveTracker", ReactiveTracker)
