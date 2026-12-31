-- SuperSpeed / main.lua
-- Velocidad extrema (SuperBLT 64-bit)

if PlayerStandard and PlayerStandard._get_max_walk_speed then
    local _orig = PlayerStandard._get_max_walk_speed
    function PlayerStandard:_get_max_walk_speed(t)
        local speed = _orig(self, t)
        return speed * 10
    end
    if log and log.info then
        log.info("[SuperSpeed] Hook instalado.")
    end
elseif PlayerStandard and PlayerStandard.get_max_walk_speed then
    local _orig = PlayerStandard.get_max_walk_speed
    function PlayerStandard:get_max_walk_speed(t)
        local speed = _orig(self, t)
        return speed * 10
    end
    if log and log.info then
        log.info("[SuperSpeed] Hook instalado (get_max_walk_speed).")
    end
else
    if log and log.warn then
        log.warn("[SuperSpeed] No se encontró la función de velocidad.")
    end
end
