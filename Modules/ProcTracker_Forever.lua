--[[
    Castborn - proc tracker on Forever
    Loaded only by Castborn_Camelot.toc, in place of ProcTracker.lua.

    Forever hides buff data from addons in combat, so Castborn never reads a proc. Blizzard's
    AuraContainer (CustomAuraContainerTemplate) draws the player's buffs into frames Castborn
    provides, filtered by spell ID: one auto-packing group inside Castborn's own strip, laid out
    as the TBC tracker lays out its icons. Nothing can be read back from it, and its buttons are
    restricted proxies, so their parts are kept here rather than on the buttons.

    Out of combat, where buffs are readable, a tracked proc's real spell ID is learned by name
    and added to the filter, so an ID this list gets wrong corrects itself.
]]

local ProcTracker = {}
Castborn.ProcTracker = ProcTracker

local GROUP_KEY = "procs"
local MAX_PROCS = 8

-- Forever buff IDs (not the talents'), from ForeverDB's spell data (foreverdb.net), build
-- 1.60.1.70888. Season of Discovery spells left in the client but taught by nothing on Forever
-- (Icy Veins, Hot Streak, Backdraft, Surge of Light, Lock and Load, Blood Surge, The Art of War)
-- are left out. Names must match the buff's name, which is what learning matches on, so an ID
-- that turns out wrong corrects itself the first time the proc is seen out of combat.
-- "matched by name" = the talent is scripted on the server, so the data has no talent-to-buff link.
ProcTracker.classProcs = {
    MAGE = {
        { spellId = 12536, name = "Clearcasting" },       -- Arcane Concentration
        { spellId = 12042, name = "Arcane Power" },
        { spellId = 12043, name = "Presence of Mind" },
        { spellId = 28682, name = "Combustion" },
        { spellId = 400589, name = "Missile Barrage" },
        { spellId = 1326083, name = "Missile Barrage" },  -- Forever variant, same buff name
        { spellId = 400625, name = "Heating Up" },        -- replaces Hot Streak; matched by name
        { spellId = 400669, name = "Fingers of Frost" },  -- two charges; matched by name
        { spellId = 400670, name = "Fingers of Frost" },  -- one charge
        { spellId = 400573, name = "Arcane Blast" },      -- stacking self-buff
    },
    WARLOCK = {
        { spellId = 17941, name = "Shadow Trance" },      -- Nightfall; matched by name
        { spellId = 440873, name = "Decimation" },        -- matched by name
        { spellId = 1242853, name = "Soul Harvest" },     -- matched by name
        { spellId = 18288, name = "Amplify Curse" },
        { spellId = 18708, name = "Fel Domination" },
        { spellId = 1293816, name = "Shadow" },           -- Shadow and Flame; matched by name
        { spellId = 426311, name = "Flame" },             -- Shadow and Flame; matched by name
    },
    PRIEST = {
        { spellId = 14751, name = "Inner Focus" },
        { spellId = 15271, name = "Spirit Tap" },
        { spellId = 1284536, name = "Holy Purpose" },     -- from the Searing Light talent
        { spellId = 27828, name = "Focused Casting" },    -- Martyrdom
        { spellId = 1326168, name = "Dark Inspiration" }, -- matched by name
        { spellId = 10060, name = "Power Infusion" },
        { spellId = 27813, name = "Blessed Recovery" },
    },
    DRUID = {
        { spellId = 16870, name = "Clearcasting" },       -- Omen of Clarity
        { spellId = 16886, name = "Nature's Grace" },
        { spellId = 17116, name = "Nature's Swiftness" },
        { spellId = 408255, name = "Eclipse" },           -- matched by name
        { spellId = 1330763, name = "Poised" },
    },
    SHAMAN = {
        { spellId = 16246, name = "Clearcasting" },       -- Elemental Focus
        { spellId = 16188, name = "Nature's Swiftness" },
        { spellId = 16257, name = "Flurry" },             -- one ID for every rank
        { spellId = 408505, name = "Maelstrom Weapon" },
        { spellId = 30165, name = "Elemental Devastation" }, -- matched by name
        { spellId = 16166, name = "Lightning Mastery" },
        { spellId = 425336, name = "Rage of the Farseer" },
        { spellId = 1238931, name = "Improved Stormstrike" }, -- matched by name
    },
    PALADIN = {
        { spellId = 20050, name = "Vengeance" },          -- every talent rank puts 20050 on you
        { spellId = 20216, name = "Divine Favor" },
        -- No seals: on Forever Seal of Command is an ordinary seal, and the seal tracker shows seals
        { spellId = 437063, name = "Infusion of Light" }, -- matched by name
        { spellId = 20128, name = "Redoubt" },            -- matched by name
        { spellId = 1326084, name = "Reckoning" },        -- matched by name
        { spellId = 1311033, name = "Iron Creed" },
        { spellId = 1328551, name = "Shieldsworn" },      -- matched by name
        { spellId = 20925, name = "Holy Shield" },
        { spellId = 20927, name = "Holy Shield" },
        { spellId = 20928, name = "Holy Shield" },
        { spellId = 1239570, name = "Holy Shield" },
        -- Unsealed Wrath: one stacking buff per stored seal; matched by name
        { spellId = 1311704, name = "Echo of Righteousness" },
        { spellId = 1311703, name = "Echo of Command" },
        { spellId = 1311701, name = "Echo of Fury" },
        { spellId = 1311705, name = "Echo of Justice" },
        { spellId = 1328206, name = "Echo of Wisdom" },
        { spellId = 1328198, name = "Echo of Light" },
    },
    HUNTER = {
        { spellId = 6150, name = "Quick Shots" },         -- Aspect of the Hawk
        { spellId = 1299448, name = "Quick Strikes" },    -- Aspect of the Beast
        { spellId = 3045, name = "Rapid Fire" },
        { spellId = 415407, name = "Rapid Killing" },     -- matched by name
        { spellId = 1310726, name = "Expose Prey" },
        { spellId = 1310687, name = "Sniper Shot" },
        { spellId = 1242688, name = "Resourcefulness" },
        { spellId = 1242512, name = "Rapid Recuperation" }, -- matched by name
        { spellId = 1317257, name = "Strider Kick" },
        { spellId = 19263, name = "Deterrence" },
    },
    WARRIOR = {
        { spellId = 12880, name = "Enrage" },             -- one ID for every rank
        { spellId = 12966, name = "Flurry" },             -- one ID for every rank
        { spellId = 12328, name = "Death Wish" },         -- 12292 and 12328 swapped from TBC
        { spellId = 12292, name = "Sweeping Strikes" },
        { spellId = 1719, name = "Recklessness" },
        -- No Overpower: no buff appears when it lights up, and the glow event never reaches addons (#366)
        { spellId = 1329555, name = "Reckless Swings" },
        { spellId = 1289681, name = "Bloodthrill" },      -- matched by name
        { spellId = 1323969, name = "Gore Drinker" },
        { spellId = 402975, name = "Victorious" },        -- Victory Rush; unconfirmed on Forever
        { spellId = 23881, name = "Bloodthirst" },        -- movement speed, one ID per rank
        { spellId = 23892, name = "Bloodthirst" },
        { spellId = 23893, name = "Bloodthirst" },
        { spellId = 23894, name = "Bloodthirst" },
        { spellId = 18499, name = "Berserker Rage" },
    },
    ROGUE = {
        { spellId = 13750, name = "Adrenaline Rush" },
        { spellId = 13877, name = "Blade Flurry" },
        { spellId = 5171, name = "Slice and Dice" },
        { spellId = 6774, name = "Slice and Dice" },
        { spellId = 14177, name = "Cold Blood" },
        { spellId = 14143, name = "Remorseless" },        -- matched by name
        { spellId = 1310703, name = "Venom" },
        { spellId = 14278, name = "Ghostly Strike" },     -- dodge
        { spellId = 1329326, name = "Ghostly Strike" },   -- next opener needs no Stealth
        { spellId = 1330741, name = "Poised" },
        { spellId = 1329282, name = "Quick Getaway" },
        { spellId = 2983, name = "Sprint" },
        { spellId = 8696, name = "Sprint" },
        { spellId = 11305, name = "Sprint" },
        { spellId = 5277, name = "Evasion" },
    },
}

-- Trinket and other non-class procs, shared across classes. The TBC ones (Quagmirran's Eye,
-- Robe of the Elder Scribes) are not on Forever.
ProcTracker.sharedProcs = {}

-- As on TBC, so the options page and profiles work the same
local defaults = {
    enabled = true,
    width = 200,
    iconSize = 28,
    spacing = 4,
    iconsPerRow = 10,
    orientation = "HORIZONTAL",
    growDirection = "RIGHT",
    point = "CENTER",
    x = 0,
    y = -255,
    xPct = 0,
    yPct = -0.237,
    showDuration = true,
    showStacks = true,
    showGlow = true,
    showTrinketProcs = true,
    trackedSpells = {},
    anchored = false,
    learnedIds = {},
    disabledProcs = {},   -- names the player switched off
    customProcs = {},     -- spells the player added: { spellId, name }
}

ProcTracker.status = "not built"
ProcTracker.masqueStatus = "not tried"

local strip              -- Castborn_ProcTracker, Castborn's own draggable frame
local container          -- Blizzard's AuraContainer, inside the strip
local buttonParts = {}   -- { button, icon, border, duration, stacks, glow, glowAnim } per button
local testFrames = {}
local testActive = false
local filterPending = false

local function isSecret(v)
    return issecretvalue ~= nil and issecretvalue(v)
end

local function InCombat()
    return (InCombatLockdown and InCombatLockdown()) or (UnitAffectingCombat and UnitAffectingCombat("player"))
end

local function DB() return CastbornDB.procs end

--------------------------------------------------------------------------------
-- Layout: the TBC tracker's rules, in Blizzard's flow layout terms
--------------------------------------------------------------------------------

-- Horizontal: Left grows left, Centre is a centred row, anything else grows right; one row.
-- Vertical: Up grows up, anything else down, a new column every iconsPerRow icons.
-- point is where the container sits in the strip, flowAnchor where icons start in the container.
function ProcTracker.GetLayout(db)
    local axis, dir = AnchorUtil.FlowLayoutAxis, AnchorUtil.FlowDirection
    local size = db.iconSize or 28
    local spacing = db.spacing or 4
    local grow = db.growDirection or "RIGHT"
    local layout = {
        elementWidth = size,
        elementHeight = size,
        elementSpacing = spacing,
        lineSpacing = spacing,
        maxLineSize = math.huge,
    }

    if db.orientation == "VERTICAL" then
        local perColumn = db.iconsPerRow or 10
        layout.axis = axis.Vertical
        layout.horizontal = dir.Right
        layout.maxLineSize = perColumn * size + (perColumn - 1) * spacing
        if grow == "UP" then
            layout.vertical, layout.point, layout.flowAnchor = dir.Up, "BOTTOMLEFT", "BOTTOMLEFT"
        else
            layout.vertical, layout.point, layout.flowAnchor = dir.Down, "TOPLEFT", "TOPLEFT"
        end
        return layout
    end

    layout.axis = axis.Horizontal
    layout.vertical = dir.Down
    if grow == "LEFT" then
        layout.horizontal, layout.point, layout.flowAnchor = dir.Left, "RIGHT", "TOPRIGHT"
    elseif grow == "CENTRE" then
        layout.horizontal, layout.point, layout.flowAnchor = dir.Right, "CENTER", "TOPLEFT"
    else
        layout.horizontal, layout.point, layout.flowAnchor = dir.Right, "LEFT", "TOPLEFT"
    end
    return layout
end

local function GroupLayout(layout)
    return {
        elementSpacing = layout.elementSpacing,
        lineSpacing = layout.lineSpacing,
        elementWidth = layout.elementWidth,
        elementHeight = layout.elementHeight,
    }
end

local function ApplyContainerLayout(layout)
    container:SetFlowLayoutAxis(layout.axis)
    container:SetFlowLayoutAnchorPoint(layout.flowAnchor)
    container:SetFlowLayoutGrowthDirection(layout.horizontal, layout.vertical)
    container:SetFlowLayoutMaximumLineSize(layout.maxLineSize)
    container:ClearAllPoints()
    container:SetPoint(layout.point, strip, layout.point, 0, 0)
end

--------------------------------------------------------------------------------
-- Tracked spells and the filter
--------------------------------------------------------------------------------

local function TrackedNames()
    local names = {}
    for _, spell in ipairs(Castborn:GetActiveProcSpells(DB())) do names[spell.name] = true end
    return names
end

-- Every tracked ID plus the IDs learned for tracked names, as Blizzard's lookup table
function ProcTracker:GetFilterIds()
    local db = DB()
    local ids = {}
    for _, spell in ipairs(Castborn:GetActiveProcSpells(db)) do
        ids[spell.spellId] = true
        for id in pairs((db.learnedIds or {})[spell.name] or {}) do ids[id] = true end
    end
    return ids
end

local function HasIds(ids)
    return next(ids) ~= nil
end

-- The group shows only while the module is on, not in test mode, and with something to match
-- (an empty filter is never handed over, in case Blizzard reads it as "anything")
local function ApplyEnabled()
    if not container then return end
    local on = DB().enabled and not testActive and HasIds(ProcTracker:GetFilterIds())
    pcall(container.SetAuraGroupEnabled, container, GROUP_KEY, on and true or false)
end

-- The player switched a proc on or off, or added or removed one (from the options)
function ProcTracker:RefreshProcList()
    self:RefreshFilter()
end

-- Hand the filter over straight away, in combat too. If the game refuses it in combat, try
-- again when combat ends (PLAYER_REGEN_ENABLED).
function ProcTracker:RefreshFilter()
    if not container then return end
    local ids = self:GetFilterIds()
    local ok = true
    if HasIds(ids) then
        ok = pcall(container.SetAuraGroupCandidateFilters, container, GROUP_KEY, { includeSpellIDs = ids })
    end
    filterPending = (not ok) and InCombat() or false
    ApplyEnabled()
end

-- Load the class list on first run or a class change; otherwise drop entries whose name left the
-- list or whose ID changed, and add new ones. The same rules as the TBC tracker.
local function LoadClassList(db, playerClass)
    local classList = ProcTracker.classProcs[playerClass]
    local needsReload = #(db.trackedSpells or {}) == 0 or db.loadedForClass ~= playerClass
    if needsReload then
        db.trackedSpells = {}
        if classList then
            for _, spell in ipairs(classList) do
                db.trackedSpells[#db.trackedSpells + 1] = { spellId = spell.spellId, name = spell.name }
            end
        end
        db.loadedForClass = playerClass
    elseif classList then
        -- A name can carry several IDs (ranks, or variants that share a buff name)
        local canonical = {}
        for _, spell in ipairs(classList) do
            canonical[spell.name] = canonical[spell.name] or {}
            canonical[spell.name][spell.spellId] = true
        end
        local shared = {}
        for _, spell in ipairs(ProcTracker.sharedProcs) do shared[spell.spellId] = true end
        for i = #db.trackedSpells, 1, -1 do
            local saved = db.trackedSpells[i]
            if not shared[saved.spellId] and not (canonical[saved.name] or {})[saved.spellId] then
                table.remove(db.trackedSpells, i)
            end
        end
        local existing = {}
        for _, spell in ipairs(db.trackedSpells) do existing[spell.spellId] = true end
        for _, spell in ipairs(classList) do
            if not existing[spell.spellId] then
                db.trackedSpells[#db.trackedSpells + 1] = { spellId = spell.spellId, name = spell.name }
            end
        end
    end
end

local function ApplyTrinketProcs(db)
    local shared = {}
    for _, spell in ipairs(ProcTracker.sharedProcs) do shared[spell.spellId] = spell end
    for i = #db.trackedSpells, 1, -1 do
        if shared[db.trackedSpells[i].spellId] then table.remove(db.trackedSpells, i) end
    end
    if db.showTrinketProcs then
        for _, spell in ipairs(ProcTracker.sharedProcs) do
            db.trackedSpells[#db.trackedSpells + 1] = { spellId = spell.spellId, name = spell.name }
        end
    end
end

function ProcTracker:SetTrinketProcs(enabled)
    local db = DB()
    db.showTrinketProcs = enabled and true or false
    ApplyTrinketProcs(db)
    self:RefreshFilter()
end

--------------------------------------------------------------------------------
-- Learning IDs out of combat
--------------------------------------------------------------------------------

-- A readable buff whose name is tracked: remember its ID. True when that is new.
local function LearnFrom(aura, names)
    if type(aura) ~= "table" or isSecret(aura) then return false end
    local name, id = aura.name, aura.spellId
    if isSecret(name) or isSecret(id) or type(id) ~= "number" or not names[name] then return false end
    if ProcTracker:GetFilterIds()[id] then return false end
    local learned = DB().learnedIds
    learned[name] = learned[name] or {}
    learned[name][id] = true
    return true
end

-- Every buff by index, under pcall: reads are blocked in dungeons even out of combat
local function ScanAll(names)
    local fn = C_UnitAuras and C_UnitAuras.GetAuraDataByIndex
    if not fn then return false end
    local changed = false
    for i = 1, 40 do
        local ok, aura = pcall(fn, "player", i, "HELPFUL")
        if not ok or not aura then break end
        if LearnFrom(aura, names) then changed = true end
    end
    return changed
end

function ProcTracker:OnEvent(event, unit, info)
    if event == "PLAYER_REGEN_ENABLED" then
        if filterPending then self:RefreshFilter() end
        return
    end
    if event ~= "UNIT_AURA" or unit ~= "player" or InCombat() then return end
    if type(info) ~= "table" or isSecret(info) then return end

    local names = TrackedNames()
    local changed = false
    local full, added = info.isFullUpdate, info.addedAuras
    if isSecret(full) or isSecret(added) then return end
    if full then
        changed = ScanAll(names)
    elseif type(added) == "table" then
        for _, aura in ipairs(added) do
            if LearnFrom(aura, names) then changed = true end
        end
    end
    if changed then self:RefreshFilter() end
end

--------------------------------------------------------------------------------
-- Buttons: Castborn's parts, filled in by Blizzard
--------------------------------------------------------------------------------

local function ApplyButtonOptions(parts)
    local db = DB()
    local b = parts.button
    if db.showDuration then
        pcall(b.SetDurationText, b, parts.duration)
    else
        pcall(b.ClearDurationText, b)
    end
    if db.showStacks ~= false then
        pcall(b.SetApplicationCount, b, parts.stacks)
    else
        pcall(b.ClearApplicationCount, b)
    end
    if parts.glowAnim then
        if db.showGlow then
            pcall(b.AddAuraShownAnimation, b, parts.glowAnim)
        else
            pcall(b.RemoveAuraShownAnimation, b, parts.glowAnim)
        end
    end
end

-- Timer and stack count text follow the icon size (14 and 17 at the default 28)
function ProcTracker.GetTextSizes(iconSize)
    local size = iconSize or 28
    return math.max(9, math.floor(size * 0.5 + 0.5)), math.max(10, math.floor(size * 0.6 + 0.5))
end

local function SizeText(fs, size)
    pcall(fs.SetFont, fs, Castborn:GetBarFont(), size, "OUTLINE")
    Castborn:RegisterFontString(fs, size, "OUTLINE")
end

ProcTracker.sizeStatus = "not tried"

-- Before Masque sees the button: Masque scales its skin to the button's size when it is added
local function SetButtonSize(parts)
    local size = DB().iconSize or 28
    local ok, err = pcall(parts.button.SetSize, parts.button, size, size)
    ProcTracker.sizeStatus = ok and "ok" or ("error: " .. tostring(err))
end

-- Blizzard's buttons report a secret size, so Masque keeps its old one unless told
local function SizeMasqueSkin(parts)
    local masque = Castborn.Masque
    local group = masque and masque.enabled and masque.groups and masque.groups.buffs
    if not (group and group.SetFrameSize) then return end
    local size = DB().iconSize or 28
    pcall(group.SetFrameSize, group, size, size, parts.button, true)
end

local function SizeButton(parts)
    SetButtonSize(parts)
    SizeMasqueSkin(parts)
    local timer, stacks = ProcTracker.GetTextSizes(DB().iconSize or 28)
    SizeText(parts.duration, timer)
    SizeText(parts.stacks, stacks)
end

-- For tests and /cbapi
function ProcTracker.GetButtonParts()
    return buttonParts
end

-- Called by Blizzard for each button it creates; also exposed for tests
function ProcTracker.InitButton(b)
    local parts = { button = b }

    parts.icon = b:CreateTexture(nil, "ARTWORK")
    parts.icon:SetAllPoints()
    parts.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    pcall(b.SetIcon, b, parts.icon)

    -- The Masque border, as on Castborn's other buttons; hidden without Masque
    parts.border = b:CreateTexture(nil, "BORDER")
    parts.border:SetPoint("TOPLEFT", -1, 1)
    parts.border:SetPoint("BOTTOMRIGHT", 1, -1)
    parts.border:SetColorTexture(0.3, 0.3, 0.3, 1)
    parts.border:Hide()

    -- Sized by SizeButton, after Masque, so a skin cannot shrink them
    -- Under the icon: Masque places the stack count in the bottom-right corner
    parts.duration = b:CreateFontString(nil, "OVERLAY")
    parts.duration:SetPoint("TOP", b, "BOTTOM", 0, -1)

    parts.stacks = b:CreateFontString(nil, "OVERLAY")
    parts.stacks:SetPoint("BOTTOMRIGHT", -1, 1)

    -- Blizzard plays this while the proc is up, as the TBC tracker pulses its glow
    parts.glow = b:CreateTexture(nil, "OVERLAY")
    parts.glow:SetTexture("Interface\\SpellActivationOverlay\\IconAlert")
    parts.glow:SetTexCoord(0.00781250, 0.50781250, 0.27734375, 0.52734375)
    parts.glow:SetBlendMode("ADD")
    parts.glow:SetPoint("TOPLEFT", -6, 6)
    parts.glow:SetPoint("BOTTOMRIGHT", 6, -6)
    parts.glow:SetVertexColor(1, 0.8, 0.2, 1)
    parts.glow:SetAlpha(0)
    local anim = parts.glow:CreateAnimationGroup()
    if anim then
        anim:SetLooping("BOUNCE")
        local fade = anim:CreateAnimation("Alpha")
        fade:SetFromAlpha(0.8)
        fade:SetToAlpha(0.3)
        fade:SetDuration(0.8)
        parts.glowAnim = anim
    end

    SetButtonSize(parts)

    -- Masque may be refused by Blizzard's button: fall back to the plain look
    local masque = Castborn.Masque
    if masque and masque.enabled then
        local ok, err = pcall(masque.AddButton, masque, "buffs", b,
            { Icon = parts.icon, Normal = parts.border, Count = parts.stacks })
        if ok then
            parts.border:Show()
            ProcTracker.masqueStatus = "ok"
        else
            parts.border:Hide()
            ProcTracker.masqueStatus = "error: " .. tostring(err)
        end
    else
        ProcTracker.masqueStatus = "not installed"
    end

    SizeButton(parts)
    ApplyButtonOptions(parts)
    buttonParts[#buttonParts + 1] = parts
end

-- Show Timers / Stacks / Proc Glow changed (called by the options page when present)
function ProcTracker:RefreshOptions()
    for _, parts in ipairs(buttonParts) do ApplyButtonOptions(parts) end
end

--------------------------------------------------------------------------------
-- Frames
--------------------------------------------------------------------------------

local function CreateStrip()
    local db = DB()
    strip = CreateFrame("Frame", "Castborn_ProcTracker", UIParent)
    strip:SetSize(db.width or 200, (db.iconSize or 28) + 4)
    strip:SetPoint(db.point, UIParent, db.point, db.x, db.y)
    if Castborn.Anchoring then
        Castborn.Anchoring:MakeDraggable(strip, db, function()
            CastbornDB.procs.anchored = false
        end, "Procs Tracker")
    end
    if not db.anchored then
        Castborn:ApplyPosition(strip, "procs")
    end
    strip:SetShown(db.enabled and true or false)
end

-- Built once, out of combat; reports why if this client has no AuraContainer
function ProcTracker:BuildContainer()
    local ok, err = pcall(function()
        local db = DB()
        local layout = ProcTracker.GetLayout(db)
        container = CreateFrame("AuraContainer", nil, strip, "CustomAuraContainerTemplate")
        container:SetUnit("player")
        ApplyContainerLayout(layout)
        local ids = self:GetFilterIds()
        container:AddAuraGroup(GROUP_KEY, "HELPFUL", {
            maxFrameCount = MAX_PROCS,
            candidateFilters = HasIds(ids) and { includeSpellIDs = ids } or nil,
            initializeFrame = ProcTracker.InitButton,
            layout = GroupLayout(layout),
        })
        container:SetEnabled(true)
    end)
    if ok then
        self.status = "ok"
        ApplyEnabled()
    else
        container = nil
        self.status = "unavailable: " .. tostring(err)
    end
end

function ProcTracker:UpdateLayout()
    if not strip then return end
    local db = DB()
    strip:SetHeight((db.iconSize or 28) + 4)
    if not container then return end
    local layout = ProcTracker.GetLayout(db)
    pcall(ApplyContainerLayout, layout)
    pcall(container.SetAuraGroupLayout, container, GROUP_KEY, GroupLayout(layout))
    for _, parts in ipairs(buttonParts) do SizeButton(parts) end
    -- Masque fitted the skin to the old size
    local masque = Castborn.Masque
    if masque and masque.enabled and masque.ReSkin then
        pcall(masque.ReSkin, masque, "buffs")
    end
end

--------------------------------------------------------------------------------
-- Test mode: sample icons in Castborn's own buttons
--------------------------------------------------------------------------------

local function TestFrame(i)
    if not testFrames[i] then
        local masqueGroup = Castborn.Masque and Castborn.Masque.enabled and Castborn.Masque.groups.buffs or nil
        local f = Castborn:CreateMasqueButton(strip, "Castborn_Proc" .. i, DB().iconSize or 28, masqueGroup, {
            iconLevel = 1,
            clickThrough = true,
        })
        f.cooldown:Hide()
        f.duration = f:CreateFontString(nil, "OVERLAY")
        f.duration:SetFont(Castborn:GetBarFont(), 10, "OUTLINE")
        f.duration:SetPoint("TOP", f, "BOTTOM", 0, -1)
        testFrames[i] = f
    end
    return testFrames[i]
end

function Castborn:TestProcs()
    if not strip then return end
    testActive = true
    ApplyEnabled()
    strip:Show()

    local db = DB()
    local layout = ProcTracker.GetLayout(db)
    local size = db.iconSize or 28
    local step = size + (db.spacing or 4)
    local samples = {}
    for _, spell in ipairs(Castborn:GetActiveProcSpells(db)) do
        if #samples >= 3 then break end
        samples[#samples + 1] = GetSpellTexture(spell.spellId) or "Interface\\Icons\\INV_Misc_QuestionMark"
    end
    if #samples == 0 then samples = { "Interface\\Icons\\Spell_Shadow_ManaBurn" } end

    local vertical = layout.axis == AnchorUtil.FlowLayoutAxis.Vertical
    for i, icon in ipairs(samples) do
        local f = TestFrame(i)
        f:SetSize(size, size)
        f.duration:SetFont(Castborn:GetBarFont(), (ProcTracker.GetTextSizes(size)), "OUTLINE")
        f.icon:SetTexture(icon)
        f.duration:SetText(db.showDuration and string.format("%.1f", 12.3 - i * 3) or "")
        f:ClearAllPoints()
        local offset = (i - 1) * step
        if vertical then
            f:SetPoint(layout.flowAnchor, strip, layout.point, 0, offset * layout.vertical)
        elseif layout.point == "CENTER" then
            f:SetPoint("CENTER", strip, "CENTER", offset - (#samples - 1) * step / 2, 0)
        else
            f:SetPoint(layout.point, strip, layout.point, offset * layout.horizontal, 0)
        end
        f:Show()
    end
    for i = #samples + 1, #testFrames do testFrames[i]:Hide() end
end

function Castborn:EndTestProcs()
    testActive = false
    for _, f in ipairs(testFrames) do f:Hide() end
    if strip then strip:SetShown(DB().enabled and true or false) end
    ApplyEnabled()
end

--------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------

Castborn:RegisterCallback("INIT", function()
    CastbornDB.procs = Castborn:MergeDefaults(CastbornDB.procs or {}, defaults)
    local db = CastbornDB.procs
    db.learnedIds = db.learnedIds or {}
    local _, playerClass = UnitClass("player")
    LoadClassList(db, playerClass)
    ApplyTrinketProcs(db)
end)

Castborn:RegisterCallback("READY", function()
    CreateStrip()
    ProcTracker:BuildContainer()
    if not InCombat() and ScanAll(TrackedNames()) then ProcTracker:RefreshFilter() end

    local eventFrame = CreateFrame("Frame")
    eventFrame:RegisterEvent("UNIT_AURA")
    eventFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
    eventFrame:SetScript("OnEvent", function(_, event, ...)
        ProcTracker:OnEvent(event, ...)
    end)

    Castborn.TestManager:Register("Procs", function() Castborn:TestProcs() end, function() Castborn:EndTestProcs() end)

    -- Below the player castbar when anchored, as on TBC
    local db = DB()
    if db.anchored ~= false and Castborn.Anchoring and Castborn.castbars and Castborn.castbars.player then
        Castborn.Anchoring:ReattachToCastbar(strip, db, "BOTTOM", -2)
    end
end)

Castborn:RegisterCallback("PLAYER_CASTBAR_CREATED", function()
    if strip and CastbornDB.procs and CastbornDB.procs.anchored ~= false and Castborn.Anchoring then
        Castborn.Anchoring:ReattachToCastbar(strip, CastbornDB.procs, "BOTTOM", -2)
    end
end)

Castborn:RegisterAnchorCallbacks("PROCS", "Proc Tracker", function() return strip end, "procs", "BOTTOM", -2)

Castborn:RegisterModule("ProcTracker", ProcTracker)
