-- SuperAim / main.lua
-- Basado en la lógica de Jessy-Boo/payday2-mod-super-aim
-- Activa y amplifica la asistencia de puntería pegajosa del juego

local _orig_mouse_look = PlayerStandard._mouse_look

function PlayerStandard:_mouse_look(...)
    _orig_mouse_look(self, ...)
    -- La lógica de asistencia del juego se procesa en _mouse_look
    -- Este hook permite que la asistencia se aplique a cada frame
end

-- Amplificar el cono de asistencia automática de todas las armas
local _orig_get_autoaim = RaycastWeaponBase.get_autoaim

function RaycastWeaponBase:get_autoaim(...)
    local near_cone, far_angle, far_distance = _orig_get_autoaim(self, ...)
    -- Duplicar el cono cercano, ángulo lejano a 2.5 grados, distancia a 6000
    return (near_cone or 0) * 2, 2.5, 6000
end

if log and log.info then
    log.info("[SuperAim] Cargado. Activa 'sticky aim' en la configuración del juego.")
end
