--[[
    Castborn - reactive abilities on Forever
    Loaded only by Castborn_Camelot.toc, after ReactiveTracker.lua.

    IsUsableSpell and GetSpellCooldown are C_Spell calls here. Checked in game (#368):
    C_Spell.IsSpellUsable(7384) reads true in combat while Overpower is lit, false otherwise.
    Cooldown times are secret in combat, but the isActive/isOnGCD flags stay readable.
    Any secret answer counts as "not shown" rather than guessing.
]]

local ReactiveTracker = Castborn.ReactiveTracker

local function isSecret(v)
    return issecretvalue ~= nil and issecretvalue(v)
end

function ReactiveTracker:IsUsable(name)
    local isUsable = C_Spell and C_Spell.IsSpellUsable
    if not isUsable then return false end
    local usable = isUsable(name)
    if isSecret(usable) then return false end
    return usable and true or false
end

-- A secret flag counts as on cooldown, so the icon stays hidden
function ReactiveTracker:IsOnCooldown(name)
    local getCooldown = C_Spell and C_Spell.GetSpellCooldown
    if not getCooldown then return false end
    local info = getCooldown(name)
    if type(info) ~= "table" then return false end
    if isSecret(info.isActive) or isSecret(info.isOnGCD) then return true end
    if info.isActive == nil then
        -- No flags: fall back to the times, when they can be read
        if isSecret(info.duration) then return true end
        return type(info.duration) == "number" and info.duration > 1.5
    end
    return info.isActive and not info.isOnGCD and true or false
end
