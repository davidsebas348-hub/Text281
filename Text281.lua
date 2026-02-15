local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local char = player.Character or player.CharacterAdded:Wait()
local HRP = char:WaitForChild("HumanoidRootPart")

-- Fuerza inicial (ya existente)
_G.TouchFlingForce = _G.TouchFlingForce or 10000

-- ======================
-- TOGGLE TOUCH FLING
-- ======================
if _G.TOUCH_FLING_ACTIVE then
    -- 🔴 Desactivar
    _G.TOUCH_FLING_ACTIVE = false
    print("TOUCH FLING: OFF")
    return
end

-- 🟢 Activar
_G.TOUCH_FLING_ACTIVE = true
print("TOUCH FLING: ON")

-- ======================
-- LOOP TOUCH FLING
-- ======================
task.spawn(function()
    while _G.TOUCH_FLING_ACTIVE do
        local vel = HRP.Velocity
        local force = _G.TouchFlingForce

        -- Aplica el fling solo si está activo
        HRP.Velocity = vel * force + Vector3.new(0, force, 0)
        RunService.RenderStepped:Wait()
        HRP.Velocity = vel
        RunService.Stepped:Wait()
        HRP.Velocity = vel + Vector3.new(0, 0.1, 0)

        task.wait() -- evita bloquear el hilo
    end
end)
