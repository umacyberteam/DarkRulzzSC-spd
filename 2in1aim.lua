-- Aimlock & Auto Fire Minimalist
-- Footer: ArulxPloit
-- Works on Roblox Executors (Delta, Fluxus, Arceus X, dll)

if game:GetService("CoreGui"):FindFirstChild("ArulxAimlock") then
    game:GetService("CoreGui"):FindFirstChild("ArulxAimlock"):Destroy()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Settings
local AIMLOCK_ENABLED = false
local AUTOFIRE_ENABLED = false
local AIM_SMOOTHNESS = 0.15 
local FOV = 200 
local AUTO_FIRE_DELAY = 0.05 

-- UI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ArulxAimlock"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -70, 0.8, 0)
-- Ukuran ditambahin dikit ke bawah buat nampung footer
MainFrame.Size = UDim2.new(0, 140, 0, 75) 
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(255, 50, 50)
UIStroke.Thickness = 1
UIStroke.Transparency = 0.5
UIStroke.Parent = MainFrame

-- Tombol Aimlock
local AimBtn = Instance.new("TextButton")
AimBtn.Name = "AimBtn"
AimBtn.Parent = MainFrame
AimBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AimBtn.BorderSizePixel = 0
AimBtn.Position = UDim2.new(0, 5, 0, 5)
AimBtn.Size = UDim2.new(0.5, -7.5, 0, 40)
AimBtn.Font = Enum.Font.GothamBold
AimBtn.Text = "AIM\nOFF"
AimBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
AimBtn.TextSize = 10

local AimCorner = Instance.new("UICorner")
AimCorner.CornerRadius = UDim.new(0, 6)
AimCorner.Parent = AimBtn

-- Tombol Auto Fire
local FireBtn = Instance.new("TextButton")
FireBtn.Name = "FireBtn"
FireBtn.Parent = MainFrame
FireBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
FireBtn.BorderSizePixel = 0
FireBtn.Position = UDim2.new(0.5, 2.5, 0, 5)
FireBtn.Size = UDim2.new(0.5, -7.5, 0, 40)
FireBtn.Font = Enum.Font.GothamBold
FireBtn.Text = "FIRE\nOFF"
FireBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
FireBtn.TextSize = 10

local FireCorner = Instance.new("UICorner")
FireCorner.CornerRadius = UDim.new(0, 6)
FireCorner.Parent = FireBtn

-- 🌟 Footer ArulxPloit
local Footer = Instance.new("TextLabel")
Footer.Name = "Footer"
Footer.Parent = MainFrame
Footer.BackgroundTransparency = 1
Footer.Position = UDim2.new(0, 0, 1, -20) -- Nempel di paling bawah
Footer.Size = UDim2.new(1, 0, 0, 15)
Footer.Font = Enum.Font.GothamMedium
Footer.Text = "ArulxPloit"
Footer.TextColor3 = Color3.fromRGB(255, 80, 80)
Footer.TextSize = 10
Footer.TextTransparency = 0.3

-- Function: Cari target terdekat
local function getClosestTarget()
    local closest = nil
    local shortestDist = FOV
    local mousePos = UserInputService:GetMouseLocation()
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            local screenPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            
            if onScreen then
                local dist = (Vector2.new(mousePos.X, mousePos.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    closest = hrp
                end
            end
        end
    end
    return closest
end

-- Logic Aimlock
local aimConnection = RunService.RenderStepped:Connect(function()
    if AIMLOCK_ENABLED then
        local target = getClosestTarget()
        if target then
            local targetPos = target.Position
            local currentCFrame = Camera.CFrame
            local newCFrame = CFrame.lookAt(currentCFrame.Position, targetPos)
            Camera.CFrame = currentCFrame:Lerp(newCFrame, AIM_SMOOTHNESS)
        end
    end
end)

-- Logic Auto Fire
local fireConnection = nil
local function startAutoFire()
    fireConnection = task.spawn(function()
        while AUTOFIRE_ENABLED do
            if AIMLOCK_ENABLED then
                if mouse1click then
                    mouse1click()
                end
            end
            task.wait(AUTO_FIRE_DELAY)
        end
    end)
end

-- Tombol Logic
AimBtn.MouseButton1Click:Connect(function()
    AIMLOCK_ENABLED = not AIMLOCK_ENABLED
    if AIMLOCK_ENABLED then
        AimBtn.Text = "AIM\nON"
        AimBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
        AimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        AimBtn.Text = "AIM\nOFF"
        AimBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        AimBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
end)

FireBtn.MouseButton1Click:Connect(function()
    AUTOFIRE_ENABLED = not AUTOFIRE_ENABLED
    if AUTOFIRE_ENABLED then
        FireBtn.Text = "FIRE\nON"
        FireBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
        FireBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        startAutoFire()
    else
        FireBtn.Text = "FIRE\nOFF"
        FireBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        FireBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        if fireConnection then
            task.cancel(fireConnection)
            fireConnection = nil
        end
    end
end)
