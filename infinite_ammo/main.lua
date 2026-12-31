-- InfiniteAmmo / main.lua
-- Munición infinita (SuperBLT 64-bit)

if NewRaycastWeaponBase and NewRaycastWeaponBase.fire then
    local _orig_fire = NewRaycastWeaponBase.fire
    function NewRaycastWeaponBase:fire(...)
        local result = _orig_fire(self, ...)
        if managers.player and managers.player.player_unit and self._setup and self._setup.user_unit then
            if managers.player:player_unit() == self._setup.user_unit then
                self:set_ammo(1.0)
            end
        end
        return result
    end
    if log and log.info then
        log.info("[InfiniteAmmo] Hook instalado.")
    end
else
    if log and log.warn then
        log.warn("[InfiniteAmmo] NewRaycastWeaponBase.fire no existe.")
    end
end
