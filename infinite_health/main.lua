-- GodMode / main.lua
-- Vida infinita (mantener invulnerabilidad)

local function apply_god_mode()
    local player = managers.player and managers.player:player_unit()
    if player and alive(player) then
        player:character_damage():set_invulnerable(true)
    end
end

-- Aplicar una vez al cargar
apply_god_mode()

-- Si existe la función de actualización del jugador, hookearla para mantenerlo
if PlayerStandard and PlayerStandard.update then
    local _orig_update = PlayerStandard.update
    function PlayerStandard:update(...)
        local result = _orig_update(self, ...)
        apply_god_mode()
        return result
    end
end

if log and log.info then
    log.info("[GodMode] Cargado. Invulnerabilidad mantenida.")
end
