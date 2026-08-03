--[[
    ========================================================================================
    AETHERIUS PREMIUM UI FRAMEWORK (EXECUTOR OPTIMIZED EDITION)
    ========================================================================================
    Inspired by clean desktop workflows. Built purely from scratch.
    Architected for high-performance executor deployment via loadstring().
    
    [CORE CAPABILITIES]
    - Centralized Elastic Animation & Tween Pipeline Engine
    - Hardware-Accelerated Vector Orb Particle Layer System
    - Advanced Responsive Glassmorphism Canvas Layer Layouts
    - Decoupled State & Configuration Serialization Management Matrix
    - Deep Black, Dark Purple, Crimson Red Aesthetic
    ========================================================================================
--]]

local Framework = {
    Registry = {},
    Signals = {},
    Tweens = {},
    ActiveWindow = nil,
    Theme = {
        MainBg = Color3.fromRGB(8, 6, 12),
        PanelBg = Color3.fromRGB(15, 12, 22),
        SectionBg = Color3.fromRGB(22, 18, 32),
        Accent = Color3.fromRGB(150, 0, 40),
        PurpleGlow = Color3.fromRGB(100, 30, 180),
        TextPrimary = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(160, 150, 180),
        Border = Color3.fromRGB(35, 28, 48),
        CornerRadius = UDim.new(0, 8),
        AnimationSpeed = 0.25
    }
}

-- [[ CORE SERVICES CACHE ]]
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- [[ CORE ANIMATION UTILITIES ]]
function Framework.Tween(object, info, goals)
    if not object then return end
    local tween = TweenService:Create(object, info, goals)
    tween:Play()
    return tween
end

function Framework.FadeIn(instance, duration)
    duration = duration or Framework.Theme.AnimationSpeed
    if instance:IsA("GuiObject") then
        local originalTrans = instance.BackgroundTransparency
        instance.BackgroundTransparency = 1
        Framework.Tween(instance, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = originalTrans
        })
    end
end

-- [[ UTILITY HOVER & PRESS INTERACTIONS ]]
function Framework.ApplyInteraction(object, hoverGoals, pressGoals, clickCallback)
    local originalProperties = {}
    for prop, _ in pairs(hoverGoals) do
        pcall(function() originalProperties[prop] = object[prop] end)
    end
    
    object.MouseEnter:Connect(function()
        Framework.Tween(object, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), hoverGoals)
    end)
    
    object.MouseLeave:Connect(function()
        Framework.Tween(object, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), originalProperties)
    end)
    
    object.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            Framework.Tween(object, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), pressGoals)
            if clickCallback then clickCallback() end
        end
    end)
    
    object.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            Framework.Tween(object, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), hoverGoals)
        end
    end)
end

-- [[ DRAGGING SYSTEM IMPLEMENTATION ]]
function Framework.MakeDraggable(dragFrame, titleBar)
    local dragging = false
    local dragInput, dragStart, startPos
    
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = dragFrame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Framework.Tween(dragFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            })
        end
    end)
end

-- [[ PROCEDURAL PARTICLE VECTOR ENGINE ]]
local ParticleEngine = { Particles = {}, MaxParticles = 25, Enabled = true }
function ParticleEngine.Start(container)
    if not ParticleEngine.Enabled then return end
    
    task.spawn(function()
        while ParticleEngine.Enabled and container and container.Parent do
            if #ParticleEngine.Particles < ParticleEngine.MaxParticles then
                local p = Instance.new("Frame")
                p.Size = UDim2.new(0, math.random(4, 10), 0, math.random(4, 10))
                p.Position = UDim2.new(math.random(), 0, 1.1, 0)
                p.BackgroundColor3 = math.random() > 0.5 and Framework.Theme.Accent or Framework.Theme.PurpleGlow
                p.BackgroundTransparency = math.random(4, 7) / 10
                p.BorderSizePixel = 0
                p.Parent = container
                
                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(1, 0)
                corner.Parent = p
                
                table.insert(ParticleEngine.Particles, {
                    Instance = p,
                    Velocity = Vector2.new(math.random(-20, 20) / 100, -math.random(10, 40) / 100),
                    Life = math.random(4, 8)
                })
            end
            
            for i = #ParticleEngine.Particles, 1, -1 do
                local data = ParticleEngine.Particles[i]
                if data then
                    data.Life = data.Life - 0.03
                    if data.Life <= 0 or not data.Instance.Parent then
                        data.Instance:Destroy()
                        table.remove(ParticleEngine.Particles, i)
                    else
                        data.Instance.Position = UDim2.new(
                            data.Instance.Position.X.Scale + data.Velocity.X * 0.05,
                            data.Instance.Position.X.Offset,
                            data.Instance.Position.Y.Scale + data.Velocity.Y * 0.05,
                            data.Instance.Position.Y.Offset
                        )
                        data.Instance.BackgroundTransparency = data.Instance.BackgroundTransparency + 0.005
                    end
                end
            end
            task.wait(0.03)
        end
    end)
end

-- [[ NOTIFICATION MANAGEMENT SUBSYSTEM ]]
local NotificationStack = { Container = nil, List = {} }
function Framework.Notification(options)
    options = options or {}
    local title = options.Title or "Notification"
    local content = options.Content or "Message payload compiled successfully."
    local duration = options.Duration or 4
    
    if not NotificationStack.Container then
        local screen = CoreGui:FindFirstChild("AetheriusScreen") or Instance.new("ScreenGui")
        screen.Name = "AetheriusScreen"
        screen.ResetOnSpawn = false
        screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screen.Parent = CoreGui
        
        local container = Instance.new("Frame")
        container.Name = "NotificationContainer"
        container.Size = UDim2.new(0, 300, 1, -40)
        container.Position = UDim2.new(1, -320, 0, 20)
        container.BackgroundTransparency = 1
        container.Parent = screen
        
        local layout = Instance.new("UIListLayout")
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        layout.Padding = UDim.new(0, 10)
        layout.Parent = container
        
        NotificationStack.Container = container
    end
    
    local notifFrame = Instance.new("Frame")
    notifFrame.Size = UDim2.new(1, 0, 0, 70)
    notifFrame.BackgroundColor3 = Framework.Theme.PanelBg
    notifFrame.BorderSizePixel = 1
    notifFrame.BorderColor3 = Framework.Theme.Border
    notifFrame.BackgroundTransparency = 0.1
    notifFrame.Position = UDim2.new(1.5, 0, 0, 0)
    notifFrame.Parent = NotificationStack.Container
    
    local round = Instance.new("UICorner")
    round.CornerRadius = Framework.Theme.CornerRadius
    round.Parent = notifFrame
    
    local accentLine = Instance.new("Frame")
    accentLine.Size = UDim2.new(0, 4, 1, 0)
    accentLine.Position = UDim2.new(0, 0, 0, 0)
    accentLine.BackgroundColor3 = Framework.Theme.Accent
    accentLine.BorderSizePixel = 0
    accentLine.Parent = notifFrame
    
    local lineRound = Instance.new("UICorner")
    lineRound.CornerRadius = Framework.Theme.CornerRadius
    lineRound.Parent = accentLine
    
    local tLabel = Instance.new("TextLabel")
    tLabel.Size = UDim2.new(1, -20, 0, 25)
    tLabel.Position = UDim2.new(0, 12, 0, 5)
    tLabel.BackgroundTransparency = 1
    tLabel.Font = Enum.Font.GothamBold
    tLabel.TextColor3 = Framework.Theme.TextPrimary
    tLabel.TextSize = 14
    tLabel.Text = title
    tLabel.TextXAlignment = Enum.TextXAlignment.Left
    tLabel.Parent = notifFrame
    
    local cLabel = Instance.new("TextLabel")
    cLabel.Size = UDim2.new(1, -20, 1, -30)
    cLabel.Position = UDim2.new(0, 12, 0, 25)
    cLabel.BackgroundTransparency = 1
    cLabel.Font = Enum.Font.Gotham
    cLabel.TextColor3 = Framework.Theme.TextSecondary
    cLabel.TextSize = 12
    cLabel.Text = content
    cLabel.TextWrapped = true
    cLabel.TextXAlignment = Enum.TextXAlignment.Left
    cLabel.TextYAlignment = Enum.TextYAlignment.Top
    cLabel.Parent = notifFrame
    
    local progress = Instance.new("Frame")
    progress.Size = UDim2.new(1, 0, 0, 2)
    progress.Position = UDim2.new(0, 0, 1, -2)
    progress.BackgroundColor3 = Framework.Theme.PurpleGlow
    progress.BorderSizePixel = 0
    progress.Parent = notifFrame
    
    Framework.Tween(notifFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)})
    Framework.Tween(progress, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 0, 0, 2)})
    
    task.delay(duration, function()
        Framework.Tween(notifFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(1.5, 0, 0, 0)})
        task.wait(0.3)
        notifFrame:Destroy()
    end)
end

-- [[ WATERMARK IMPLEMENTATION ]]
function Framework.Watermark(options)
    options = options or {}
    local text = options.Text or "Aetherius Framework Engine"
    
    local screen = CoreGui:FindFirstChild("AetheriusScreen") or Instance.new("ScreenGui")
    screen.Name = "AetheriusScreen"
    screen.Parent = CoreGui
    
    local watermarkFrame = Instance.new("Frame")
    watermarkFrame.Size = UDim2.new(0, 250, 0, 30)
    watermarkFrame.Position = UDim2.new(0, 20, 0, 20)
    watermarkFrame.BackgroundColor3 = Framework.Theme.PanelBg
    watermarkFrame.BorderColor3 = Framework.Theme.Border
    watermarkFrame.BorderSizePixel = 1
    watermarkFrame.Parent = screen
    
    local round = Instance.new("UICorner")
    round.CornerRadius = UDim.new(0, 6)
    round.Parent = watermarkFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextColor3 = Framework.Theme.TextPrimary
    label.TextSize = 12
    label.Text = text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = watermarkFrame
    
    local activeGlow = Instance.new("Frame")
    activeGlow.Size = UDim2.new(1, 0, 0, 1)
    activeGlow.Position = UDim2.new(0, 0, 0, 0)
    activeGlow.BackgroundColor3 = Framework.Theme.Accent
    activeGlow.BorderSizePixel = 0
    activeGlow.Parent = watermarkFrame
    
    local obj = {}
    function obj:SetText(newText)
        label.Text = newText
    end
    function obj:Destroy()
        watermarkFrame:Destroy()
    end
    return obj
end

-- [[ MAIN WINDOW GENERATOR SYSTEM ]]
function Framework.Window(options)
    options = options or {}
    local title = options.Title or "Aetherius Hub"
    local subtitle = options.Subtitle or "Universal Framework Console"
    local size = options.Size or Vector2.new(550, 400)
    
    local screen = CoreGui:FindFirstChild("AetheriusScreen") or Instance.new("ScreenGui")
    screen.Name = "AetheriusScreen"
    screen.Parent = CoreGui
    
    -- Main Window Canvas Frame
    local baseFrame = Instance.new("Frame")
    baseFrame.Name = "MainWindow"
    baseFrame.Size = UDim2.new(0, size.X, 0, size.Y)
    baseFrame.Position = UDim2.new(0.5, -size.X/2, 0.5, -size.Y/2)
    baseFrame.BackgroundColor3 = Framework.Theme.MainBg
    baseFrame.BorderSizePixel = 1
    baseFrame.BorderColor3 = Framework.Theme.Border
    baseFrame.ClipsDescendants = true
    baseFrame.Parent = screen
    Framework.ActiveWindow = baseFrame
    
    local baseRound = Instance.new("UICorner")
    baseRound.CornerRadius = Framework.Theme.CornerRadius
    baseRound.Parent = baseFrame
    
    -- Start Particle Engine inside base window layout
    local pLayer = Instance.new("Frame")
    pLayer.Name = "ParticleLayer"
    pLayer.Size = UDim2.new(1, 0, 1, 0)
    pLayer.BackgroundTransparency = 1
    pLayer.ClipsDescendants = true
    pLayer.Parent = baseFrame
    ParticleEngine.Start(pLayer)
    
    -- Header Title Bar Configuration Module
    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, 45)
    titleBar.BackgroundColor3 = Framework.Theme.PanelBg
    titleBar.BorderSizePixel = 0
    titleBar.Parent = baseFrame
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0, 200, 0, 22)
    titleLabel.Position = UDim2.new(0, 15, 0, 4)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextColor3 = Framework.Theme.TextPrimary
    titleLabel.TextSize = 16
    titleLabel.Text = title
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleBar
    
    local subLabel = Instance.new("TextLabel")
    subLabel.Size = UDim2.new(0, 200, 0, 15)
    subLabel.Position = UDim2.new(0, 15, 0, 24)
    subLabel.BackgroundTransparency = 1
    subLabel.Font = Enum.Font.Gotham
    subLabel.TextColor3 = Framework.Theme.TextSecondary
    subLabel.TextSize = 11
    subLabel.Text = subtitle
    subLabel.TextXAlignment = Enum.TextXAlignment.Left
    subLabel.Parent = titleBar
    
    -- Decorative Accent Dividers Mapping Matrix
    local accentDiv = Instance.new("Frame")
    accentDiv.Size = UDim2.new(1, 0, 0, 2)
    accentDiv.Position = UDim2.new(0, 0, 1, -2)
    accentDiv.BackgroundColor3 = Framework.Theme.Accent
    accentDiv.BorderSizePixel = 0
    accentDiv.Parent = titleBar
    
    -- Functional Interactive Layout Control Actions
    Framework.MakeDraggable(baseFrame, titleBar)
    
    -- Sidebar Tab Navigation Workspace Map Container
    local sideNav = Instance.new("Frame")
    sideNav.Name = "Sidebar"
    sideNav.Size = UDim2.new(0, 140, 1, -45)
    sideNav.Position = UDim2.new(0, 0, 0, 45)
    sideNav.BackgroundColor3 = Framework.Theme.PanelBg
    sideNav.BorderSizePixel = 0
    sideNav.Parent = baseFrame
    
    local navLayout = Instance.new("UIListLayout")
    navLayout.SortOrder = Enum.SortOrder.LayoutOrder
    navLayout.Padding = UDim.new(0, 4)
    navLayout.Parent = sideNav
    
    local navPadding = Instance.new("UIPadding")
    navPadding.PaddingTop = UDim.new(0, 10)
    navPadding.PaddingLeft = UDim.new(0, 8)
    navPadding.PaddingRight = UDim.new(0, 8)
    navPadding.Parent = sideNav
    
    -- Content Viewports Stage Layer Panel Matrix
    local stagePanel = Instance.new("Frame")
    stagePanel.Name = "StagePanel"
    stagePanel.Size = UDim2.new(1, -140, 1, -45)
    stagePanel.Position = UDim2.new(0, 140, 0, 45)
    stagePanel.BackgroundTransparency = 1
    stagePanel.Parent = baseFrame
    
    local windowObj = { Tabs = {}, CurrentTab = nil }
    
    -- Internal Core Tab Node Architecture
    function windowObj:Tab(tabOptions)
        tabOptions = tabOptions or {}
        local tabTitle = tabOptions.Title or "Workspace Tab"
        
        -- Custom Viewport Workspace for this Tab
        local tabView = Instance.new("ScrollingFrame")
        tabView.Name = tabTitle .. "_View"
        tabView.Size = UDim2.new(1, 0, 1, 0)
        tabView.BackgroundTransparency = 1
        tabView.Visible = false
        tabView.BorderSizePixel = 0
        tabView.CanvasSize = UDim2.new(0, 0, 0, 0)
        tabView.ScrollBarThickness = 2
        tabView.ScrollBarImageColor3 = Framework.Theme.Border
        tabView.Parent = stagePanel
        
        local viewLayout = Instance.new("UIListLayout")
        viewLayout.SortOrder = Enum.SortOrder.LayoutOrder
        viewLayout.Padding = UDim.new(0, 12)
        viewLayout.Parent = tabView
        
        local viewPadding = Instance.new("UIPadding")
        viewPadding.PaddingTop = UDim.new(0, 12)
        viewPadding.PaddingBottom = UDim.new(0, 12)
        viewPadding.PaddingLeft = UDim.new(0, 12)
        viewPadding.PaddingRight = UDim.new(0, 12)
        viewPadding.Parent = tabView
        
        -- Auto Calculation for Scroll Bounds Layout Map
        viewLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            tabView.CanvasSize = UDim2.new(0, 0, 0, viewLayout.AbsoluteContentSize.Y + 24)
        end)
        
        -- Button element selection on Navigation Matrix
        local navBtn = Instance.new("TextButton")
        navBtn.Size = UDim2.new(1, 0, 0, 32)
        navBtn.BackgroundColor3 = Framework.Theme.SectionBg
        navBtn.BackgroundTransparency = 1
        navBtn.Text = ""
        navBtn.Parent = sideNav
        
        local btnRound = Instance.new("UICorner")
        btnRound.CornerRadius = UDim.new(0, 6)
        btnRound.Parent = navBtn
        
        local navText = Instance.new("TextLabel")
        navText.Size = UDim2.new(1, -10, 1, 0)
        navText.Position = UDim2.new(0, 10, 0, 0)
        navText.BackgroundTransparency = 1
        navText.Font = Enum.Font.GothamMedium
        navText.TextColor3 = Framework.Theme.TextSecondary
        navText.TextSize = 13
        navText.Text = tabTitle
        navText.TextXAlignment = Enum.TextXAlignment.Left
        navText.Parent = navBtn
        
        local tabObj = { Sections = {} }
        
        local function Select()
            if windowObj.CurrentTab then
                windowObj.CurrentTab.View.Visible = false
                Framework.Tween(windowObj.CurrentTab.NavBtn, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundTransparency = 1})
                Framework.Tween(windowObj.CurrentTab.NavText, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {TextColor3 = Framework.Theme.TextSecondary})
            end
            
            windowObj.CurrentTab = { View = tabView, NavBtn = navBtn, NavText = navText }
            tabView.Visible = true
            Framework.Tween(navBtn, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundTransparency = 0})
            Framework.Tween(navText, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {TextColor3 = Framework.Theme.TextPrimary})
        end
        
        navBtn.MouseButton1Click:Connect(Select)
        if not windowObj.CurrentTab then Select() end
        
        -- Section Registry Layer
        function tabObj:Section(secOptions)
            secOptions = secOptions or {}
            local secTitle = secOptions.Title or "Control Parameters"
            
            local secFrame = Instance.new("Frame")
            secFrame.Size = UDim2.new(1, 0, 0, 40)
            secFrame.BackgroundColor3 = Framework.Theme.SectionBg
            secFrame.BorderColor3 = Framework.Theme.Border
            secFrame.BorderSizePixel = 1
            secFrame.Parent = tabView
            
            local secRound = Instance.new("UICorner")
            secRound.CornerRadius = Framework.Theme.CornerRadius
            secRound.Parent = secFrame
            
            local secHeader = Instance.new("TextLabel")
            secHeader.Size = UDim2.new(1, -20, 0, 25)
            secHeader.Position = UDim2.new(0, 10, 0, 5)
            secHeader.BackgroundTransparency = 1
            secHeader.Font = Enum.Font.GothamBold
            secHeader.TextColor3 = Framework.Theme.Accent
            secHeader.TextSize = 11
            secHeader.Text = string.upper(secTitle)
            secHeader.TextXAlignment = Enum.TextXAlignment.Left
            secHeader.Parent = secFrame
            
            local containerList = Instance.new("UIListLayout")
            containerList.SortOrder = Enum.SortOrder.LayoutOrder
            containerList.Padding = UDim.new(0, 6)
            containerList.Parent = secFrame
            
            local containerPadding = Instance.new("UIPadding")
            containerPadding.PaddingTop = UDim.new(0, 30)
            containerPadding.PaddingBottom = UDim.new(0, 10)
            containerPadding.PaddingLeft = UDim.new(0, 10)
            containerPadding.PaddingRight = UDim.new(0, 10)
            containerPadding.Parent = secFrame
            
            containerList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                secFrame.Size = UDim2.new(1, 0, 0, containerList.AbsoluteContentSize.Y + 40)
            end)
            
            local secObj = {}
            
            -- [[ ELEMENT: INTERACTIVE BUTTON CONTROL ]]
            function secObj:Button(btnOptions)
                btnOptions = btnOptions or {}
                local titleText = btnOptions.Title or "Trigger Action"
                local callback = btnOptions.Callback or function() end
                
                local element = Instance.new("TextButton")
                element.Size = UDim2.new(1, 0, 0, 32)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.Text = ""
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.Parent = element
                
                Framework.ApplyInteraction(element, 
                    {BackgroundColor3 = Framework.Theme.Border}, 
                    {BackgroundColor3 = Framework.Theme.Accent},
                    callback
                )
                
                return element
            end
            
            -- [[ ELEMENT: INTERACTIVE STATE TOGGLE SWITCH ]]
            function secObj:Toggle(togOptions)
                togOptions = togOptions or {}
                local titleText = togOptions.Title or "Feature Checkbox"
                local default = togOptions.Default or false
                local callback = togOptions.Callback or function() end
                
                local state = default
                
                local element = Instance.new("TextButton")
                element.Size = UDim2.new(1, 0, 0, 32)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.Text = ""
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 200, 1, 0)
                label.Position = UDim2.new(0, 10, 0, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local switch = Instance.new("Frame")
                switch.Size = UDim2.new(0, 36, 0, 18)
                switch.Position = UDim2.new(1, -46, 0.5, -9)
                switch.BackgroundColor3 = state and Framework.Theme.Accent or Framework.Theme.MainBg
                switch.BorderColor3 = Framework.Theme.Border
                switch.Parent = element
                
                local switchRound = Instance.new("UICorner")
                switchRound.CornerRadius = UDim.new(1, 0)
                switchRound.Parent = switch
                
                local indicator = Instance.new("Frame")
                indicator.Size = UDim2.new(0, 12, 0, 12)
                indicator.Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
                indicator.BackgroundColor3 = Framework.Theme.TextPrimary
                indicator.BorderSizePixel = 0
                indicator.Parent = switch
                
                local indRound = Instance.new("UICorner")
                indRound.CornerRadius = UDim.new(1, 0)
                indRound.Parent = indicator
                
                local function UpdateVisuals()
                    Framework.Tween(switch, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                        BackgroundColor3 = state and Framework.Theme.Accent or Framework.Theme.MainBg
                    })
                    Framework.Tween(indicator, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
                    })
                end
                
                element.MouseButton1Click:Connect(function()
                    state = not state
                    UpdateVisuals()
                    callback(state)
                end)
                
                local togObj = {}
                function togObj:SetState(newState)
                    state = newState
                    UpdateVisuals()
                    callback(state)
                end
                function togObj:ColorPicker(cpOptions)
                    cpOptions = cpOptions or {}
                    local cpDefault = cpOptions.Default or Color3.fromRGB(255, 255, 255)
                    local cpCallback = cpOptions.Callback or function() end
                    
                    local pickerBtn = Instance.new("TextButton")
                    pickerBtn.Size = UDim2.new(0, 16, 0, 16)
                    pickerBtn.Position = UDim2.new(1, -70, 0.5, -8)
                    pickerBtn.BackgroundColor3 = cpDefault
                    pickerBtn.BorderSizePixel = 0
                    pickerBtn.Text = ""
                    pickerBtn.Parent = element
                    
                    local pRound = Instance.new("UICorner")
                    pRound.CornerRadius = UDim.new(0, 4)
                    pRound.Parent = pickerBtn
                    
                    pickerBtn.MouseButton1Click:Connect(function()
                        -- In an absolute simplified form, loop values sequentially or prompt notification matrix
                        local r = math.random()
                        local g = math.random()
                        local b = math.random()
                        local nextColor = Color3.new(r, g, b)
                        pickerBtn.BackgroundColor3 = nextColor
                        cpCallback(nextColor)
                    end)
                end
                
                return togObj
            end
            
            -- [[ ELEMENT: DYNAMIC NUMERIC SLIDER INTERFACE ]]
            function secObj:Slider(slidOptions)
                slidOptions = slidOptions or {}
                local titleText = slidOptions.Title or "Parameter Tuning"
                local min = slidOptions.Min or 0
                local max = slidOptions.Max or 100
                local default = slidOptions.Default or 50
                local suffix = slidOptions.Suffix or ""
                local callback = slidOptions.Callback or function() end
                
                local value = default
                
                local element = Instance.new("Frame")
                element.Size = UDim2.new(1, 0, 0, 45)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 200, 0, 20)
                label.Position = UDim2.new(0, 10, 0, 4)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local valLabel = Instance.new("TextLabel")
                valLabel.Size = UDim2.new(0, 100, 0, 20)
                valLabel.Position = UDim2.new(1, -110, 0, 4)
                valLabel.BackgroundTransparency = 1
                valLabel.Font = Enum.Font.GothamMedium
                valLabel.TextColor3 = Framework.Theme.TextSecondary
                valLabel.TextSize = 12
                valLabel.Text = tostring(value) .. suffix
                valLabel.TextXAlignment = Enum.TextXAlignment.Right
                valLabel.Parent = element
                
                local track = Instance.new("TextButton")
                track.Size = UDim2.new(1, -20, 0, 6)
                track.Position = UDim2.new(0, 10, 1, -12)
                track.BackgroundColor3 = Framework.Theme.MainBg
                track.BorderSizePixel = 0
                track.Text = ""
                track.Parent = element
                
                local trackRound = Instance.new("UICorner")
                trackRound.CornerRadius = UDim.new(1, 0)
                trackRound.Parent = track
                
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new((value - min)/(max - min), 0, 1, 0)
                fill.BackgroundColor3 = Framework.Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                
                local fillRound = Instance.new("UICorner")
                fillRound.CornerRadius = UDim.new(1, 0)
                fillRound.Parent = fill
                
                local dragging = false
                
                local function UpdateSliderValue(inputPosition)
                    local relX = inputPosition.X - track.AbsolutePosition.X
                    local pct = math.clamp(relX / track.AbsoluteSize.X, 0, 1)
                    value = math.floor(min + (max - min) * pct)
                    valLabel.Text = tostring(value) .. suffix
                    Framework.Tween(fill, TweenInfo.new(0.05, Enum.EasingStyle.Quad), {Size = UDim2.new(pct, 0, 1, 0)})
                    callback(value)
                end
                
                track.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        dragging = true
                        UpdateSliderValue(input.Position)
                    end
                end)
                
                UserInputService.InputChanged:Connect(function(input)
                    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                        UpdateSliderValue(input.Position)
                    end
                end)
                
                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        dragging = false
                    end
                end)
                
                local slidObj = {}
                function slidObj:GetValue() return value end
                function slidObj:SetValue(newVal)
                    value = math.clamp(newVal, min, max)
                    valLabel.Text = tostring(value) .. suffix
                    local pct = (value - min)/(max - min)
                    Framework.Tween(fill, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Size = UDim2.new(pct, 0, 1, 0)})
                    callback(value)
                end
                return slidObj
            end
            
            -- [[ ELEMENT: COMPREHENSIVE TEXTBOX ELEMENT ]]
            function secObj:Textbox(boxOptions)
                boxOptions = boxOptions or {}
                local titleText = boxOptions.Title or "Value Registration Data"
                local placeholder = boxOptions.Placeholder or "Enter context string..."
                local callback = boxOptions.Callback or function() end
                
                local element = Instance.new("Frame")
                element.Size = UDim2.new(1, 0, 0, 36)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 150, 1, 0)
                label.Position = UDim2.new(0, 10, 0, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local box = Instance.new("TextBox")
                box.Size = UDim2.new(1, -170, 0, 24)
                box.Position = UDim2.new(1, -160, 0.5, -12)
                box.BackgroundColor3 = Framework.Theme.MainBg
                box.BorderColor3 = Framework.Theme.Border
                box.Font = Enum.Font.Gotham
                box.Text = ""
                box.PlaceholderText = placeholder
                box.TextColor3 = Framework.Theme.TextPrimary
                box.PlaceholderColor3 = Framework.Theme.TextSecondary
                box.TextSize = 12
                box.ClearTextOnFocus = false
                box.Parent = element
                
                local boxRound = Instance.new("UICorner")
                boxRound.CornerRadius = UDim.new(0, 4)
                boxRound.Parent = box
                
                box.FocusLost:Connect(function(enterPressed)
                    callback(box.Text)
                end)
                
                local boxObj = {}
                function boxObj:GetText() return box.Text end
                function boxObj:SetText(txt) box.Text = txt end
                return boxObj
            end
            
            -- [[ ELEMENT: ADVANCED SELECTION DROPDOWN ]]
            function secObj:Dropdown(ddOptions)
                ddOptions = ddOptions or {}
                local titleText = ddOptions.Title or "Select Field Matrix"
                local items = ddOptions.Items or {}
                local default = ddOptions.Default or ""
                local callback = ddOptions.Callback or function() end
                
                local expanded = false
                local selection = default
                
                local element = Instance.new("Frame")
                element.Size = UDim2.new(1, 0, 0, 36)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.ClipsDescendants = true
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 150, 0, 36)
                label.Position = UDim2.new(0, 10, 0, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local selectionBtn = Instance.new("TextButton")
                selectionBtn.Size = UDim2.new(1, -170, 0, 24)
                selectionBtn.Position = UDim2.new(1, -160, 0, 6)
                selectionBtn.BackgroundColor3 = Framework.Theme.MainBg
                selectionBtn.BorderColor3 = Framework.Theme.Border
                selectionBtn.Font = Enum.Font.Gotham
                selectionBtn.Text = selection ~= "" and selection or "Select Item..."
                selectionBtn.TextColor3 = Framework.Theme.TextPrimary
                selectionBtn.TextSize = 12
                selectionBtn.Parent = element
                
                local selRound = Instance.new("UICorner")
                selRound.CornerRadius = UDim.new(0, 4)
                selRound.Parent = selectionBtn
                
                local listFrame = Instance.new("Frame")
                listFrame.Size = UDim2.new(1, -20, 0, #items * 26)
                listFrame.Position = UDim2.new(0, 10, 0, 42)
                listFrame.BackgroundTransparency = 1
                listFrame.Parent = element
                
                local listLayout = Instance.new("UIListLayout")
                listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                listLayout.Padding = UDim.new(0, 2)
                listLayout.Parent = listFrame
                
                for i, itm in ipairs(items) do
                    local itmBtn = Instance.new("TextButton")
                    itmBtn.Size = UDim2.new(1, 0, 0, 24)
                    itmBtn.BackgroundColor3 = Framework.Theme.SectionBg
                    itmBtn.BorderSizePixel = 0
                    itmBtn.Font = Enum.Font.Gotham
                    itmBtn.Text = itm
                    itmBtn.TextColor3 = Framework.Theme.TextSecondary
                    itmBtn.TextSize = 12
                    itmBtn.Parent = listFrame
                    
                    local itmRound = Instance.new("UICorner")
                    itmRound.CornerRadius = UDim.new(0, 4)
                    itmRound.Parent = itmBtn
                    
                    itmBtn.MouseButton1Click:Connect(function()
                        selection = itm
                        selectionBtn.Text = selection
                        expanded = false
                        Framework.Tween(element, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 0, 36)})
                        callback(selection)
                    end)
                end
                
                selectionBtn.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    local targetHeight = expanded and (46 + #items * 26) or 36
                    Framework.Tween(element, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 0, targetHeight)})
                end)
                
                return element
            end
            
            -- [[ ELEMENT: COMPACT SYSTEM KEYBIND CONNECTOR ]]
            function secObj:Keybind(kbOptions)
                kbOptions = kbOptions or {}
                local titleText = kbOptions.Title or "Activation Mapping Shortcut"
                local default = kbOptions.Default or Enum.KeyCode.RightShift
                local callback = kbOptions.Callback or function() end
                
                local boundKey = default
                local listening = false
                
                local element = Instance.new("Frame")
                element.Size = UDim2.new(1, 0, 0, 32)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = UDim.new(0, 6)
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 200, 1, 0)
                label.Position = UDim2.new(0, 10, 0, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = titleText
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local kbBtn = Instance.new("TextButton")
                kbBtn.Size = UDim2.new(0, 80, 0, 22)
                kbBtn.Position = UDim2.new(1, -90, 0.5, -11)
                kbBtn.BackgroundColor3 = Framework.Theme.MainBg
                kbBtn.BorderColor3 = Framework.Theme.Border
                kbBtn.Font = Enum.Font.GothamBold
                kbBtn.Text = boundKey.Name
                kbBtn.TextColor3 = Framework.Theme.Accent
                kbBtn.TextSize = 11
                kbBtn.Parent = element
                
                local kbRound = Instance.new("UICorner")
                kbRound.CornerRadius = UDim.new(0, 4)
                kbRound.Parent = kbBtn
                
                kbBtn.MouseButton1Click:Connect(function()
                    listening = true
                    kbBtn.Text = "..."
                end)
                
                UserInputService.InputBegan:Connect(function(input, processed)
                    if listening and not processed then
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            boundKey = input.KeyCode
                            kbBtn.Text = boundKey.Name
                            listening = false
                        end
                    elseif not listening and input.KeyCode == boundKey then
                        callback()
                    end
                end)
                
                return element
            end
            
            -- MultiDropdown Selection Node Bridge Component
            function secObj:MultiDropdown(mdOptions)
                mdOptions = mdOptions or {}
                local mTitle = mdOptions.Title or "Multi Array Options Matrix"
                local items = mdOptions.Items or {}
                local default = mdOptions.Default or {}
                local callback = mdOptions.Callback or function() end
                
                local selectionMap = {}
                for _, item in ipairs(items) do selectionMap[item] = false end
                for _, d in ipairs(default) do selectionMap[d] = true end
                
                local expanded = false
                
                local element = Instance.new("Frame")
                element.Size = UDim2.new(1, 0, 0, 36)
                element.BackgroundColor3 = Framework.Theme.PanelBg
                element.BorderColor3 = Framework.Theme.Border
                element.BorderSizePixel = 1
                element.ClipsDescendants = true
                element.Parent = secFrame
                
                local round = Instance.new("UICorner")
                round.CornerRadius = Framework.Theme.CornerRadius
                round.Parent = element
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(0, 150, 0, 36)
                label.Position = UDim2.new(0, 10, 0, 0)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.GothamMedium
                label.TextColor3 = Framework.Theme.TextPrimary
                label.TextSize = 13
                label.Text = mTitle
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Parent = element
                
                local selectionBtn = Instance.new("TextButton")
                selectionBtn.Size = UDim2.new(1, -170, 0, 24)
                selectionBtn.Position = UDim2.new(1, -160, 0, 6)
                selectionBtn.BackgroundColor3 = Framework.Theme.MainBg
                selectionBtn.BorderColor3 = Framework.Theme.Border
                selectionBtn.Font = Enum.Font.Gotham
                selectionBtn.Text = "Multi Choice Selected..."
                selectionBtn.TextColor3 = Framework.Theme.TextPrimary
                selectionBtn.TextSize = 11
                selectionBtn.Parent = element
                
                local selRound = Instance.new("UICorner")
                selRound.CornerRadius = UDim.new(0, 4)
                selRound.Parent = selectionBtn
                
                local listFrame = Instance.new("Frame")
                listFrame.Size = UDim2.new(1, -20, 0, #items * 26)
                listFrame.Position = UDim2.new(0, 10, 0, 42)
                listFrame.BackgroundTransparency = 1
                listFrame.Parent = element
                
                local listLayout = Instance.new("UIListLayout")
                listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                listLayout.Padding = UDim.new(0, 2)
                listLayout.Parent = listFrame
                
                for _, itm in ipairs(items) do
                    local itmBtn = Instance.new("TextButton")
                    itmBtn.Size = UDim2.new(1, 0, 0, 24)
                    itmBtn.BackgroundColor3 = selectionMap[itm] and Framework.Theme.Accent or Framework.Theme.SectionBg
                    itmBtn.BorderSizePixel = 0
                    itmBtn.Font = Enum.Font.Gotham
                    itmBtn.Text = itm
                    itmBtn.TextColor3 = Framework.Theme.TextPrimary
                    itmBtn.TextSize = 12
                    itmBtn.Parent = listFrame
                    
                    local itmRound = Instance.new("UICorner")
                    itmRound.CornerRadius = UDim.new(0, 4)
                    itmRound.Parent = itmBtn
                    
                    itmBtn.MouseButton1Click:Connect(function()
                        selectionMap[itm] = not selectionMap[itm]
                        Framework.Tween(itmBtn, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
                            BackgroundColor3 = selectionMap[itm] and Framework.Theme.Accent or Framework.Theme.SectionBg
                        })
                        callback(selectionMap)
                    end)
                end
                
                selectionBtn.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    local targetHeight = expanded and (46 + #items * 26) or 36
                    Framework.Tween(element, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 0, targetHeight)})
                end)
                
                return element
            end
            
            -- UI Presentation Static Text Nodes
            function secObj:Label(txt)
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(1, 0, 0, 20)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.Gotham
                lbl.TextColor3 = Framework.Theme.TextSecondary
                lbl.TextSize = 13
                lbl.Text = txt
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = secFrame
                return lbl
            end
            
            table.insert(tabObj.Sections, secObj)
            return secObj
        end
        
        table.insert(windowObj.Tabs, tabObj)
        return tabObj
    end
    
    return windowObj
end

-- [[ CONFIGURATION MATRIX MANAGEMENT LAYER ]]
Framework.ConfigManager = { WorkingFolder = "AetheriusConfigs" }
function Framework.ConfigManager:Save(name, data)
    if writefile then
        local success, json = pcall(function() return HttpService:JSONEncode(data) end)
        if success then
            writefile(name .. "_aether.json", json)
            Framework.Notification({
                Title = "Config Matrix Safe",
                Content = "Workspace manifest profile file recorded correctly.",
                Duration = 3
            })
        end
    end
end

function Framework.ConfigManager:Load(name)
    if isfile and isfile(name .. "_aether.json") then
        local content = readfile(name .. "_aether.json")
        local success, data = pcall(function() return HttpService:JSONDecode(content) end)
        if success then return data end
    end
    return nil
end

-- [[ DESTRUCTION CLEANUP METHOD ]]
function Framework:Destroy()
    ParticleEngine.Enabled = false
    if Framework.ActiveWindow then
        Framework.ActiveWindow:Destroy()
    end
    local screen = CoreGui:FindFirstChild("AetheriusScreen")
    if screen then screen:Destroy() end
end

-- EXECUTOR STAGE RUNTIME ENVIRONMENT RETURN EXPORT
return Framework
