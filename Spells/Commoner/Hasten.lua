--[[
    Script Name    : Spells/Commoner/Hasten.lua
    Script Purpose : Proc effect of Soldier's Instinct: increases the attack speed of the target for 30 seconds.
--]]

-- Increases Haste of target by 1.0 to 3.0, plus 0.15 to 0.25 per level of caster

function cast(Caster, Target)
    local Level = GetLevel(Caster)
    local MinVal = 1.0 + Level * 0.15
    local MaxVal = 3.0 + Level * 0.25
    local Haste = MinVal + math.random() * (MaxVal - MinVal)

    AddSpellBonus(Target, 617, Haste)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end