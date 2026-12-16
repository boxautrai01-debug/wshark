--====================================
-- WSHARK HUB | BLOX FRUITS
-- Version 0.1 | GUI TEST ONLY
-- This file creates a test GUI. It does not automate gameplay.
--====================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Old = PlayerGui:FindFirstChild("WSHARK")
if Old then Old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "WSHARK"
GUI.ResetOnSpawn = false
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(570, 370)
Main.Position = UDim2.new(0.5, -285, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(10, 16, 25)
Main.BorderSizePixel = 0
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(0, 170, 220)
Stroke.Thickness = 1.5

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Color3.fromRGB(0, 48, 68)
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -55, 1, 0)
Title.Position = UDim2.fromOffset(15, 0)
Title.BackgroundTransparency = 1
Title.Text = "WSHARK HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 32)
Close.Position = UDim2.new(1, -43, 0, 8)
Close.Text = "X"
Close.TextSize = 18
Close.TextColor3 = Color3.new(1, 1, 1)
Close.BackgroundColor3 = Color3.fromRGB(150, 35, 45)
Close.Parent = Header
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)
Close.MouseButton1Click:Connect(function() GUI:Destroy() end)

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10, 58)
Sidebar.Size = UDim2.new(0, 135, 1, -68)
Sidebar.BackgroundTransparency = 1
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 6)
SideLayout.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(155, 58)
Content.Size = UDim2.new(1, -165, 1, -68)
Content.BackgroundColor3 = Color3.fromRGB(15, 24, 36)
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 9)

local PageTitle = Instance.new("TextLabel")
PageTitle.Name = "PageTitle"
PageTitle.Size = UDim2.new(1, -20, 0, 40)
PageTitle.Position = UDim2.fromOffset(10, 5)
PageTitle.BackgroundTransparency = 1
PageTitle.TextColor3 = Color3.fromRGB(0, 200, 255)
PageTitle.Text = "Raid"
PageTitle.Font = Enum.Font.GothamBold
PageTitle.TextSize = 19
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.Parent = Content

local Tabs = {"Raid", "Farm", "Race V4", "Volcano", "Kitsune", "Quest", "Teleport", "Settings"}
local Pages = {}

local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Size = UDim2.new(1, -20, 1, -55)
    Page.Position = UDim2.fromOffset(10, 48)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 3
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.Visible = false
    Page.Parent = Content

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 9)
    Layout.Parent = Page
    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 10)
    end)

    Pages[name] = Page
    return Page
end

local function Label(Page, text)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -5, 0, 32)
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = Color3.fromRGB(0, 200, 255)
    L.Font = Enum.Font.GothamBold
    L.TextSize = 18
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Parent = Page
end

local function Toggle(Page, name)
    local State = false
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -5, 0, 40)
    B.BackgroundColor3 = Color3.fromRGB(25, 39, 54)
    B.Text = name .. " [OFF]"
    B.TextColor3 = Color3.new(1, 1, 1)
    B.TextSize = 14
    B.Font = Enum.Font.GothamSemibold
    B.Parent = Page
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 7)

    B.MouseButton1Click:Connect(function()
        State = not State
        B.Text = name .. (State and " [ON]" or " [OFF]")
        B.BackgroundColor3 = State and Color3.fromRGB(0, 100, 125)
            or Color3.fromRGB(25, 39, 54)
        print(name .. ": " .. tostring(State) .. " (GUI test only)")
    end)
end

local function Button(Page, name)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -5, 0, 40)
    B.BackgroundColor3 = Color3.fromRGB(25, 39, 54)
    B.Text = name
    B.TextColor3 = Color3.new(1, 1, 1)
    B.Font = Enum.Font.GothamSemibold
    B.TextSize = 14
    B.Parent = Page
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 7)
    B.MouseButton1Click:Connect(function()
        print(name .. " selected (GUI test only)")
    end)
end

local function SwitchTab(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end
    PageTitle.Text = name
end

for _, name in ipairs(Tabs) do
    local Page = CreatePage(name)

    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, 0, 0, 35)
    B.BackgroundColor3 = Color3.fromRGB(22, 37, 52)
    B.Text = name
    B.TextColor3 = Color3.new(1, 1, 1)
    B.TextSize = 13
    B.Font = Enum.Font.GothamSemibold
    B.Parent = Sidebar
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 6)
    B.MouseButton1Click:Connect(function() SwitchTab(name) end)
end

Label(Pages.Raid, "RAID SETTINGS")
Toggle(Pages.Raid, "Auto Raid")
Toggle(Pages.Raid, "Auto Start")

Label(Pages.Farm, "FARM SETTINGS")
Toggle(Pages.Farm, "Auto Farm")
Toggle(Pages.Farm, "Auto Quest")

Label(Pages["Race V4"], "RACE V4")
Toggle(Pages["Race V4"], "V4 Helper")

Label(Pages.Volcano, "VOLCANO ISLAND")
Toggle(Pages.Volcano, "Volcano Helper")

Label(Pages.Kitsune, "KITSUNE ISLAND")
Toggle(Pages.Kitsune, "Kitsune Helper")

Label(Pages.Quest, "QUEST SETTINGS")
Button(Pages.Quest, "Quest Information")

Label(Pages.Teleport, "TELEPORT")
Button(Pages.Teleport, "Teleport Menu")

Label(Pages.Settings, "GUI SETTINGS")
Toggle(Pages.Settings, "Show Notifications")

SwitchTab("Raid")

-- Drag window with mouse or touch
local Dragging = false
local DragStart, StartPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = true
        DragStart = input.Position
        StartPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local Delta = input.Position - DragStart
        Main.Position = UDim2.new(
            StartPos.X.Scale, StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = false
    end
end)

print("WSHARK HUB v0.1 loaded - GUI test only")
