local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Espera a que el Character y HRP estén listos
local char = player.Character or player.CharacterAdded:Wait()
local HRP = char:WaitForChild("HumanoidRootPart")

-- Espera un poquito más para estabilizar física (solo para loadstring)
repeat task.wait() until HRP.Parent

-- Fuerza inicial (ya existente)
_G.TouchFlingForce = _G.TouchFlingForce or 10000

-- ======================
-- TOGGLE TOUCH FLING
-- ======================
if _G.TOUCH_FLING_ACTIVE then
    _G.TOUCH_FLING_ACTIVE = false
    print("TOUCH FLING: OFF")
    return
end

_G.TOUCH_FLING_ACTIVE = true
print("TOUCH FLING: ON")

-- ======================
-- LOOP TOUCH FLING
-- ======================
task.spawn(function()
    while _G.TOUCH_FLING_ACTIVE do
        local vel = HRP.Velocity
        local force = _G.TouchFlingForce

        -- Aplica el fling potente
        HRP.Velocity = vel * force + Vector3.new(0, force, 0)
        RunService.RenderStepped:Wait()
        HRP.Velocity = vel
        RunService.Stepped:Wait()
        HRP.Velocity = vel + Vector3.new(0, 0.1, 0)

        task.wait()
    end
end)
