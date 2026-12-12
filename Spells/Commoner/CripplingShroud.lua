--[[
    Script Name    : Spells/Commoner/CripplingShroud.lua
    Script Author  : neatz09
    Script Date    : 2020.04.09 08:04:38
    Script Purpose : 
                   : 
--]]

-- When any damage received this spell has a 5% chance to cast Crippled on the attacker. Lasts for 30.0 seconds.
-- Decreases Haste of target by x - y Based on CLevel

local CRIPPLED = 2559002

function cast(Caster, Target, Triggers)
    AddProc(Target, 15, 5, nil, 1)
    SetSpellTriggerCount(Triggers, 1)
end

function proc(Caster, Target, Type, Triggers)
    CastSpell(Target, CRIPPLED, 1, Caster)
    RemoveTriggerFromSpell(1)
end

function remove(Caster, Target)
    RemoveProc(Target)
end