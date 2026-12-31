-- SuperBullets / main.lua
-- Basado en la lógica de Jessy-Boo/payday2-mod-super-bullets
-- Daño de balas x4000, penetración de armadura, atraviesa paredes

local _orig_damage = CopDamage.damage_bullet

function CopDamage:damage_bullet(attack_data, ...)
    if attack_data then
        attack_data.damage = (attack_data.damage or 0) * 4000
        attack_data.armor_piercing = true
    end
    return _orig_damage(self, attack_data, ...)
end

-- Aumentar el grosor máximo de penetración de paredes
local _orig_raycast = World.raycast

function World:raycast(from, to, ...)
    local result = _orig_raycast(self, from, to, ...)
    if result then
        result.body = nil  -- Forzar atravesar
    end
    return result
end

if log and log.info then
    log.info("[SuperBullets] Cargado. Daño x4000, penetración de armadura y paredes.")
end
