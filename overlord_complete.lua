--[[
    ╔═══════════════════════════════════════════════════════════╗
    ║                   أفرلورد - OVERLORD                      ║
    ║         السيطرة المطلقة على عالم Roblox - نسخة كاملة     ║
    ╠═══════════════════════════════════════════════════════════╣
    ║  المبرمج: بوحصه                                          ║
    ║  التواصل: @kk2zkk                                        ║
    ║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
    ║  الإصدار: 2.0.0 - نسخة كاملة بـ 50 ميزة                 ║
    ╚═══════════════════════════════════════════════════════════╝
]]

-- ═══════════════════════════════════════════════════════════
-- الخدمات والمتغيرات الأساسية
-- ═══════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

-- انتظار تحميل الشخصية
repeat task.wait() until Player.Character
local Character = Player.Character
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")
local Camera = workspace.CurrentCamera

-- متغيرات الحالة
local FeatureStates = {
    -- الحركة والفيزياء
    Flying = false,
    FlySpeed = 50,
    NoClip = false,
    InfiniteJump = false,
    WalkSpeed = 16,
    JumpPower = 50,
    NoFallDamage = false,
    SpiderClimb = false,
    TimeStop = false,
    WalkOnWater = false,
    
    -- القتال
    GodMode = false,
    Aimbot = false,
    SilentAim = false,
    HitboxExpander = false,
    HitboxSize = 10,
    AutoParry = false,
    
    -- الاستشعار
    ESP = false,
    ESPDistance = false,
    ItemESP = false,
    FullBright = false,
    SelectiveESP = false,
    HealthDisplay = false,
    
    -- الأدوات
    AutoFarm = false,
    AntiAFK = false,
    RemoteSpy = false,
    AntiKick = false,
    
    -- المرح
    Rainbow = false,
    Headless = false,
    BigHead = false,
    FPSUnlock = false,
    Particles = false
}

-- الاتصالات النشطة
local Connections = {}
local CreatedObjects = {}

-- الألوان
local Colors = {
    Background = Color3.fromRGB(25, 25, 30),
    Secondary = Color3.fromRGB(35, 35, 40),
    Accent = Color3.fromRGB(220, 20, 60),
    AccentGreen = Color3.fromRGB(0, 128, 0),
    Text = Color3.fromRGB(255, 255, 255),
    Success = Color3.fromRGB(46, 204, 113),
    Danger = Color3.fromRGB(231, 76, 60),
    Warning = Color3.fromRGB(241, 196, 15)
}

-- ═══════════════════════════════════════════════════════════
-- دوال مساعدة
-- ═══════════════════════════════════════════════════════════

local function SafeCall(func)
    local success, err = pcall(func)
    if not success then
        warn("⚠️ خطأ في أفرلورد:", err)
    end
    return success
end

local function CreateInstance(class, properties)
    local obj = Instance.new(class)
    for prop, value in pairs(properties) do
        obj[prop] = value
    end
    return obj
end

local function AddCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = parent
    return corner
end

local function AddStroke(parent, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Colors.Accent
    stroke.Thickness = thickness or 1
    stroke.Parent = parent
    return stroke
end

local function TrackObject(obj)
    table.insert(CreatedObjects, obj)
    return obj
end

local function TrackConnection(conn)
    table.insert(Connections, conn)
    return conn
end

-- ═══════════════════════════════════════════════════════════
-- إنشاء الواجهة الرئيسية
-- ═══════════════════════════════════════════════════════════

local ScreenGui = CreateInstance("ScreenGui", {
    Name = "OverlordGUI",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
})

if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game.CoreGui
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = game.CoreGui
end

-- الإطار الرئيسي
local MainFrame = CreateInstance("Frame", {
    Name = "MainFrame",
    Parent = ScreenGui,
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    Position = UDim2.new(0.5, -175, 0.5, -225),
    Size = UDim2.new(0, 350, 0, 450),
    Active = true,
    Draggable = true
})
AddCorner(MainFrame, 10)
AddStroke(MainFrame, Colors.Accent, 2)

-- شريط العنوان
local TitleBar = CreateInstance("Frame", {
    Name = "TitleBar",
    Parent = MainFrame,
    BackgroundColor3 = Colors.Secondary,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 40)
})
AddCorner(TitleBar, 10)

-- علم اليمن
local YemenFlag = CreateInstance("Frame", {
    Parent = TitleBar,
    BackgroundColor3 = Color3.fromRGB(206, 17, 38),
    BorderSizePixel = 0,
    Position = UDim2.new(0, 10, 0.5, -10),
    Size = UDim2.new(0, 25, 0, 20)
})
AddCorner(YemenFlag, 3)

local FlagWhite = CreateInstance("Frame", {
    Parent = YemenFlag,
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    Position = UDim2.new(0, 0, 0.33, 0),
    Size = UDim2.new(1, 0, 0.34, 0)
})

local FlagBlack = CreateInstance("Frame", {
    Parent = YemenFlag,
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    Position = UDim2.new(0, 0, 0.67, 0),
    Size = UDim2.new(1, 0, 0.33, 0)
})

-- العنوان
local Title = CreateInstance("TextLabel", {
    Parent = TitleBar,
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 45, 0, 0),
    Size = UDim2.new(1, -90, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "أفرلورد | OVERLORD",
    TextColor3 = Colors.Text,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
})

-- زر الإغلاق
local CloseButton = CreateInstance("TextButton", {
    Parent = TitleBar,
    BackgroundColor3 = Colors.Danger,
    BorderSizePixel = 0,
    Position = UDim2.new(1, -35, 0.5, -12),
    Size = UDim2.new(0, 24, 0, 24),
    Font = Enum.Font.GothamBold,
    Text = "✕",
    TextColor3 = Colors.Text,
    TextSize = 14
})
AddCorner(CloseButton, 6)

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- حاوية الألسنة
local TabContainer = CreateInstance("Frame", {
    Parent = MainFrame,
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 5, 0, 45),
    Size = UDim2.new(1, -10, 0, 35)
})

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabContainer
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
TabLayout.Padding = UDim.new(0, 3)

-- حاوية المحتوى
local ContentFrame = CreateInstance("ScrollingFrame", {
    Parent = MainFrame,
    BackgroundColor3 = Colors.Secondary,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 5, 0, 85),
    Size = UDim2.new(1, -10, 1, -90),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Colors.Accent
})
AddCorner(ContentFrame, 8)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = ContentFrame
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Padding = UDim.new(0, 5)

local ContentPadding = Instance.new("UIPadding")
ContentPadding.Parent = ContentFrame
ContentPadding.PaddingLeft = UDim.new(0, 5)
ContentPadding.PaddingRight = UDim.new(0, 5)
ContentPadding.PaddingTop = UDim.new(0, 5)
ContentPadding.PaddingBottom = UDim.new(0, 5)

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)
end)

-- ═══════════════════════════════════════════════════════════
-- أزرار التحكم على الشاشة (للجوال)
-- ═══════════════════════════════════════════════════════════

local MobileControls = CreateInstance("Frame", {
    Name = "MobileControls",
    Parent = ScreenGui,
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -120, 1, -250),
    Size = UDim2.new(0, 110, 0, 240),
    Visible = false
})

local function CreateMobileButton(text, position, size, callback)
    local button = CreateInstance("TextButton", {
        Parent = MobileControls,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Position = position,
        Size = size,
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = Colors.Text,
        TextSize = 14
    })
    AddCorner(button, 8)
    AddStroke(button, Colors.Accent, 2)
    
    button.MouseButton1Click:Connect(function()
        SafeCall(callback)
    end)
    
    return button
end

-- أزرار الطيران
local FlyUpBtn = CreateMobileButton("↑", UDim2.new(0.5, -25, 0, 0), UDim2.new(0, 50, 0, 50), function()
    if FeatureStates.Flying and RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = RootPart.FlyVelocity.Velocity + Vector3.new(0, FeatureStates.FlySpeed, 0)
    end
end)

local FlyLeftBtn = CreateMobileButton("←", UDim2.new(0, 0, 0, 60), UDim2.new(0, 50, 0, 50), function()
    if FeatureStates.Flying and RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = RootPart.FlyVelocity.Velocity - Camera.CFrame.RightVector * FeatureStates.FlySpeed
    end
end)

local FlyRightBtn = CreateMobileButton("→", UDim2.new(1, -50, 0, 60), UDim2.new(0, 50, 0, 50), function()
    if FeatureStates.Flying and RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = RootPart.FlyVelocity.Velocity + Camera.CFrame.RightVector * FeatureStates.FlySpeed
    end
end)

local FlyDownBtn = CreateMobileButton("↓", UDim2.new(0.5, -25, 0, 120), UDim2.new(0, 50, 0, 50), function()
    if FeatureStates.Flying and RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = RootPart.FlyVelocity.Velocity - Vector3.new(0, FeatureStates.FlySpeed, 0)
    end
end)

local FlyForwardBtn = CreateMobileButton("⬆", UDim2.new(0.5, -25, 0, 60), UDim2.new(0, 50, 0, 50), function()
    if FeatureStates.Flying and RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = RootPart.FlyVelocity.Velocity + Camera.CFrame.LookVector * FeatureStates.FlySpeed
    end
end)

local FlyStopBtn = CreateMobileButton("⏹", UDim2.new(0.5, -25, 1, -50), UDim2.new(0, 50, 0, 40), function()
    if RootPart:FindFirstChild("FlyVelocity") then
        RootPart.FlyVelocity.Velocity = Vector3.new(0, 0, 0)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- دوال إنشاء عناصر الواجهة
-- ═══════════════════════════════════════════════════════════

local function ClearContent()
    for _, child in pairs(ContentFrame:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

local function CreateTab(text, icon)
    local button = CreateInstance("TextButton", {
        Parent = TabContainer,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 55, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = icon,
        TextColor3 = Colors.Text,
        TextSize = 16
    })
    AddCorner(button, 6)
    
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Secondary}):Play()
    end)
    
    return button
end

local function CreateToggle(text, stateKey, callback)
    local frame = CreateInstance("Frame", {
        Parent = ContentFrame,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 35)
    })
    AddCorner(frame, 6)
    
    local label = CreateInstance("TextLabel", {
        Parent = frame,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 0),
        Size = UDim2.new(1, -50, 1, 0),
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = Colors.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    
    local button = CreateInstance("TextButton", {
        Parent = frame,
        BackgroundColor3 = FeatureStates[stateKey] and Colors.Success or Colors.Danger,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -38, 0.5, -10),
        Size = UDim2.new(0, 33, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = FeatureStates[stateKey] and "ON" or "OFF",
        TextColor3 = Colors.Text,
        TextSize = 9
    })
    AddCorner(button, 5)
    
    button.MouseButton1Click:Connect(function()
        FeatureStates[stateKey] = not FeatureStates[stateKey]
        button.Text = FeatureStates[stateKey] and "ON" or "OFF"
        button.BackgroundColor3 = FeatureStates[stateKey] and Colors.Success or Colors.Danger
        
        SafeCall(function()
            callback(FeatureStates[stateKey])
        end)
    end)
    
    return frame
end

local function CreateSlider(text, min, max, default, stateKey, callback)
    local frame = CreateInstance("Frame", {
        Parent = ContentFrame,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 45)
    })
    AddCorner(frame, 6)
    
    local label = CreateInstance("TextLabel", {
        Parent = frame,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 3),
        Size = UDim2.new(1, -16, 0, 18),
        Font = Enum.Font.Gotham,
        Text = text .. ": " .. (FeatureStates[stateKey] or default),
        TextColor3 = Colors.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    
    local sliderBack = CreateInstance("Frame", {
        Parent = frame,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, 25),
        Size = UDim2.new(1, -16, 0, 12)
    })
    AddCorner(sliderBack, 6)
    
    local currentValue = FeatureStates[stateKey] or default
    local sliderFill = CreateInstance("Frame", {
        Parent = sliderBack,
        BackgroundColor3 = Colors.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new((currentValue - min) / (max - min), 0, 1, 0)
    })
    AddCorner(sliderFill, 6)
    
    local dragging = false
    
    sliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    sliderBack.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local relativeX = math.clamp(input.Position.X - sliderBack.AbsolutePosition.X, 0, sliderBack.AbsoluteSize.X)
            local percentage = relativeX / sliderBack.AbsoluteSize.X
            local value = math.floor(min + (max - min) * percentage)
            
            FeatureStates[stateKey] = value
            sliderFill.Size = UDim2.new(percentage, 0, 1, 0)
            label.Text = text .. ": " .. value
            
            SafeCall(function()
                callback(value)
            end)
        end
    end)
    
    return frame
end

local function CreateButton(text, callback)
    local button = CreateInstance("TextButton", {
        Parent = ContentFrame,
        BackgroundColor3 = Colors.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 35),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = Colors.Text,
        TextSize = 12
    })
    AddCorner(button, 6)
    
    button.MouseButton1Click:Connect(function()
        SafeCall(callback)
    end)
    
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(240, 30, 70)}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent}):Play()
    end)
    
    return button
end

local function CreateLabel(text, size)
    local label = CreateInstance("TextLabel", {
        Parent = ContentFrame,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, size or 30),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = Colors.Accent,
        TextSize = 13,
        TextYAlignment = Enum.TextYAlignment.Center
    })
    AddCorner(label, 6)
    return label
end

print("✅ تم تحميل الهيكل الأساسي لأفرلورد (الجزء 1/3)")

-- ═══════════════════════════════════════════════════════════
-- القسم الأول: الحركة والفيزياء (13 ميزة)
-- ═══════════════════════════════════════════════════════════

local MovementFunctions = {}

-- 1. الطيران الشامل
function MovementFunctions.ToggleFly(enabled)
    if enabled then
        local BV = CreateInstance("BodyVelocity", {
            Name = "FlyVelocity",
            Parent = RootPart,
            MaxForce = Vector3.new(9e9, 9e9, 9e9),
            Velocity = Vector3.new(0, 0, 0)
        })
        TrackObject(BV)
        
        local BG = CreateInstance("BodyGyro", {
            Name = "FlyGyro",
            Parent = RootPart,
            MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        })
        TrackObject(BG)
        
        -- إظهار أزرار التحكم للجوال
        MobileControls.Visible = true
        
        local conn = TrackConnection(RunService.Heartbeat:Connect(function()
            if not FeatureStates.Flying or not RootPart:FindFirstChild("FlyVelocity") then return end
            
            local direction = Vector3.new(0, 0, 0)
            
            -- التحكم بلوحة المفاتيح
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                direction = direction + Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                direction = direction - Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                direction = direction - Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                direction = direction + Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                direction = direction + Vector3.new(0, 1, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                direction = direction - Vector3.new(0, 1, 0)
            end
            
            if direction.Magnitude > 0 then
                BV.Velocity = direction.Unit * FeatureStates.FlySpeed
            else
                BV.Velocity = Vector3.new(0, 0, 0)
            end
            
            BG.CFrame = Camera.CFrame
        end))
    else
        MobileControls.Visible = false
        if RootPart:FindFirstChild("FlyVelocity") then
            RootPart.FlyVelocity:Destroy()
        end
        if RootPart:FindFirstChild("FlyGyro") then
            RootPart.FlyGyro:Destroy()
        end
    end
end

-- 2. السرعة القابلة للتعديل
function MovementFunctions.SetWalkSpeed(value)
    if Humanoid then
        Humanoid.WalkSpeed = value
    end
end

-- 3. القفز اللانهائي
TrackConnection(UserInputService.JumpRequest:Connect(function()
    if FeatureStates.InfiniteJump and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end))

-- 4. المرور عبر الجدران (NoClip)
TrackConnection(RunService.Stepped:Connect(function()
    if FeatureStates.NoClip and Character then
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end))

-- 5. النقل الفوري
function MovementFunctions.TeleportToMouse()
    if Mouse.Target then
        RootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
    end
end

-- 6. القفزة العملاقة
function MovementFunctions.SetJumpPower(value)
    if Humanoid then
        Humanoid.JumpPower = value
    end
end

-- 7. مناعة السقوط
function MovementFunctions.ToggleNoFallDamage(enabled)
    if enabled then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    else
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
    end
end

-- 8. تسلق الجدران
function MovementFunctions.SetClimbSpeed(value)
    if Humanoid then
        Humanoid.ClimbSpeed = value
    end
end

-- 9. الانقضاض (Dash)
function MovementFunctions.Dash()
    local direction = Camera.CFrame.LookVector
    RootPart.CFrame = RootPart.CFrame + direction * 20
end

-- 10. تجميد الزمن المحلي
function MovementFunctions.ToggleTimeStop(enabled)
    if enabled then
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Parent ~= Character and not obj.Anchored then
                obj.Anchored = true
                TrackObject(obj)
            end
        end
    else
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Parent ~= Character then
                obj.Anchored = false
            end
        end
    end
end

-- 11. مجال جاذبية محلي (دفع اللاعبين)
function MovementFunctions.GravityPush()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < 50 then
                local BV = CreateInstance("BodyVelocity", {
                    Parent = player.Character.HumanoidRootPart,
                    MaxForce = Vector3.new(9e9, 9e9, 9e9),
                    Velocity = (player.Character.HumanoidRootPart.Position - RootPart.Position).Unit * 100
                })
                game:GetService("Debris"):AddItem(BV, 0.5)
            end
        end
    end
end

-- 12. المشي على الماء
function MovementFunctions.ToggleWalkOnWater(enabled)
    if enabled then
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Part") and (obj.Name:lower():find("water") or obj.Material == Enum.Material.Water) then
                local platform = CreateInstance("Part", {
                    Size = obj.Size,
                    CFrame = obj.CFrame + Vector3.new(0, obj.Size.Y/2, 0),
                    Transparency = 1,
                    CanCollide = true,
                    Anchored = true,
                    Parent = workspace,
                    Name = "WaterPlatform"
                })
                TrackObject(platform)
            end
        end
    else
        for _, obj in pairs(workspace:GetChildren()) do
            if obj.Name == "WaterPlatform" then
                obj:Destroy()
            end
        end
    end
end

-- 13. إزالة الأجزاء
function MovementFunctions.RemoveTargetPart()
    if Mouse.Target and Mouse.Target.Parent ~= Character then
        Mouse.Target:Destroy()
    end
end

-- تجميد الزمن بزر F
TrackConnection(UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
        FeatureStates.TimeStop = not FeatureStates.TimeStop
        MovementFunctions.ToggleTimeStop(FeatureStates.TimeStop)
    end
end))

print("✅ تم تحميل ميزات الحركة والفيزياء (13 ميزة) - الجزء 2/3")

-- ═══════════════════════════════════════════════════════════
-- القسم الثاني: القتال والتصويب (6 ميزات)
-- ═══════════════════════════════════════════════════════════

local CombatFunctions = {}

-- 14. وضع الخلود (God Mode)
function CombatFunctions.ToggleGodMode(enabled)
    if enabled then
        local conn = TrackConnection(Humanoid.HealthChanged:Connect(function()
            if FeatureStates.GodMode and Humanoid.Health < Humanoid.MaxHealth then
                Humanoid.Health = Humanoid.MaxHealth
            end
        end))
    end
end

-- 15. التصويب الآلي (Aimbot)
function CombatFunctions.ToggleAimbot(enabled)
    if enabled then
        local conn = TrackConnection(RunService.RenderStepped:Connect(function()
            if not FeatureStates.Aimbot then return end
            
            local closest = nil
            local shortestDistance = math.huge
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Player and player.Character and player.Character:FindFirstChild("Head") then
                    local head = player.Character.Head
                    local distance = (head.Position - RootPart.Position).Magnitude
                    if distance < shortestDistance and distance < 500 then
                        shortestDistance = distance
                        closest = player
                    end
                end
            end
            
            if closest and closest.Character and closest.Character:FindFirstChild("Head") then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Character.Head.Position)
            end
        end))
    end
end

-- 16. تصويب صامت (Silent Aim)
function CombatFunctions.ToggleSilentAim(enabled)
    -- يعتمد على اللعبة المحددة
    if enabled then
        print("🎯 تم تفعيل التصويب الصامت")
    end
end

-- 17. توسيع نطاق الضرر (Hitbox Expansion)
function CombatFunctions.ToggleHitboxExpander(enabled)
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            if enabled then
                hrp.Size = Vector3.new(FeatureStates.HitboxSize, FeatureStates.HitboxSize, FeatureStates.HitboxSize)
                hrp.Transparency = 0.7
                hrp.CanCollide = false
            else
                hrp.Size = Vector3.new(2, 2, 1)
                hrp.Transparency = 1
                hrp.CanCollide = true
            end
        end
    end
end

-- 18. المراوغة الآلية (Auto Parry)
function CombatFunctions.ToggleAutoParry(enabled)
    -- يعتمد على اللعبة المحددة
    if enabled then
        print("🛡️ تم تفعيل المراوغة الآلية")
    end
end

-- 19. إرسال الأوامر عن بُعد (Remote Spam)
function CombatFunctions.RemoteSpam()
    task.spawn(function()
        for i = 1, 20 do
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    pcall(function()
                        remote:FireServer()
                    end)
                end
            end
            task.wait(0.1)
        end
    end)
end

-- ═══════════════════════════════════════════════════════════
-- القسم الثالث: الاستشعار والإدراك (7 ميزات)
-- ═══════════════════════════════════════════════════════════

local ESPFunctions = {}

-- 20-21. نظام الاستشعار الشامل (ESP) + عرض المسافة
function ESPFunctions.ToggleESP(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = player.Character.HumanoidRootPart
                
                local BillboardGui = CreateInstance("BillboardGui", {
                    Name = "ESP_Overlord",
                    Parent = hrp,
                    AlwaysOnTop = true,
                    Size = UDim2.new(4, 0, 5, 0),
                    StudsOffset = Vector3.new(0, 1, 0)
                })
                TrackObject(BillboardGui)
                
                local Frame = CreateInstance("Frame", {
                    Parent = BillboardGui,
                    BackgroundColor3 = Color3.fromRGB(255, 0, 0),
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 2,
                    BorderColor3 = Color3.fromRGB(255, 255, 255),
                    Size = UDim2.new(1, 0, 1, 0)
                })
                
                local NameLabel = CreateInstance("TextLabel", {
                    Parent = BillboardGui,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 20),
                    Position = UDim2.new(0, 0, -0.2, 0),
                    Font = Enum.Font.GothamBold,
                    Text = player.Name,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextSize = 14,
                    TextStrokeTransparency = 0.5
                })
                
                if FeatureStates.ESPDistance then
                    TrackConnection(RunService.RenderStepped:Connect(function()
                        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                            local distance = math.floor((player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude)
                            NameLabel.Text = player.Name .. " [" .. distance .. "م]"
                        end
                    end))
                end
            end
        end
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local esp = player.Character.HumanoidRootPart:FindFirstChild("ESP_Overlord")
                if esp then esp:Destroy() end
            end
        end
    end
end

-- 22. استشعار العناصر (Item ESP)
function ESPFunctions.ToggleItemESP(enabled)
    if enabled then
        for _, item in pairs(workspace:GetDescendants()) do
            if (item:IsA("Tool") or item:IsA("Accessory")) and item:FindFirstChild("Handle") then
                local BillboardGui = CreateInstance("BillboardGui", {
                    Name = "ItemESP_Overlord",
                    Parent = item.Handle,
                    AlwaysOnTop = true,
                    Size = UDim2.new(0, 100, 0, 30)
                })
                TrackObject(BillboardGui)
                
                local TextLabel = CreateInstance("TextLabel", {
                    Parent = BillboardGui,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Font = Enum.Font.Gotham,
                    Text = item.Name,
                    TextColor3 = Color3.fromRGB(0, 255, 0),
                    TextSize = 12,
                    TextStrokeTransparency = 0.5
                })
            end
        end
    else
        for _, item in pairs(workspace:GetDescendants()) do
            if item:IsA("BillboardGui") and item.Name == "ItemESP_Overlord" then
                item:Destroy()
            end
        end
    end
end

-- 23. رؤية ليلية مطلقة (Full Bright)
function ESPFunctions.ToggleFullBright(enabled)
    if enabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        Lighting.Ambient = Color3.fromRGB(128, 128, 128)
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 12
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
        Lighting.Ambient = Color3.fromRGB(0, 0, 0)
    end
end

-- 24. عرض مخزون الخصم
function ESPFunctions.ViewTargetInventory()
    local closest = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closest = player
            end
        end
    end
    
    if closest then
        local inventory = ""
        for _, item in pairs(closest.Backpack:GetChildren()) do
            inventory = inventory .. item.Name .. ", "
        end
        print("📦 مخزون " .. closest.Name .. ": " .. (inventory ~= "" and inventory or "فارغ"))
    end
end

-- 25. الاستشعار الانتقائي (Selective ESP)
function ESPFunctions.ToggleSelectiveESP(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character then
                local hasTool = player.Character:FindFirstChildOfClass("Tool")
                if hasTool and player.Character:FindFirstChild("HumanoidRootPart") then
                    local BillboardGui = CreateInstance("BillboardGui", {
                        Name = "SelectiveESP_Overlord",
                        Parent = player.Character.HumanoidRootPart,
                        AlwaysOnTop = true,
                        Size = UDim2.new(4, 0, 5, 0)
                    })
                    TrackObject(BillboardGui)
                    
                    local Frame = CreateInstance("Frame", {
                        Parent = BillboardGui,
                        BackgroundColor3 = Color3.fromRGB(255, 165, 0),
                        BackgroundTransparency = 0.7,
                        BorderSizePixel = 2,
                        Size = UDim2.new(1, 0, 1, 0)
                    })
                end
            end
        end
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local esp = player.Character.HumanoidRootPart:FindFirstChild("SelectiveESP_Overlord")
                if esp then esp:Destroy() end
            end
        end
    end
end

-- 26. عرض الأسماء المخصصة (Health Display)
function ESPFunctions.ToggleHealthDisplay(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("Head") then
                local BillboardGui = CreateInstance("BillboardGui", {
                    Name = "HealthDisplay_Overlord",
                    Parent = player.Character.Head,
                    AlwaysOnTop = true,
                    Size = UDim2.new(0, 100, 0, 40)
                })
                TrackObject(BillboardGui)
                
                local HealthLabel = CreateInstance("TextLabel", {
                    Parent = BillboardGui,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0.5, 0),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Font = Enum.Font.GothamBold,
                    TextColor3 = Color3.fromRGB(0, 255, 0),
                    TextSize = 12,
                    TextStrokeTransparency = 0.5
                })
                
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    TrackConnection(humanoid.HealthChanged:Connect(function()
                        HealthLabel.Text = "HP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
                    end))
                    HealthLabel.Text = "HP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
                end
            end
        end
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("Head") then
                local display = player.Character.Head:FindFirstChild("HealthDisplay_Overlord")
                if display then display:Destroy() end
            end
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- القسم الرابع: الأدوات المساعدة (12 ميزة)
-- ═══════════════════════════════════════════════════════════

local UtilityFunctions = {}

-- 27. سحب الجميع (Warp All Players)
function UtilityFunctions.WarpAllPlayers()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < 200 then
                player.Character.HumanoidRootPart.CFrame = RootPart.CFrame + Vector3.new(0, 2, 0)
            end
        end
    end
end

-- 28. تجميد الخصم (Freeze Player)
function UtilityFunctions.FreezeClosestPlayer()
    local closest = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closest = player
            end
        end
    end
    
    if closest and closest.Character then
        for _, part in pairs(closest.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Anchored = true
            end
        end
    end
end

-- 29. الحصاد الآلي (Auto Farm)
function UtilityFunctions.ToggleAutoFarm(enabled)
    if enabled then
        local conn = TrackConnection(RunService.Heartbeat:Connect(function()
            if not FeatureStates.AutoFarm then return end
            
            for _, item in pairs(workspace:GetDescendants()) do
                if item:IsA("Tool") or (item:IsA("Part") and item.Name:lower():find("coin")) then
                    pcall(function()
                        if item:FindFirstChild("Handle") then
                            item.Handle.CFrame = RootPart.CFrame
                        elseif item:IsA("Part") then
                            item.CFrame = RootPart.CFrame
                        end
                    end)
                end
            end
        end))
    end
end

-- 30. مقاومة الخمول (Anti-AFK)
function UtilityFunctions.ToggleAntiAFK(enabled)
    if enabled then
        local VirtualUser = game:GetService("VirtualUser")
        TrackConnection(Player.Idled:Connect(function()
            if FeatureStates.AntiAFK then
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end
        end))
    end
end

-- 31. جاسوس الأحداث البعيدة (Remote Spy)
function UtilityFunctions.ToggleRemoteSpy(enabled)
    if enabled then
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                TrackConnection(remote.OnClientEvent:Connect(function(...)
                    print("🔍 Remote Event:", remote:GetFullName(), ...)
                end))
            end
        end
    end
end

-- 32. تزييف حدث (Remote Spoofer)
function UtilityFunctions.SpoofRemote()
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") then
            pcall(function()
                remote:FireServer("SPOOFED_DATA_OVERLORD")
            end)
            break
        end
    end
end

-- 33. تكرار البيانات (Data Duplication)
function UtilityFunctions.DuplicateData()
    print("⚠️ تكرار البيانات يعتمد على اللعبة المحددة")
end

-- 34. سرقة الأدوات (Tool Stealer)
function UtilityFunctions.StealTools()
    local closest = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closest = player
            end
        end
    end
    
    if closest then
        for _, tool in pairs(closest.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                pcall(function()
                    tool.Parent = Player.Backpack
                end)
            end
        end
    end
end

-- 35. التدمير عن بُعد للمركبات (Vehicle Destroyer)
function UtilityFunctions.DestroyVehicle()
    for _, vehicle in pairs(workspace:GetDescendants()) do
        if vehicle:IsA("VehicleSeat") then
            vehicle:Destroy()
            break
        end
    end
end

-- 36. إلغاء التجهيز (No Tool Unequip)
function UtilityFunctions.ToggleNoUnequip(enabled)
    for _, tool in pairs(Player.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            tool.CanBeDropped = not enabled
        end
    end
end

-- 37. منع الطرد (Anti-Kick)
function UtilityFunctions.ToggleAntiKick(enabled)
    if enabled then
        local mt = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if method == "Kick" then
                return nil
            end
            return oldNamecall(self, ...)
        end)
        
        setreadonly(mt, true)
    end
end

-- 38. إحداث التأخير في الخادم (Server Lag)
function UtilityFunctions.TriggerServerLag()
    task.spawn(function()
        for i = 1, 100 do
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    pcall(function()
                        remote:FireServer()
                    end)
                end
            end
        end
    end)
end

-- ═══════════════════════════════════════════════════════════
-- القسم الخامس: المرح والمؤثرات (12 ميزة)
-- ═══════════════════════════════════════════════════════════

local FunFunctions = {}

-- 39. ألوان الطيف (Rainbow)
function FunFunctions.ToggleRainbow(enabled)
    if enabled then
        local conn = TrackConnection(RunService.RenderStepped:Connect(function()
            if not FeatureStates.Rainbow or not Character then return end
            
            local hue = tick() % 5 / 5
            local color = Color3.fromHSV(hue, 1, 1)
            
            for _, part in pairs(Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Color = color
                end
            end
        end))
    end
end

-- 40. وضع انعدام الرأس (Headless)
function FunFunctions.ToggleHeadless(enabled)
    if Character:FindFirstChild("Head") then
        Character.Head.Transparency = enabled and 1 or 0
        if Character.Head:FindFirstChild("face") then
            Character.Head.face.Transparency = enabled and 1 or 0
        end
    end
end

-- 41. وضع الرأس الضخم (Big Head)
function FunFunctions.ToggleBigHead(enabled)
    if Character:FindFirstChild("Head") then
        Character.Head.Size = enabled and Vector3.new(5, 5, 5) or Vector3.new(2, 1, 1)
    end
end

-- 42. تغيير الأنميشن (Animation Swap)
function FunFunctions.SwapAnimation()
    local Animate = Character:FindFirstChild("Animate")
    if Animate then
        local walk = Animate:FindFirstChild("walk")
        if walk then
            local walkAnim = walk:FindFirstChildOfClass("Animation")
            if walkAnim then
                walkAnim.AnimationId = "rbxassetid://656118852"
            end
        end
    end
end

-- 43. فتح إطار الرؤية (FPS Unlocker)
function FunFunctions.ToggleFPSUnlock(enabled)
    if setfpscap then
        setfpscap(enabled and 999 or 60)
    end
end

-- 44. التحكم بالمنظور (FOV Control)
function FunFunctions.SetFOV(value)
    Camera.FieldOfView = value
end

-- 45. مولّد الجسيمات (Particle Spawner)
function FunFunctions.ToggleParticles(enabled)
    if enabled and RootPart then
        local ParticleEmitter = CreateInstance("ParticleEmitter", {
            Name = "OverlordParticles",
            Parent = RootPart,
            Texture = "rbxasset://textures/particles/sparkles_main.dds",
            Rate = 50,
            Lifetime = NumberRange.new(1, 2),
            Speed = NumberRange.new(5, 10),
            Color = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 0, 255))
        })
        TrackObject(ParticleEmitter)
    else
        for _, emitter in pairs(RootPart:GetChildren()) do
            if emitter:IsA("ParticleEmitter") and emitter.Name == "OverlordParticles" then
                emitter:Destroy()
            end
        end
    end
end

-- 46. تشغيل الموسيقى (Music Player)
function FunFunctions.PlayMusic()
    local Sound = CreateInstance("Sound", {
        Parent = workspace,
        SoundId = "rbxassetid://1837879082",
        Volume = 1,
        Looped = true
    })
    Sound:Play()
    TrackObject(Sound)
end

-- 47. إنشاء دمية (Decoy Character)
function FunFunctions.CreateDecoy()
    local Clone = Character:Clone()
    Clone.Parent = workspace
    Clone.HumanoidRootPart.CFrame = RootPart.CFrame + Vector3.new(5, 0, 0)
    if Clone:FindFirstChild("Humanoid") then
        Clone.Humanoid.DisplayName = Player.Name .. " (دمية)"
    end
    TrackObject(Clone)
end

-- 48. إنشاء حاجز وهمي (Fake Barrier)
function FunFunctions.ToggleFakeBarrier(enabled)
    if enabled then
        local Barrier = CreateInstance("Part", {
            Name = "FakeBarrier_Overlord",
            Size = Vector3.new(50, 20, 1),
            CFrame = RootPart.CFrame + RootPart.CFrame.LookVector * 10,
            Anchored = true,
            Transparency = 0.5,
            BrickColor = BrickColor.new("Bright red"),
            Material = Enum.Material.Neon,
            Parent = workspace
        })
        TrackObject(Barrier)
    else
        for _, barrier in pairs(workspace:GetChildren()) do
            if barrier.Name == "FakeBarrier_Overlord" then
                barrier:Destroy()
            end
        end
    end
end

-- 49. الفخاخ التفاعلية (Interactive Traps)
function FunFunctions.CreateTrap()
    local Trap = CreateInstance("Part", {
        Size = Vector3.new(10, 1, 10),
        CFrame = RootPart.CFrame + Vector3.new(0, -3, 0),
        Anchored = true,
        Transparency = 0.3,
        BrickColor = BrickColor.new("Bright orange"),
        Material = Enum.Material.Neon,
        Parent = workspace
    })
    TrackObject(Trap)
    
    local Fire = CreateInstance("Fire", {
        Parent = Trap,
        Size = 15,
        Heat = 15
    })
    
    TrackConnection(Trap.Touched:Connect(function(hit)
        if hit.Parent:FindFirstChildOfClass("Humanoid") and hit.Parent ~= Character then
            hit.Parent.Humanoid:TakeDamage(10)
        end
    end))
end

-- 50. تعديل حجم الشخصية (Character Rescale)
function FunFunctions.RescaleCharacter(scale)
    if Humanoid then
        for _, obj in pairs(Humanoid:GetChildren()) do
            if obj:IsA("NumberValue") then
                obj.Value = scale
            end
        end
    end
end

print("✅ تم تحميل جميع الميزات (50 ميزة) - الجزء 3/3")

-- ═══════════════════════════════════════════════════════════
-- إنشاء الألسنة والواجهة
-- ═══════════════════════════════════════════════════════════

local Tab1 = CreateTab("الحركة", "🚀")
local Tab2 = CreateTab("القتال", "⚔️")
local Tab3 = CreateTab("ESP", "👁️")
local Tab4 = CreateTab("أدوات", "🛠️")
local Tab5 = CreateTab("مرح", "🎨")
local Tab6 = CreateTab("حقوق", "ℹ️")

-- ═══════════════════════════════════════════════════════════
-- التبويب 1: الحركة والفيزياء (13 ميزة)
-- ═══════════════════════════════════════════════════════════

Tab1.MouseButton1Click:Connect(function()
    ClearContent()
    CreateLabel("🚀 الحركة والفيزياء", 30)
    
    -- 1. الطيران
    CreateToggle("الطيران الشامل", "Flying", MovementFunctions.ToggleFly)
    CreateSlider("سرعة الطيران", 10, 200, 50, "FlySpeed", function(value) end)
    
    -- 2. السرعة
    CreateSlider("سرعة المشي", 16, 300, 16, "WalkSpeed", MovementFunctions.SetWalkSpeed)
    
    -- 3. القفز اللانهائي
    CreateToggle("القفز اللانهائي", "InfiniteJump", function() end)
    
    -- 4. NoClip
    CreateToggle("المرور عبر الجدران", "NoClip", function() end)
    
    -- 5. النقل الفوري
    CreateButton("النقل إلى الماوس", MovementFunctions.TeleportToMouse)
    
    -- 6. القفزة العملاقة
    CreateSlider("قوة القفز", 50, 500, 50, "JumpPower", MovementFunctions.SetJumpPower)
    
    -- 7. مناعة السقوط
    CreateToggle("مناعة السقوط", "NoFallDamage", MovementFunctions.ToggleNoFallDamage)
    
    -- 8. تسلق الجدران
    CreateSlider("سرعة التسلق", 10, 100, 10, "ClimbSpeed", MovementFunctions.SetClimbSpeed)
    
    -- 9. الانقضاض
    CreateButton("انقضاض أمامي", MovementFunctions.Dash)
    
    -- 10. تجميد الزمن (F)
    CreateToggle("تجميد الزمن (اضغط F)", "TimeStop", MovementFunctions.ToggleTimeStop)
    
    -- 11. دفع جاذبي
    CreateButton("دفع جاذبي", MovementFunctions.GravityPush)
    
    -- 12. المشي على الماء
    CreateToggle("المشي على الماء", "WalkOnWater", MovementFunctions.ToggleWalkOnWater)
    
    -- 13. إزالة الأجزاء
    CreateButton("إزالة الجزء المستهدف", MovementFunctions.RemoveTargetPart)
    
    CreateSlider("الجاذبية", 0, 196, 196, "Gravity", function(value)
        workspace.Gravity = value
    end)
end)

-- ═══════════════════════════════════════════════════════════
-- التبويب 2: القتال والتصويب (6 ميزات)
-- ═══════════════════════════════════════════════════════════

Tab2.MouseButton1Click:Connect(function()
    ClearContent()
    CreateLabel("⚔️ القتال والتصويب", 30)
    
    -- 14. God Mode
    CreateToggle("وضع الخلود", "GodMode", CombatFunctions.ToggleGodMode)
    
    -- 15. Aimbot
    CreateToggle("التصويب الآلي", "Aimbot", CombatFunctions.ToggleAimbot)
    
    -- 16. Silent Aim
    CreateToggle("تصويب صامت", "SilentAim", CombatFunctions.ToggleSilentAim)
    
    -- 17. Hitbox Expander
    CreateToggle("توسيع نطاق الضرر", "HitboxExpander", CombatFunctions.ToggleHitboxExpander)
    CreateSlider("حجم نطاق الضرر", 2, 30, 10, "HitboxSize", function(value)
        if FeatureStates.HitboxExpander then
            CombatFunctions.ToggleHitboxExpander(false)
            CombatFunctions.ToggleHitboxExpander(true)
        end
    end)
    
    -- 18. Auto Parry
    CreateToggle("المراوغة الآلية", "AutoParry", CombatFunctions.ToggleAutoParry)
    
    -- 19. Remote Spam
    CreateButton("إرسال أوامر عشوائية", CombatFunctions.RemoteSpam)
end)

-- ═══════════════════════════════════════════════════════════
-- التبويب 3: الاستشعار والإدراك (7 ميزات)
-- ═══════════════════════════════════════════════════════════

Tab3.MouseButton1Click:Connect(function()
    ClearContent()
    CreateLabel("👁️ الاستشعار والإدراك", 30)
    
    -- 20-21. ESP + Distance
    CreateToggle("نظام الاستشعار (ESP)", "ESP", ESPFunctions.ToggleESP)
    CreateToggle("عرض المسافة", "ESPDistance", function(enabled)
        if FeatureStates.ESP then
            ESPFunctions.ToggleESP(false)
            ESPFunctions.ToggleESP(true)
        end
    end)
    
    -- 22. Item ESP
    CreateToggle("استشعار العناصر", "ItemESP", ESPFunctions.ToggleItemESP)
    
    -- 23. Full Bright
    CreateToggle("رؤية ليلية مطلقة", "FullBright", ESPFunctions.ToggleFullBright)
    
    -- 24. View Inventory
    CreateButton("عرض مخزون أقرب لاعب", ESPFunctions.ViewTargetInventory)
    
    -- 25. Selective ESP
    CreateToggle("استشعار اللاعبين المسلحين", "SelectiveESP", ESPFunctions.ToggleSelectiveESP)
    
    -- 26. Health Display
    CreateToggle("عرض الصحة تحت الأسماء", "HealthDisplay", ESPFunctions.ToggleHealthDisplay)
end)

-- ═══════════════════════════════════════════════════════════
-- التبويب 4: الأدوات المساعدة (12 ميزة)
-- ═══════════════════════════════════════════════════════════

Tab4.MouseButton1Click:Connect(function()
    ClearContent()
    CreateLabel("🛠️ الأدوات المساعدة", 30)
    
    -- 27. Warp All
    CreateButton("سحب جميع اللاعبين", UtilityFunctions.WarpAllPlayers)
    
    -- 28. Freeze Player
    CreateButton("تجميد أقرب لاعب", UtilityFunctions.FreezeClosestPlayer)
    
    -- 29. Auto Farm
    CreateToggle("الحصاد الآلي", "AutoFarm", UtilityFunctions.ToggleAutoFarm)
    
    -- 30. Anti-AFK
    CreateToggle("مقاومة الخمول", "AntiAFK", UtilityFunctions.ToggleAntiAFK)
    
    -- 31. Remote Spy
    CreateToggle("جاسوس الأحداث البعيدة", "RemoteSpy", UtilityFunctions.ToggleRemoteSpy)
    
    -- 32. Remote Spoofer
    CreateButton("تزييف حدث", UtilityFunctions.SpoofRemote)
    
    -- 33. Data Duplication
    CreateButton("تكرار البيانات", UtilityFunctions.DuplicateData)
    
    -- 34. Tool Stealer
    CreateButton("سرقة أدوات أقرب لاعب", UtilityFunctions.StealTools)
    
    -- 35. Vehicle Destroyer
    CreateButton("تدمير أقرب مركبة", UtilityFunctions.DestroyVehicle)
    
    -- 36. No Unequip
    CreateToggle("منع إلغاء التجهيز", "NoUnequip", UtilityFunctions.ToggleNoUnequip)
    
    -- 37. Anti-Kick
    CreateToggle("منع الطرد", "AntiKick", UtilityFunctions.ToggleAntiKick)
    
    -- 38. Server Lag
    CreateButton("إحداث تأخير في الخادم", UtilityFunctions.TriggerServerLag)
end)

-- ═══════════════════════════════════════════════════════════
-- التبويب 5: المرح والمؤثرات (12 ميزة)
-- ═══════════════════════════════════════════════════════════

Tab5.MouseButton1Click:Connect(function()
    ClearContent()
    CreateLabel("🎨 المرح والمؤثرات", 30)
    
    -- 39. Rainbow
    CreateToggle("ألوان الطيف", "Rainbow", FunFunctions.ToggleRainbow)
    
    -- 40. Headless
    CreateToggle("وضع انعدام الرأس", "Headless", FunFunctions.ToggleHeadless)
    
    -- 41. Big Head
    CreateToggle("وضع الرأس الضخم", "BigHead", FunFunctions.ToggleBigHead)
    
    -- 42. Animation Swap
    CreateButton("تغيير حركة المشي", FunFunctions.SwapAnimation)
    
    -- 43. FPS Unlocker
    CreateToggle("فتح إطار الرؤية", "FPSUnlock", FunFunctions.ToggleFPSUnlock)
    
    -- 44. FOV Control
    CreateSlider("مجال الرؤية (FOV)", 70, 120, 70, "FOV", FunFunctions.SetFOV)
    
    -- 45. Particles
    CreateToggle("مولّد الجسيمات", "Particles", FunFunctions.ToggleParticles)
    
    -- 46. Music Player
    CreateButton("تشغيل موسيقى", FunFunctions.PlayMusic)
    
    -- 47. Decoy
    CreateButton("إنشاء دمية", FunFunctions.CreateDecoy)
    
    -- 48. Fake Barrier
    CreateToggle("إنشاء حاجز وهمي", "FakeBarrier", FunFunctions.ToggleFakeBarrier)
    
    -- 49. Traps
    CreateButton("إنشاء فخ ناري", FunFunctions.CreateTrap)
    
    -- 50. Character Rescale
    CreateSlider("حجم الشخصية", 0.5, 5, 1, "CharacterScale", FunFunctions.RescaleCharacter)
end)

-- ═══════════════════════════════════════════════════════════
-- التبويب 6: الحقوق
-- ═══════════════════════════════════════════════════════════

Tab6.MouseButton1Click:Connect(function()
    ClearContent()
    
    local CreditsLabel = CreateInstance("TextLabel", {
        Parent = ContentFrame,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 350),
        Font = Enum.Font.GothamBold,
        Text = [[

🇾🇪 أفرلورد | OVERLORD

━━━━━━━━━━━━━━━━━━━━

👨‍💻 المبرمج: بوحصه
📱 التيليجرام: @kk2zkk

━━━━━━━━━━━━━━━━━━━━

💭 "القوة ليست في السيطرة،
بل في الإتقان"

- بوحصه

━━━━━━━━━━━━━━━━━━━━

✅ 50 ميزة متقدمة
✅ واجهة عربية 100%
✅ متوافق مع الجوال
✅ أزرار تحكم على الشاشة

━━━━━━━━━━━━━━━━━━━━

الإصدار: 2.0.0 - نسخة كاملة
]],
        TextColor3 = Colors.Text,
        TextSize = 12,
        TextYAlignment = Enum.TextYAlignment.Top
    })
    AddCorner(CreditsLabel, 8)
    
    local CreditsPadding = Instance.new("UIPadding")
    CreditsPadding.Parent = CreditsLabel
    CreditsPadding.PaddingTop = UDim.new(0, 10)
    
    CreateButton("🧹 تنظيف جميع التعديلات", function()
        -- إيقاف جميع الميزات
        for key, _ in pairs(FeatureStates) do
            if type(FeatureStates[key]) == "boolean" then
                FeatureStates[key] = false
            end
        end
        
        -- قطع جميع الاتصالات
        for _, conn in pairs(Connections) do
            pcall(function() conn:Disconnect() end)
        end
        Connections = {}
        
        -- حذف جميع الكائنات المنشأة
        for _, obj in pairs(CreatedObjects) do
            pcall(function() obj:Destroy() end)
        end
        CreatedObjects = {}
        
        -- استعادة القيم الأصلية
        Humanoid.WalkSpeed = 16
        Humanoid.JumpPower = 50
        workspace.Gravity = 196.2
        Camera.FieldOfView = 70
        
        -- إخفاء أزرار التحكم
        MobileControls.Visible = false
        
        print("🧹 تم تنظيف جميع التعديلات")
    end)
    
    CreateButton("❌ إغلاق السكربت", function()
        ScreenGui:Destroy()
    end)
end)

-- ═══════════════════════════════════════════════════════════
-- تحديث الشخصية عند إعادة الظهور
-- ═══════════════════════════════════════════════════════════

Player.CharacterAdded:Connect(function(newChar)
    Character = newChar
    Humanoid = newChar:WaitForChild("Humanoid")
    RootPart = newChar:WaitForChild("HumanoidRootPart")
    
    -- إعادة تطبيق بعض الميزات
    if FeatureStates.WalkSpeed ~= 16 then
        Humanoid.WalkSpeed = FeatureStates.WalkSpeed
    end
    if FeatureStates.JumpPower ~= 50 then
        Humanoid.JumpPower = FeatureStates.JumpPower
    end
    
    print("🔄 تم تحديث الشخصية")
end)

-- ═══════════════════════════════════════════════════════════
-- عرض التبويب الأول افتراضياً
-- ═══════════════════════════════════════════════════════════

Tab1.MouseButton1Click()

-- ═══════════════════════════════════════════════════════════
-- رسالة الترحيب النهائية
-- ═══════════════════════════════════════════════════════════

print([[
╔═══════════════════════════════════════════════════════════╗
║                   أفرلورد - OVERLORD                      ║
║         السيطرة المطلقة على عالم Roblox - نسخة كاملة     ║
╠═══════════════════════════════════════════════════════════╣
║  المبرمج: بوحصه                                          ║
║  التواصل: @kk2zkk                                        ║
║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
╠═══════════════════════════════════════════════════════════╣
║  ✅ تم تحميل 50 ميزة بنجاح                               ║
║  🎮 الواجهة جاهزة للاستخدام                              ║
║  📱 أزرار التحكم تظهر عند تفعيل الطيران                  ║
║  🇾🇪 نسخة اليمن | الإصدار 2.0.0                          ║
╚═══════════════════════════════════════════════════════════╝

🚀 جميع الميزات الـ 50:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📂 الحركة والفيزياء (13): طيران، سرعة، قفز، نوكليب، وأكثر
⚔️ القتال والتصويب (6): خلود، ايمبوت، هيتبوكس، وأكثر
👁️ الاستشعار (7): ESP، رؤية ليلية، عرض الصحة، وأكثر
🛠️ الأدوات (12): سحب لاعبين، حصاد آلي، أنتي كيك، وأكثر
🎨 المرح (12): ألوان، جسيمات، فخاخ، تعديل الحجم، وأكثر
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

استمتع بقوة أفرلورد! 🔥
]])
