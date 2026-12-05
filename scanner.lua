-- Remote Event Scanner
-- Footer: ArulxPloit
-- Works on Roblox Executors (Delta, Fluxus, Arceus X, Synapse, dll)

if game:GetService("CoreGui"):FindFirstChild("ArulxScanner") then
    game:GetService("CoreGui"):FindFirstChild("ArulxScanner"):Destroy()
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ArulxScanner"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
MainFrame.Size = UDim2.new(0, 350, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(255, 50, 50)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.BorderSizePixel = 0
Title.Position = UDim2.new(0, 0, 0, 0)
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Font = Enum.Font.GothamBold
Title.Text = "ArulxPloit | Remote Scanner"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.PaddingLeft = UDim.new(0, 10)

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = Title

-- Search Bar
local SearchFrame = Instance.new("Frame")
SearchFrame.Name = "SearchFrame"
SearchFrame.Parent = MainFrame
SearchFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SearchFrame.BorderSizePixel = 0
SearchFrame.Position = UDim2.new(0, 10, 0, 45)
SearchFrame.Size = UDim2.new(1, -20, 0, 30)

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 6)
SearchCorner.Parent = SearchFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Parent = SearchFrame
SearchBox.BackgroundTransparency = 1
SearchBox.Position = UDim2.new(0, 8, 0, 0)
SearchBox.Size = UDim2.new(1, -16, 1, 0)
SearchBox.Font = Enum.Font.Gotham
SearchBox.PlaceholderText = "Cari nama remote (misal: Kill, Damage)..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.TextSize = 12
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.ClearTextOnFocus = false

-- Scan Button
local ScanBtn = Instance.new("TextButton")
ScanBtn.Name = "ScanBtn"
ScanBtn.Parent = MainFrame
ScanBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
ScanBtn.BorderSizePixel = 0
ScanBtn.Position = UDim2.new(0, 10, 0, 85)
ScanBtn.Size = UDim2.new(1, -20, 0, 30)
ScanBtn.Font = Enum.Font.GothamBold
ScanBtn.Text = "SCAN SEMUA REMOTE"
ScanBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ScanBtn.TextSize = 13

local ScanCorner = Instance.new("UICorner")
ScanCorner.CornerRadius = UDim.new(0, 6)
ScanCorner.Parent = ScanBtn

-- Scrolling List
local RemoteList = Instance.new("ScrollingFrame")
RemoteList.Name = "RemoteList"
RemoteList.Parent = MainFrame
RemoteList.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
RemoteList.BorderSizePixel = 0
RemoteList.Position = UDim2.new(0, 10, 0, 125)
RemoteList.Size = UDim2.new(1, -20, 1, -165)
RemoteList.CanvasSize = UDim2.new(0, 0, 0, 0)
RemoteList.ScrollBarThickness = 4
RemoteList.AutomaticCanvasSize = Enum.AutomaticSize.Y

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = RemoteList
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Padding = UDim.new(0, 4)

local Footer = Instance.new("TextLabel")
Footer.Name = "Footer"
Footer.Parent = MainFrame
Footer.BackgroundTransparency = 1
Footer.Position = UDim2.new(0, 0, 1, -25)
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Font = Enum.Font.GothamMedium
Footer.Text = "ArulxPloit"
Footer.TextColor3 = Color3.fromRGB(255, 80, 80)
Footer.TextSize = 11
Footer.TextTransparency = 0.3

-- Logic: Scan Remote
local allRemotes = {}

local function addRemoteToList(obj, typeStr)
    local btn = Instance.new("TextButton")
    btn.Name = obj.Name
    btn.Parent = RemoteList
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(1, -4, 0, 28)
    btn.Font = Enum.Font.Gotham
    btn.Text = "[" .. typeStr .. "] " .. obj.Name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 4)
    btnCorner.Parent = btn
    
    -- Kalo diklik, copy nama remote-nya ke clipboard
    btn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(obj.Name)
            btn.Text = "✅ Copied: " .. obj.Name
            task.wait(1)
            btn.Text = "[" .. typeStr .. "] " .. obj.Name
        else
            btn.Text = "❌ Clipboard not supported"
            task.wait(1)
            btn.Text = "[" .. typeStr .. "] " .. obj.Name
        end
    end)
end

local function scanRemotes()
    -- Bersihin list
    for _, v in pairs(RemoteList:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end
    allRemotes = {}

    local filter = SearchBox.Text:lower()
    local count = 0

    -- Scan di game:GetDescendants() (semua tempat)
    for _, obj in pairs(game:GetDescendants()) do
        if (obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") or obj:IsA("UnreliableRemoteEvent")) then
            local typeStr = obj:IsA("RemoteEvent") and "Event" or (obj:IsA("RemoteFunction") and "Func" or "Unreliable")
            
            -- Filter pencarian
            if filter == "" or obj.Name:lower():find(filter) then
                addRemoteToList(obj, typeStr)
                table.insert(allRemotes, {Name = obj.Name, Type = typeStr, Path = obj:GetFullName()})
                count = count + 1
            end
        end
    end
    
    print("[ArulxScanner] Ketemu " .. count .. " remote (Event/Func).")
end

ScanBtn.MouseButton1Click:Connect(scanRemotes)

-- Auto-scan pas pertama dibuka
task.wait(0.5)
scanRemotes()
