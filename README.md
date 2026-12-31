# PD2-CHEAT¿S

Colección de mods Lua para **Payday 2** basados en **SuperBLT (64-bit)**.

## Requisitos

- **SuperBLT 64-bit** instalado correctamente
- Ejecutable del juego en 64 bits (`PAYDAY2.exe`, no `payday2_win32_release.exe`)
- Juego actualizado a la versión de 64 bits

## Instalación

1. Copia las carpetas de los mods que quieras usar dentro de `PAYDAY 2/mods/`
2. Inicia el juego
3. Ve a **Opciones → Mods instalados** y activa los que desees
4. Si un mod no aparece, revisa que la carpeta contenga `mod.txt` y `main.lua`

## Mods incluidos

| Mod | Descripción |
|---|---|
| `aimbot` | Amplifica la asistencia de puntería pegajosa del juego |
| `infinite_ammo` | Munición infinita: recarga automática tras cada disparo |
| `insane_rewards` | Multiplica XP y dinero (x200 XP, x20 cash) |
| `one_hit_kill` | Daño de balas x4000 con penetración de armadura |
| `super_speed` | Velocidad de movimiento extremadamente rápida |
| `infinite_health` | Vida infinita / invulnerabilidad |

## Advertencia

Estos mods son **trampas**. Están diseñados para:

- **Modo offline / un jugador**
- **Salas privadas**

**No los uses en salas cooperativas públicas.** Pueden activar la etiqueta anti-cheat del juego, y otros jugadores pueden verte usándolos y expulsarte.

Usa bajo tu propio riesgo. Haz una copia de seguridad de tu guardado antes de probar mods que modifican dinero, XP o inventario.

## Estructura
```
PD2-CHEAT¿S/
├── aimbot/
│ ├── main.lua
│ └── mod.txt
├── fly/
│ ├── main.lua
│ └── mod.txt
├── god_mode/
│ ├── main.lua
│ └── mod.txt
├── infinite_ammo/
│ ├── main.lua
│ └── mod.txt
├── insane_rewards/
│ ├── main.lua
│ └── mod.txt
├── one_hit_kill/
│ ├── main.lua
│ └── mod.txt
├── super_speed/
│ ├── main.lua
│ └── mod.txt
└── README.md
```
## Créditos

- `insane_rewards` basado en el trabajo de **Riutexu**
- `aimbot` y `one_hit_kill` basados en la lógica de **Jessy-Boo**
- Resto de scripts: **spqrequa**


