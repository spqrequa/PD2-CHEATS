-- Aimbot / main.lua
-- Asistencia de puntería amplificada (SuperBLT 64-bit)

local function safe_hook(class, method, wrapper)
    if class and class[method] then
        local orig = class[method]
        class[method] = function(self, ...)
            return wrapper(self, orig, ...)
        end
        if log and log.info then
            log.info("[Aimbot] Hook instalado: " .. method)
        end
        return true
    else
        if log and log.warn then
            log.warn("[Aimbot] No existe: " .. method)
        end
        return false
    end
end

-- Amplificar el autoaim si existe la función
safe_hook(RaycastWeaponBase, "get_autoaim", function(self, orig, ...)
    local near_cone, far_angle, far_distance = orig(self, ...)
    return (near_cone or 0) * 2, 2.5, 6000
end)

-- Alternativa: hook a _get_autoaim si existe
safe_hook(RaycastWeaponBase, "_get_autoaim", function(self, orig, ...)
    local near_cone, far_angle, far_distance = orig(self, ...)
    return (near_cone or 0) * 2, 2.5, 6000
end)

if log and log.info then
    log.info("[Aimbot] Cargado. Activa 'sticky aim' en la configuración del juego.")
end
