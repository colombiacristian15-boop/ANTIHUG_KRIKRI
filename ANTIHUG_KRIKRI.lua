-- KRIRKRI DOMINA - Mi Script 

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

local toggles = {
    god = false,
    fling = false,
    antibang = false,
    antisit = false,
    nocollide = false,
    antifling = false,
    menuopen = true
}

if lp.PlayerGui:FindFirstChild("OmniUlt") then
    lp.PlayerGui.OmniUlt:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "OmniUlt"
gui.ResetOnSpawn = false
gui.Parent = lp.PlayerGui

-- Botón 👑
local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.new(0, 55, 0, 55)
openBtn.Position = UDim2.new(0.02, 0, 0.15, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
openBtn.Text = "👑"
openBtn.TextSize = 32
openBtn.TextColor3 = Color3.fromRGB(255, 215, 0)
openBtn.Parent = gui

Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1, 0)

-- Frame principal (más pequeño)
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 240, 0, 340)
main.Position = UDim2.new(0.5, -120, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 22)
main.Visible = false
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

-- Marca de agua KRIRKRI (sin RGB)
local watermark = Instance.new("TextLabel")
watermark.Size = UDim2.new(1, 0, 0, 60)
watermark.Position = UDim2.new(0, 0, 0, 8)
watermark.BackgroundTransparency = 1
watermark.Text = "KRIRKRI"
watermark.TextColor3 = Color3.fromRGB(255, 40, 140)
watermark.TextScaled = true
watermark.Font = Enum.Font.GothamBlack
watermark.TextStrokeTransparency = 0.7
watermark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
watermark.Parent = main

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 60)
title.BackgroundTransparency = 1
title.Text = "KRIKRI DOMINA 👑"
title.TextColor3 = Color3.fromRGB(255, 50, 150)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextStrokeTransparency = 0.7
title.Parent = main

-- Función de botones (más pequeños)
local y = 118
local function addButton(name, toggleKey)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.88, 0, 0, 32)
    btn.Position = UDim2.new(0.06, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btn.Text = name .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(255, 60, 60)
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = main
    
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    
    btn.MouseButton1Click:Connect(function()
        toggles[toggleKey] = not toggles[toggleKey]
        local state = toggles[toggleKey] and "ON" or "OFF"
        btn.Text = name .. ": " .. state
        btn.TextColor3 = toggles[toggleKey] and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(255, 60, 60)
    end)
    y = y + 38
end

addButton("ANTI HUG", "god")
addButton("TOUCH FLING", "fling")
addButton("ANTI-BANG", "antibang")
addButton("ANTI-SIT", "antisit")
addButton("NO-COLLIDE", "nocollide")
addButton("ANTI-FLING", "antifling")

-- Abrir/Cerrar
openBtn.MouseButton1Click:Connect(function()
    toggles.menuopen = not toggles.menuopen
    main.Visible = toggles.menuopen
end)

-- === FUNCIONALIDAD (sin tocar) ===
RunService.Stepped:Connect(function()
    if toggles.nocollide and lp.Character then
        for _, part in pairs(lp.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    pcall(function()
        if lp.Character then
            local root = lp.Character:FindFirstChild("HumanoidRootPart")
            local hum = lp.Character:FindFirstChildOfClass("Humanoid")
            
            if hum then
                if toggles.god then
                    hum.Health = 100
                    hum:SetStateEnabled(15, false)
                end
                if toggles.antisit then
                    hum.Sit = false
                end
                if hum:GetState() == Enum.HumanoidStateType.Dead then
                    hum:ChangeState(11)
                end
            end
            
            if root then
                if toggles.antifling and not toggles.fling then
                    if root.AssemblyLinearVelocity.Magnitude > 60 or root.AssemblyAngularVelocity.Magnitude > 60 then
                        root.AssemblyLinearVelocity = Vector3.new()
                        root.AssemblyAngularVelocity = Vector3.new()
                    end
                end
                
                if toggles.fling then
                    local vel = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = vel * 1000 + Vector3.new(0, 8000, 0)
                    RunService.RenderStepped:Wait()
                    root.AssemblyLinearVelocity = vel
                end
            end
            
            for _, v in pairs(lp.Character:GetDescendants()) do
                if v:IsA("TouchTransmitter") and v.Parent and not (v.Parent.Name:find("Leg") or v.Parent.Name:find("Foot")) then
                    v:Destroy()
                end
                if toggles.antibang and (v:IsA("JointInstance") or v:IsA("WeldConstraint")) then
                    local p0, p1 = v.Part0, v.Part1
                    if (p0 and not p0:IsDescendantOf(lp.Character)) or (p1 and not p1:IsDescendantOf(lp.Character)) then
                        v:Destroy()
                    end
                end
            end
        end
    end)
end)

main.Active = true
main.Draggable = true

print("KRIRKRI Script cargado")
