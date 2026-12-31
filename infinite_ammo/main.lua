-- InfiniteAmmo / main.lua
-- Munición infinita para Payday 2 (SuperBLT 64-bit)

local _orig_fire = NewRaycastWeaponBase.fire

function NewRaycastWeaponBase:fire(from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul, target_unit)
    _orig_fire(self, from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul, target_unit)

    -- Solo para el jugador local
    if managers.player:player_unit() == self._setup.user_unit then
        self:set_ammo(1.0)
    end
end

-- Opcional: log de carga
if log and log.info then
    log.info("[InfiniteAmmo] Mod cargado correctamente.")
end
