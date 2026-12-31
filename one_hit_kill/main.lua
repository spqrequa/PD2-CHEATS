-- OneHitKill / main.lua
-- Daño x4000 y penetración de armadura (SuperBLT 64-bit)

if CopDamage and CopDamage.damage_bullet then
    local _orig_damage = CopDamage.damage_bullet
    function CopDamage:damage_bullet(attack_data, ...)
        if attack_data then
            attack_data.damage = (attack_data.damage or 0) * 4000
            attack_data.armor_piercing = true
        end
        return _orig_damage(self, attack_data, ...)
    end
    if log and log.info then
        log.info("[OneHitKill] Hook instalado.")
    end
else
    if log and log.warn then
        log.warn("[OneHitKill] CopDamage.damage_bullet no existe.")
    end
end
