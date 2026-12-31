-- SuperSpeed / main.lua
-- Velocidad de movimiento extremadamente rápida (SuperBLT 64-bit)

local _orig_get_max_walk_speed = PlayerStandard._get_max_walk_speed

function PlayerStandard:_get_max_walk_speed(t)
    local speed = _orig_get_max_walk_speed(self, t)
    -- Multiplicador: cambia 10 por el valor que desees, cuanto mayor más rápido
    return speed * 10
end

if log and log.info then
    log.info("[SuperSpeed] Mod de velocidad extremadamente rápida cargado.")
end
