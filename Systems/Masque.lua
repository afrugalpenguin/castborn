-- Systems/Masque.lua
-- Masque library integration for icon skinning

local MasqueSupport = {}
Castborn.Masque = MasqueSupport

-- Check if Masque is available
local MSQ = LibStub and LibStub("Masque", true)
MasqueSupport.enabled = MSQ ~= nil
-- The library itself, so bar skins can offer Masque's skins (nil without Masque)
MasqueSupport.lib = MSQ

-- Masque groups for different icon types
MasqueSupport.groups = {}

-- Initialize Masque groups
function MasqueSupport:Init()
    if not MSQ then
        Castborn:Print("Masque not found - icons will use default style")
        return
    end

    -- Create groups for different icon types
    self.groups.castbar = MSQ:Group("Castborn", "Castbar Icons")
    self.groups.cooldowns = MSQ:Group("Castborn", "Cooldown Icons")
    self.groups.buffs = MSQ:Group("Castborn", "Buff/Proc Icons")
    self.groups.dots = MSQ:Group("Castborn", "DoT Icons")
    self.groups.interrupts = MSQ:Group("Castborn", "Interrupt Icons")
    self.groups.absorbs = MSQ:Group("Castborn", "Absorb Icons")
    self.groups.totems = MSQ:Group("Castborn", "Totem Icons")
    self.groups.multidots = MSQ:Group("Castborn", "Multi-DoT Icons")
    self.groups.armor = MSQ:Group("Castborn", "Armour Icons")
    self.groups.items = MSQ:Group("Castborn", "Item Icons")
    self.groups.seals = MSQ:Group("Castborn", "Seal Icons")
    self.groups.reactive = MSQ:Group("Castborn", "Reactive Icons")

    -- Bars hold no buttons: Castborn's bar skins read this group's skin and settings and draw
    -- them around the castbars and resource bars (Systems/BarSkin.lua). Masque calls back on any
    -- change to the group's skin, layer toggles or disabled state.
    self.groups.bars = MSQ:Group("Castborn", "Bars")
    if self.groups.bars.RegisterCallback then
        self.groups.bars:RegisterCallback(function()
            if Castborn.BarSkin then Castborn.BarSkin:ApplyAll() end
        end)
    end

    Castborn:Print("Masque support enabled")
end

-- Masque groups for cooldown groups other than main ("Cooldowns: <name>"), created on demand
-- and keyed by group ID. Main keeps "Cooldown Icons" (key "cooldowns"). The static ID lets
-- Masque keep a group's skin through a rename where the installed Masque supports it.
MasqueSupport.cooldownNames = {}

-- Returns the key to pass to AddButton, and whether the Masque group was just created
function MasqueSupport:EnsureCooldownGroup(id, name)
    local key = "cooldowns_" .. id
    local label = "Cooldowns: " .. name
    local group = self.groups[key]
    if group then
        if self.cooldownNames[key] ~= label and group.SetName then
            group:SetName(label)
        end
        self.cooldownNames[key] = label
        return key, false
    end
    if not MSQ then return key, false end

    self.groups[key] = MSQ:Group("Castborn", label, "Cooldowns_" .. id)
    self.cooldownNames[key] = label
    return key, true
end

function MasqueSupport:DeleteCooldownGroup(id)
    local key = "cooldowns_" .. id
    local group = self.groups[key]
    if not group then return end
    if group.Delete then group:Delete() end
    self.groups[key] = nil
    self.cooldownNames[key] = nil
end

-- Skin a button/icon frame with Masque
-- buttonData should include: Icon, Cooldown, Normal, Pushed, Highlight, etc.
function MasqueSupport:AddButton(groupName, button, buttonData)
    if not MSQ or not self.groups[groupName] then return end

    local group = self.groups[groupName]
    group:AddButton(button, buttonData)
end

-- Remove a button from Masque group
function MasqueSupport:RemoveButton(groupName, button)
    if not MSQ or not self.groups[groupName] then return end

    local group = self.groups[groupName]
    group:RemoveButton(button)
end

-- Reskin all buttons in a group (call after skin change)
function MasqueSupport:ReSkin(groupName)
    if not MSQ or not self.groups[groupName] then return end

    self.groups[groupName]:ReSkin()
end

-- Reskin all groups
function MasqueSupport:ReSkinAll()
    if not MSQ then return end

    for _, group in pairs(self.groups) do
        group:ReSkin()
    end
end

-- Helper: Create a Masque-compatible icon button
function MasqueSupport:CreateIconButton(parent, size, groupName)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(size, size)

    -- Create standard button textures that Masque expects
    local icon = button:CreateTexture(nil, "BACKGROUND")
    icon:SetAllPoints()
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    button.Icon = icon
    button.icon = icon  -- Alias for compatibility

    -- Normal texture (border)
    local normal = button:CreateTexture(nil, "BORDER")
    normal:SetPoint("TOPLEFT", -1, 1)
    normal:SetPoint("BOTTOMRIGHT", 1, -1)
    normal:SetColorTexture(0.3, 0.3, 0.3, 1)
    button.Normal = normal
    button:SetNormalTexture(normal)

    -- Cooldown frame
    local cooldown = CreateFrame("Cooldown", nil, button, "CooldownFrameTemplate")
    cooldown:SetAllPoints()
    cooldown:SetDrawEdge(true)
    cooldown:SetHideCountdownNumbers(false)
    button.Cooldown = cooldown
    button.cooldown = cooldown  -- Alias

    -- Register with Masque if available
    if MSQ and self.groups[groupName] then
        self.groups[groupName]:AddButton(button, {
            Icon = icon,
            Cooldown = cooldown,
            Normal = normal,
        })
    end

    return button
end

-- Initialize on INIT so groups exist before modules create frames in READY
Castborn:RegisterCallback("INIT", function()
    MasqueSupport:Init()
end)
