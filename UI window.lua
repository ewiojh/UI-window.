local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DevFramework"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player.PlayerGui

-- Main
local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.AnchorPoint = Vector2.new(0.5,0.5)
Main.Position = UDim2.fromScale(0.5,0.5)
Main.Size = UDim2.fromScale(0,0)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.BorderSizePixel = 0

Instance.new("UICorner", Main).CornerRadius = UDim.new(0,15)

local Stroke = Instance.new("UIStroke")
Stroke.Parent = Main
Stroke.Color = Color3.fromRGB(0,170,255)
Stroke.Thickness = 1

TweenService:Create(
    Main,
    TweenInfo.new(0.35,Enum.EasingStyle.Back),
    {Size = UDim2.fromScale(0.85,0.65)}
):Play()

-- TopBar
local TopBar = Instance.new("Frame")
TopBar.Parent = Main
TopBar.Size = UDim2.new(1,0,0,45)
TopBar.BackgroundColor3 = Color3.fromRGB(25,25,25)
TopBar.BorderSizePixel = 0

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.Size = UDim2.new(1,0,1,0)
Title.BackgroundTransparency = 1
Title.Text = "Developer Framework"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

-- Close
local Close = Instance.new("TextButton")
Close.Parent = TopBar
Close.AnchorPoint = Vector2.new(1,0.5)
Close.Position = UDim2.new(0.98,0,0.5,0)
Close.Size = UDim2.new(0,30,0,30)
Close.Text = "✕"
Close.BackgroundColor3 = Color3.fromRGB(220,60,60)
Close.TextColor3 = Color3.new(1,1,1)

Instance.new("UICorner", Close)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Minimize
local Min = Instance.new("TextButton")
Min.Parent = TopBar
Min.AnchorPoint = Vector2.new(1,0.5)
Min.Position = UDim2.new(0.90,0,0.5,0)
Min.Size = UDim2.new(0,30,0,30)
Min.Text = "-"
Min.BackgroundColor3 = Color3.fromRGB(255,170,0)
Min.TextColor3 = Color3.new(1,1,1)

Instance.new("UICorner", Min)

local Minimized = false

-- Sidebar
local Tabs = Instance.new("Frame")
Tabs.Parent = Main
Tabs.Position = UDim2.new(0,0,0,45)
Tabs.Size = UDim2.new(0,150,1,-45)
Tabs.BackgroundColor3 = Color3.fromRGB(25,25,25)

local Layout = Instance.new("UIListLayout")
Layout.Parent = Tabs
Layout.Padding = UDim.new(0,5)

-- Content
local Content = Instance.new("Frame")
Content.Parent = Main
Content.Position = UDim2.new(0,160,0,55)
Content.Size = UDim2.new(1,-170,1,-65)
Content.BackgroundTransparency = 1

local function CreateTab(Name)
    local Button = Instance.new("TextButton")
    Button.Parent = Tabs
    Button.Size = UDim2.new(1,-10,0,40)
    Button.Text = Name
    Button.Font = Enum.Font.Gotham
    Button.TextColor3 = Color3.new(1,1,1)
    Button.BackgroundColor3 = Color3.fromRGB(35,35,35)

    Instance.new("UICorner", Button)

    local Page = Instance.new("ScrollingFrame")
    Page.Parent = Content
    Page.Size = UDim2.fromScale(1,1)
    Page.Visible = false
    Page.BackgroundTransparency = 1
    Page.CanvasSize = UDim2.new()

    local PageLayout = Instance.new("UIListLayout")
    PageLayout.Parent = Page
    PageLayout.Padding = UDim.new(0,8)

    Button.MouseButton1Click:Connect(function()
        for _,v in pairs(Content:GetChildren()) do
            if v:IsA("ScrollingFrame") then
                v.Visible = false
            end
        end

        Page.Visible = true
    end)

    return Page
end

local function CreateButton(Page,Text,Callback)
    local Btn = Instance.new("TextButton")
    Btn.Parent = Page
    Btn.Size = UDim2.new(1,-10,0,45)
    Btn.Text = Text
    Btn.Font = Enum.Font.GothamBold
    Btn.TextColor3 = Color3.new(1,1,1)
    Btn.BackgroundColor3 = Color3.fromRGB(40,40,40)

    Instance.new("UICorner", Btn)

    Btn.MouseButton1Click:Connect(function()
        if Callback then
            Callback()
        end
    end)

    return Btn
end

-- Example Pages
local PlayerPage = CreateTab("Player")
local WorldPage = CreateTab("World")
local SettingsPage = CreateTab("Settings")

PlayerPage.Visible = true

CreateButton(PlayerPage,"Example Button",function()
    print("Clicked")
end)

CreateButton(WorldPage,"World Button",function()
    print("World")
end)

CreateButton(SettingsPage,"Settings",function()
    print("Settings")
end)

-- Minimize
Min.MouseButton1Click:Connect(function()

最小化=不最小化

    如果最小化然后
Tabs.Visible=假的
Content.Visible=假的

TweenService：创建(
主要的，
TweenInfo.new(0.25),
{Size=UDim2.new(0,300,0,45)}
）：播放（）
    其他
Tabs.Visible=正确
Content.Visible=正确

TweenService：创建(
主要的，
TweenInfo.new(0.25),
{大小=UDim2.fromScale(0.85,0.65)}
）：播放（）
    结束
结束)

--移动拖动
当地的拖动=假的
当地的dragstart
当地的startpos

TopBar.InputBegin：连接(功能(输入)
    如果输入.用户输入类型==枚举.用户输入类型.触摸然后
拖动=正确
dragstart=输入位置
startpos=Main.Position
    结束
结束)

UIS.InputChanged：连接(功能(输入)
    如果拖拽和输入.用户输入类型==枚举.用户输入类型.触摸然后

        当地的Delta=输入位置-拖动启动

Main.Position=UDim2.new(
StartPos.X.Scale，
StartPos.X.Offset+Delta.X，
StartPos.Y.Scale，
开始位置Y偏移+ΔY
        )
    结束
结束)

UIS.InputEnded：连接(功能(输入)
    如果输入.用户输入类型==枚举.用户输入类型.触摸然后
拖动=假的
    结束
结束)
