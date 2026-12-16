
--========================================================
--                 S1NGLE HUB
--             LIQUID GLASS EDITION
--                 UI ONLY
--========================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

--========================================================
-- CONFIG
--========================================================

local C = {
    White = Color3.fromRGB(255,255,255),
    Text = Color3.fromRGB(35,40,50),
    Glass = Color3.fromRGB(210,220,235),
    Dark = Color3.fromRGB(8,10,14),
    Grey = Color3.fromRGB(125,135,150)
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "S1NGLE_HUB"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true

local Parent = CoreGui
pcall(function()
    Parent = gethui()
end)

Gui.Parent = Parent

--========================================================
-- UI HELPERS
--========================================================

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0,radius)
    },obj)
end

local function Stroke(obj, transparency, thickness)
    return New("UIStroke", {
        Color = C.White,
        Transparency = transparency or 0.4,
        Thickness = thickness or 1.5
    },obj)
end

local function Label(parent,text,size,position,fontSize)
    return New("TextLabel",{
        BackgroundTransparency = 1,
        Text = text,
        Size = size,
        Position = position,
        Font = Enum.Font.Gotham,
        TextSize = fontSize or 15,
        TextColor3 = C.Text,
        TextStrokeTransparency = 0.9,
        TextXAlignment = Enum.TextXAlignment.Left
    },parent)
end

local function Tween(obj, properties, duration)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),
        properties
    )
    t:Play()
    return t
end

--========================================================
-- LOADING SCREEN
--========================================================

local Loader = New("Frame",{
    Name = "LoadingScreen",
    Size = UDim2.fromOffset(190,190),
    Position = UDim2.new(0.5,-95,0.5,-95),
    BackgroundColor3 = C.Dark,
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    ZIndex = 100
},Gui)

Corner(Loader,32)
Stroke(Loader,0.15,2)

local LoadingHighlight = New("Frame",{
    Size = UDim2.new(1,-8,1,-8),
    Position = UDim2.fromOffset(4,4),
    BackgroundTransparency = 1,
    ZIndex = 101
},Loader)

Corner(LoadingHighlight,28)
Stroke(LoadingHighlight,0.7,1)

-- Ring container
local Ring = New("Frame",{
    Size = UDim2.fromOffset(150,150),
    Position = UDim2.new(0.5,-75,0.5,-75),
    BackgroundTransparency = 1,
    ZIndex = 102
},Loader)

-- Circular charging segments
local Segments = {}
local SegmentCount = 48

for i = 1,SegmentCount do
    local angle = math.rad((i / SegmentCount) * 360 - 90)
    local radius = 65

    local segment = New("Frame",{
        Size = UDim2.fromOffset(4,9),
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(
            0.5,math.cos(angle)*radius,
            0.5,math.sin(angle)*radius
        ),
        Rotation = math.deg(angle)+90,
        BackgroundColor3 = C.White,
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
        ZIndex = 103
    },Ring)

    Corner(segment,5)
    Segments[i] = segment
end

-- Center circle
local Center = New("Frame",{
    Size = UDim2.fromOffset(78,78),
    Position = UDim2.new(0.5,-39,0.5,-39),
    BackgroundColor3 = C.White,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    ZIndex = 104
},Loader)

Corner(Center,100)
Stroke(Center,0.4,1.5)

-- Lightning bolt
local Bolt = New("TextLabel",{
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Text = "⚡",
    TextColor3 = C.White,
    TextSize = 43,
    Font = Enum.Font.GothamBold,
    ZIndex = 105
},Center)

-- Percentage
local Percent = New("TextLabel",{
    Size = UDim2.fromOffset(100,25),
    Position = UDim2.new(0.5,-50,1,-32),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = C.White,
    TextSize = 14,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 105
},Loader)

--========================================================
-- MAIN WINDOW
--========================================================

local Main = New("Frame",{
    Name = "Main",
    Size = UDim2.fromOffset(760,480),
    Position = UDim2.new(0.5,-380,0.5,-240),
    BackgroundColor3 = Color3.fromRGB(185,200,220),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    Visible = false
},Gui)

Corner(Main,25)
Stroke(Main,0.18,2)

New("UIGradient",{
    Rotation = 135,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(245,250,255)),
        ColorSequenceKeypoint.new(0.5,Color3.fromRGB(180,195,220)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(230,240,255))
    })
},Main)

-- Header
local Header = New("Frame",{
    Size = UDim2.new(1,-20,0,48),
    Position = UDim2.fromOffset(10,5),
    BackgroundTransparency = 1
},Main)

local Title = Label(
    Header,
    "S1NGLE HUB",
    UDim2.fromOffset(260,40),
    UDim2.fromOffset(12,0),
    23
)

Title.Font = Enum.Font.GothamMedium

local KeyLabel = Label(
    Header,
    "PREMIUM",
    UDim2.fromOffset(140,35),
    UDim2.new(1,-150,0,2),
    15
)
KeyLabel.TextXAlignment = Enum.TextXAlignment.Right

-- Sidebar
local Sidebar = New("Frame",{
    Size = UDim2.new(0,145,1,-65),
    Position = UDim2.fromOffset(12,55),
    BackgroundColor3 = C.Glass,
    BackgroundTransparency = 0.65,
    BorderSizePixel = 0
},Main)

Corner(Sidebar,22)
Stroke(Sidebar,0.5,1)

New("UIListLayout",{
    Padding = UDim.new(0,12),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
},Sidebar)

New("UIPadding",{
    PaddingTop = UDim.new(0,16)
},Sidebar)

-- Content
local Content = New("Frame",{
    Size = UDim2.new(1,-180,1,-65),
    Position = UDim2.fromOffset(165,55),
    BackgroundColor3 = C.Glass,
    BackgroundTransparency = 0.68,
    BorderSizePixel = 0,
    ClipsDescendants = true
},Main)

Corner(Content,22)
Stroke(Content,0.5,1)

--========================================================
-- MAIN WINDOW DRAG
--========================================================

local MainDragging = false
local MainStart
local MainPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        MainDragging = true
        MainStart = input.Position
        MainPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if MainDragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position-MainStart
        Main.Position = UDim2.new(
            MainPosition.X.Scale,
            MainPosition.X.Offset+delta.X,
            MainPosition.Y.Scale,
            MainPosition.Y.Offset+delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        MainDragging = false
    end
end)

--========================================================
-- CONTENT HELPERS
--========================================================

local function CreatePage()
    Content:ClearAllChildren()

    local Scroll = New("ScrollingFrame",{
        Size = UDim2.new(1,-15,1,-15),
        Position = UDim2.fromOffset(8,8),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.White,
        CanvasSize = UDim2.new(0,0,0,0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    },Content)

    New("UIListLayout",{
        Padding = UDim.new(0,12),
        SortOrder = Enum.SortOrder.LayoutOrder
    },Scroll)

    New("UIPadding",{
        PaddingTop = UDim.new(0,8),
        PaddingLeft = UDim.new(0,8),
        PaddingRight = UDim.new(0,8),
        PaddingBottom = UDim.new(0,10)
    },Scroll)

    return Scroll
end

local function Section(parent,text)
    local label = Label(
        parent,
        text,
        UDim2.new(1,0,0,28),
        UDim2.new(),
        16
    )
    label.Font = Enum.Font.GothamBold
end

local function Row(parent,height)
    local row = New("Frame",{
        Size = UDim2.new(1,-5,0,height or 55),
        BackgroundColor3 = Color3.fromRGB(240,245,255),
        BackgroundTransparency = 0.48,
        BorderSizePixel = 0
    },parent)

    Corner(row,17)
    Stroke(row,0.55,1)

    return row
end

--========================================================
-- TOGGLE CONTROL
--========================================================

local function AddToggle(parent,name)
    local row = Row(parent,55)

    Label(
        row,
        name,
        UDim2.new(1,-90,1,0),
        UDim2.fromOffset(16,0),
        15
    )

    local switch = New("Frame",{
        Size = UDim2.fromOffset(52,29),
        Position = UDim2.new(1,-67,0.5,-14),
        BackgroundColor3 = C.Grey,
        BorderSizePixel = 0
    },row)

    Corner(switch,30)

    local knob = New("Frame",{
        Size = UDim2.fromOffset(23,23),
        Position = UDim2.fromOffset(3,3),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0
    },switch)

    Corner(knob,30)

    local enabled = false

    local button = New("TextButton",{
        Size = UDim2.fromScale(1,1),
        BackgroundTransparency = 1,
        Text = ""
    },row)

    button.Activated:Connect(function()
        enabled = not enabled

        Tween(switch,{
            BackgroundColor3 = enabled
                and Color3.fromRGB(245,250,255)
                or C.Grey
        },0.2)

        Tween(knob,{
            Position = enabled
                and UDim2.fromOffset(26,3)
                or UDim2.fromOffset(3,3)
        },0.2)
    end)
end

--========================================================
-- SLIDER CONTROL
--========================================================

local function AddSlider(parent,name,minValue,maxValue,defaultValue)
    local row = Row(parent,76)

    Label(
        row,
        name,
        UDim2.new(0.65,0,0,30),
        UDim2.fromOffset(15,5),
        14
    )

    local valueLabel = Label(
        row,
        tostring(defaultValue),
        UDim2.fromOffset(85,25),
        UDim2.new(1,-100,0,5),
        14
    )

    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local percent = (defaultValue-minValue)/(maxValue-minValue)

    local bar = New("Frame",{
        Size = UDim2.new(1,-30,0,7),
        Position = UDim2.fromOffset(15,53),
        BackgroundColor3 = C.Grey,
        BorderSizePixel = 0
    },row)

    Corner(bar,10)

    local fill = New("Frame",{
        Size = UDim2.new(percent,0,1,0),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0
    },bar)

    Corner(fill,10)

    local knob = New("Frame",{
        Size = UDim2.fromOffset(16,16),
        Position = UDim2.new(percent,-8,0.5,-8),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0
    },bar)

    Corner(knob,20)

    local active = false

    local function Update(input)
        local p = math.clamp(
            (input.Position.X-bar.AbsolutePosition.X)
            /bar.AbsoluteSize.X,
            0,1
        )

        local value = math.floor(
            minValue+(maxValue-minValue)*p
        )

        valueLabel.Text = tostring(value)
        fill.Size = UDim2.new(p,0,1,0)
        knob.Position = UDim2.new(p,-8,0.5,-8)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = true
            Update(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if active and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            Update(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = false
        end
    end)
end

--========================================================
-- SELECTOR
--========================================================

local function AddSelector(parent,name,options)
    local row = Row(parent,58)

    Label(
        row,
        name,
        UDim2.new(0.45,0,1,0),
        UDim2.fromOffset(15,0),
        14
    )

    local index = 1

    local button = New("TextButton",{
        Size = UDim2.fromOffset(160,37),
        Position = UDim2.new(1,-173,0.5,-18),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 0.25,
        Text = options[index],
        TextColor3 = C.Text,
        TextSize = 13,
        Font = Enum.Font.Gotham,
        AutoButtonColor = false
    },row)

    Corner(button,13)
    Stroke(button,0.55,1)

    button.Activated:Connect(function()
        index = index % #options + 1
        button.Text = options[index]
    end)
end

--========================================================
-- HOME
--========================================================

local function HomePage()
    local page = CreatePage()

    Section(page,"PLAYER PROFILE")

    local profile = Row(page,205)

    local avatar = New("ImageLabel",{
        Size = UDim2.fromOffset(110,110),
        Position = UDim2.new(0.5,-55,0,12),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Image = ""
    },profile)

    Corner(avatar,22)
    Stroke(avatar,0.3,2)

    task.spawn(function()
        local success,image = pcall(function()
            return Players:GetUserThumbnailAsync(
                Player.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size150x150
            )
        end)

        if success then
            avatar.Image = image
        end
    end)

    local name = Label(
        profile,
        Player.DisplayName.."  (@"..Player.Name..")",
        UDim2.new(1,-20,0,30),
        UDim2.new(0,10,0,130),
        17
    )

    name.TextXAlignment = Enum.TextXAlignment.Center
    name.Font = Enum.Font.GothamBold

    local welcome = Label(
        profile,
        "Welcome to S1NGLE HUB",
        UDim2.new(1,-20,0,25),
        UDim2.new(0,10,0,163),
        13
    )

    welcome.TextXAlignment = Enum.TextXAlignment.Center

    Section(page,"ACCOUNT")

    local key = Row(page,55)

    Label(
        key,
        "KEY TYPE",
        UDim2.new(0.5,0,1,0),
        UDim2.fromOffset(16,0),
        15
    )

    local premium = Label(
        key,
        "PREMIUM",
        UDim2.fromOffset(130,55),
        UDim2.new(1,-145,0,0),
        15
    )

    premium.TextXAlignment = Enum.TextXAlignment.Right
    premium.Font = Enum.Font.GothamBold
end

--========================================================
-- COMBAT
--========================================================

local function CombatPage()
    local page = CreatePage()

    Section(page,"AIM SETTINGS")

    AddToggle(page,"AIMBOT")
    AddSlider(page,"AIMBOT FOV",0,500,100)

    AddToggle(page,"SILENT AIM")
    AddSlider(page,"SILENT AIM FOV",0,500,100)

    AddToggle(page,"TRIGGERBOT")
    AddSlider(page,"HIT CHANCE",0,100,100)

    AddSelector(page,"BODY PART TARGET",{
        "Head","Torso","HumanoidRootPart","Random"
    })

    AddToggle(page,"TEAM CHECK")
end

--========================================================
-- ESP
--========================================================

local function ESPPage()
    local page = CreatePage()

    Section(page,"ESP SETTINGS")

    AddToggle(page,"PLAYERS ESP")
    AddToggle(page,"ROLE COLORS")
    AddToggle(page,"CHAMS")
    AddToggle(page,"BULLET TRACERS")
    AddToggle(page,"TEAM CHECK")
end

--========================================================
-- MOVEMENT
--========================================================

local function MovementPage()
    local page = CreatePage()

    Section(page,"MOVEMENT SETTINGS")

    AddToggle(page,"SPEED")
    AddSlider(page,"SPEED VALUE",0,500,16)

    AddToggle(page,"JUMP")
    AddSlider(page,"JUMP VALUE",0,500,50)

    AddToggle(page,"FLY")
    AddToggle(page,"NOCLIP")
end

--========================================================
-- AUTOFARM
--========================================================

local function AutofarmPage()
    local page = CreatePage()

    Section(page,"AUTOFARM SETTINGS")

    AddToggle(page,"AUTOFARM")
    AddSlider(page,"AUTOFARM SPEED",0,500,25)

    Section(page,"GOAL SETTINGS")
    AddSlider(page,"GOAL ($)",0,10000000,0)
end

--========================================================
-- SETTINGS
--========================================================

local function SettingsPage()
    local page = CreatePage()

    Section(page,"CONFIGURATION")

    local config = Row(page,65)

    Label(
        config,
        "CONFIG LIST",
        UDim2.new(0.5,0,1,0),
        UDim2.fromOffset(15,0),
        15
    )

    local button = New("TextButton",{
        Size = UDim2.fromOffset(140,38),
        Position = UDim2.new(1,-155,0.5,-19),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 0.3,
        Text = "SELECT CONFIG",
        TextColor3 = C.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12
    },config)

    Corner(button,12)
    Stroke(button,0.6,1)

    local footer = Label(
        page,
        "HUB MADE BY S1NGLE",
        UDim2.new(1,0,0,35),
        UDim2.new(),
        14
    )

    footer.Font = Enum.Font.GothamBold
    footer.TextXAlignment = Enum.TextXAlignment.Center
end

--========================================================
-- TAB SYSTEM
--========================================================

local Pages = {
    HOME = HomePage,
    COMBAT = CombatPage,
    ESP = ESPPage,
    MOVEMENT = MovementPage,
    AUTOFARM = AutofarmPage,
    SETTINGS = SettingsPage
}

local Tabs = {}

local function SelectTab(name)
    if not Pages[name] then return end

    for tabName,button in pairs(Tabs) do
        local selected = tabName == name

        Tween(button,{
            BackgroundTransparency = selected and 0.15 or 0.55
        },0.2)
    end

    Pages[name]()
end

local TabNames = {
    "HOME",
    "COMBAT",
    "ESP",
    "MOVEMENT",
    "AUTOFARM",
    "SETTINGS"
}

for index,name in ipairs(TabNames) do
    local button = New("TextButton",{
        Name = name,
        Size = UDim2.new(1,-18,0,52),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        Text = name,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        LayoutOrder = index,
        AutoButtonColor = false
    },Sidebar)

    Corner(button,17)
    Stroke(button,0.6,1)

    Tabs[name] = button

    button.Activated:Connect(function()
        SelectTab(name)
    end)
end

--========================================================
-- FLOATING LIGHTNING ORB
--========================================================

local Floating = New("TextButton",{
    Name = "S1NGLE_FLOATING",
    Size = UDim2.fromOffset(62,62),
    Position = UDim2.new(1,-85,0.72,0),
    BackgroundColor3 = C.Dark,
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 200
},Gui)

Corner(Floating,100)
Stroke(Floating,0.08,2)

local OrbInner = New("Frame",{
    Size = UDim2.new(1,-9,1,-9),
    Position = UDim2.fromOffset(4.5,4.5),
    BackgroundColor3 = C.White,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    ZIndex = 201
},Floating)

Corner(OrbInner,100)
Stroke(OrbInner,0.35,1)

local OrbBolt = New("TextLabel",{
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Text = "⚡",
    TextColor3 = C.White,
    TextSize = 29,
    Font = Enum.Font.GothamBold,
    ZIndex = 202
},OrbInner)

-- Orb breathing
task.spawn(function()
    while Gui.Parent and Floating.Parent do
        Tween(Floating,{
            BackgroundTransparency = 0.08
        },1.2)

        task.wait(1.2)

        Tween(Floating,{
            BackgroundTransparency = 0.25
        },1.2)

        task.wait(1.2)
    end
end)

-- Orb dragging and clicking
local OrbDragging = false
local OrbMoved = false
local OrbStart
local OrbPosition

Floating.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        OrbDragging = true
        OrbMoved = false
        OrbStart = input.Position
        OrbPosition = Floating.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not OrbDragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position-OrbStart

        if delta.Magnitude > 8 then
            OrbMoved = true
        end

if OrbMoved then
            Floating.Position = UDim2.new(
                OrbPosition.X.Scale,
                OrbPosition.X.Offset+delta.X,
                OrbPosition.Y.Scale,
                OrbPosition.Y.Offset+delta.Y
            )
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        if OrbDragging then
            OrbDragging = false

            if not OrbMoved then
                Main.Visible = not Main.Visible
            end
        end
    end
end)

--========================================================
-- RESPONSIVE SCALING
--========================================================

local Scale = New("UIScale",{
    Scale = 1
},Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize

    Scale.Scale = math.min(
        1,
        viewport.X/790,
        viewport.Y/510
    )
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(UpdateScale)
end

--========================================================
-- STARTUP CHARGING ANIMATION
--========================================================
Main.Visible = false
Floating.Visible = false

local ChargeDuration = 2
local StartTime = os.clock()

-- Charge ring clockwise from 0 to 100
for step = 0,100 do

    local elapsed = os.clock()-StartTime
    local progress = math.clamp(elapsed/ChargeDuration,0,1)

    local percent = math.floor(progress*100)

    Percent.Text = percent.."%"

    local activeSegments = math.floor(
        (progress*SegmentCount)+0.5
    )

    for i,segment in ipairs(Segments) do
        local active = i <= activeSegments

        Tween(segment,{
            BackgroundTransparency = active and 0 or 0.9,
            BackgroundColor3 = C.White
        },0.04)
    end

    -- Lightning pulse
    local pulse = 1 + math.sin(os.clock()*8)*0.08

    Bolt.TextSize = 43*pulse

    task.wait(ChargeDuration/100)
end

-- Ensure final 100%
Percent.Text = "100%"

for _,segment in ipairs(Segments) do
    segment.BackgroundTransparency = 0
end

-- Small completion pause
task.wait(0.12)

-- Fade loader
Tween(Loader,{
    BackgroundTransparency = 1
},0.3)

for _,obj in ipairs(Loader:GetDescendants()) do
    if obj:IsA("TextLabel") then
        Tween(obj,{
            TextTransparency = 1
        },0.3)

    elseif obj:IsA("UIStroke") then
        Tween(obj,{
            Transparency = 1
        },0.3)

    elseif obj:IsA("Frame") then
        Tween(obj,{
            BackgroundTransparency = 1
        },0.3)
    end
end

task.wait(0.35)

Loader:Destroy()

-- Open hub
Main.Visible = true
Floating.Visible = true

Main.BackgroundTransparency = 1

Tween(Main,{
    BackgroundTransparency = 0.28
},0.5)

SelectTab("HOME")

print("S1NGLE HUB - LOADED")
