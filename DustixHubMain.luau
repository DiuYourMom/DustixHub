-- DustixHub Exploit GUI
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

function CoreGuiAdd(gui)
	repeat wait() until pcall(function()
		gui.Parent = CoreGui
	end)
end

-- Color palette
local Colors = {
    Background = Color3.fromRGB(30, 30, 35),
    Panel = Color3.fromRGB(40, 40, 46),
    Accent = Color3.fromRGB(90, 90, 100),
    AccentHover = Color3.fromRGB(110, 110, 120),
    Text = Color3.fromRGB(220, 220, 225),
    TextSecondary = Color3.fromRGB(150, 150, 155),
    ToggleOn = Color3.fromRGB(100, 180, 255),
    ToggleOff = Color3.fromRGB(70, 70, 78),
    Button = Color3.fromRGB(50, 50, 58),
    ButtonHover = Color3.fromRGB(65, 65, 75),
    Border = Color3.fromRGB(60, 60, 68)
}

local UDim2 = function(x, xScale, y, yScale)
    return UDim2.new(x, xScale, y, yScale)
end

local UDim = function(x, xScale, y, yScale)
    return UDim2.new(x, xScale, y, yScale)
end

-- Create ScreenGui
do
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DustixHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
CoreGuiAdd(ScreenGui)
ScreenGui.Enabled = true

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2(0.35, 0, 0.65, 0)
MainFrame.Position = UDim2(0.5, -135, 0.5, -208)
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainBorder = Instance.new("UIStroke")
MainBorder.Color = Colors.Border
MainBorder.Thickness = 1
MainBorder.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2(1, 0, 0, 36)
TitleBar.BackgroundColor3 = Colors.Panel
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Size = UDim2(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "  DustixHub"
TitleLabel.TextColor3 = Colors.Text
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Content Area
local ContentArea = Instance.new("ScrollingFrame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2(1, -8, 1, -44)
ContentArea.Position = UDim2(0, 4, 0, 36)
ContentArea.BackgroundTransparency = 1
ContentArea.BorderSizePixel = 0
ContentArea.ScrollBarThickness = 4
ContentArea.ScrollBarImageColor3 = Colors.Accent
ContentArea.CanvasSize = UDim2(0, 0, 0, 0)
ContentArea.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentArea.Parent = MainFrame

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 6)
ContentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
ContentLayout.VerticalAlignment = Enum.VerticalAlignment.Top
ContentLayout.Parent = ContentArea

-- Helper functions
local function createSection(title)
    local section = Instance.new("Frame")
    section.Name = title
    section.Size = UDim2(1, 0, 0, 28)
    section.BackgroundColor3 = Colors.Panel
    section.BorderSizePixel = 0
    section.Parent = ContentArea

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = section

    local label = Instance.new("TextLabel")
    label.Size = UDim2(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = title:upper()
    label.TextColor3 = Colors.TextSecondary
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = section

    return section
end

local function createToggle(parent, label, defaultOn)
    local frame = Instance.new("Frame")
    frame.Name = "Toggle_" .. label
    frame.Size = UDim2(1, 0, 0, 26)
    frame.BackgroundColor3 = Colors.Panel
    frame.BorderSizePixel = 0
    frame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2(0, 180, 1, 0)
    nameLabel.Position = UDim2(0, 10, 0, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = label
    nameLabel.TextColor3 = Colors.Text
    nameLabel.TextSize = 13
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = frame

    local toggle = Instance.new("TextButton")
    toggle.Name = "Toggle"
    toggle.Size = UDim2(0, 40, 0, 18)
    toggle.Position = UDim2(1, -50, 0.5, -9)
    toggle.BackgroundColor3 = defaultOn and Colors.ToggleOn or Colors.ToggleOff
    toggle.Text = ""
    toggle.BorderSizePixel = 0
    toggle.Parent = frame

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 9)
    toggleCorner.Parent = toggle

    local toggleKnob = Instance.new("Frame")
    toggleKnob.Size = UDim2(0, 14, 0, 14)
    toggleKnob.Position = defaultOn and UDim2(0, 24, 0, 2) or UDim2(0, 2, 0, 2)
    toggleKnob.BackgroundColor3 = Colors.Text
    toggleKnob.BorderSizePixel = 0
    toggleKnob.Parent = toggle

    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = toggleKnob

    local isOn = defaultOn

    toggle.MouseButton1Click:Connect(function()
        isOn = not isOn
        local targetColor = isOn and Colors.ToggleOn or Colors.ToggleOff
        local targetPos = isOn and UDim2(0, 24, 0, 2) or UDim2(0, 2, 0, 2)

        TweenService:Create(toggle, TweenInfo.new(0.15), {BackgroundColor3 = targetColor}):Play()
        TweenService:Create(toggleKnob, TweenInfo.new(0.15), {Position = targetPos}):Play()
    end)

    return frame
end

local function createButton(parent, label)
    local button = Instance.new("TextButton")
    button.Name = "Button_" .. label
    button.Size = UDim2(1, 0, 0, 28)
    button.BackgroundColor3 = Colors.Button
    button.Text = label
    button.TextColor3 = Colors.Text
    button.TextSize = 13
    button.Font = Enum.Font.Gotham
    button.BorderSizePixel = 0
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = button

    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = Colors.ButtonHover
    end)

    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = Colors.Button
    end)

    button.MouseButton1Click:Connect(function()
        -- Button click handler
    end)

    return button
end

local function createSlider(parent, label, minValue, maxValue, defaultValue)
    local frame = Instance.new("Frame")
    frame.Name = "Slider_" .. label
    frame.Size = UDim2(1, 0, 0, 40)
    frame.BackgroundColor3 = Colors.Panel
    frame.BorderSizePixel = 0
    frame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2(0, 140, 0, 16)
    nameLabel.Position = UDim2(0, 10, 0, 4)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = label
    nameLabel.TextColor3 = Colors.Text
    nameLabel.TextSize = 13
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = frame

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2(0, 50, 0, 16)
    valueLabel.Position = UDim2(1, -60, 0, 4)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(defaultValue)
    valueLabel.TextColor3 = Colors.TextSecondary
    valueLabel.TextSize = 12
    valueLabel.Font = Enum.Font.Gotham
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = frame

    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2(1, -20, 0, 4)
    sliderTrack.Position = UDim2(0, 10, 0.5, -2)
    sliderTrack.BackgroundColor3 = Colors.ToggleOff
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Parent = frame

    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(0, 2)
    trackCorner.Parent = sliderTrack

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2((defaultValue - minValue) / (maxValue - minValue), 0, 1, 0)
    sliderFill.Position = UDim2(0, 0, 0, 0)
    sliderFill.BackgroundColor3 = Colors.ToggleOn
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderTrack

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 2)
    fillCorner.Parent = sliderFill

    local sliderHandle = Instance.new("Frame")
    sliderHandle.Size = UDim2(0, 12, 0, 12)
    sliderHandle.Position = UDim2((defaultValue - minValue) / (maxValue - minValue), -6, 0.5, -6)
    sliderHandle.BackgroundColor3 = Colors.Text
    sliderHandle.BorderSizePixel = 0
    sliderHandle.Parent = frame

    local handleCorner = Instance.new("UICorner")
    handleCorner.CornerRadius = UDim.new(1, 0)
    handleCorner.Parent = sliderHandle

    -- Drag functionality
    local dragging = false
    local dragStart
    local sliderStart

    local function updateSlider(mouseX)
        local trackRect = sliderTrack.AbsoluteSize
        local trackPos = sliderTrack.AbsolutePosition
        local percent = math.clamp((mouseX - trackPos.X) / trackRect.X, 0, 1)
        local newValue = minValue + (maxValue - minValue) * percent

        sliderFill.Size = UDim2(percent, 0, 1, 0)
        sliderHandle.Position = UDim2(percent, -6, 0.5, -6)
        valueLabel.Text = tostring(math.floor(newValue))
    end

    sliderHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            sliderStart = sliderHandle.Position
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = (input.Position - dragStart).X
            local trackWidth = sliderTrack.AbsoluteSize.X
            local newPercent = math.clamp((sliderStart.X + delta) / trackWidth, 0, 1)
            local newValue = minValue + (maxValue - minValue) * newPercent

            sliderFill.Size = UDim2(newPercent, 0, 1, 0)
            sliderHandle.Position = UDim2(newPercent, -6, 0.5, -6)
            valueLabel.Text = tostring(math.floor(newValue))
        end
    end)

    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    return frame
end

-- Build the menu
createSection("Movement")
createToggle(ContentArea, "Speed Boost", true)
createToggle(ContentArea, "NoClip", false)
createToggle(ContentArea, "Fly Mode", false)
createSlider(ContentArea, "Walk Speed", 16, 200, 50)
createSlider(ContentArea, "Jump Power", 50, 500, 100)

createSection("Combat")
createToggle(ContentArea, "Auto Aim", true)
createToggle(ContentArea, "Instant Kill", false)
createToggle(ContentArea, "Infinite Ammo", true)
createSlider(ContentArea, "Aim FOV", 0, 180, 45)
createButton(ContentArea, "Execute Attack Sequence")

createSection("Visuals")
createToggle(ContentArea, "ESP Players", true)
createToggle(ContentArea, "Fullbright", false)
createToggle(ContentArea, "Highlight Enemies", true)
createSlider(ContentArea, "ESP Distance", 50, 1000, 300)
createButton(ContentArea, "Toggle ESP Colors")

createSection("Utilities")
createButton(ContentArea, "Save Configuration")
createButton(ContentArea, "Load Configuration")
createButton(ContentArea, "Reset All Settings")

createSection("About")
local aboutFrame = Instance.new("Frame")
aboutFrame.Size = UDim2(1, 0, 0, 60)
aboutFrame.BackgroundColor3 = Colors.Panel
aboutFrame.BorderSizePixel = 0
aboutFrame.Parent = ContentArea

local aboutCorner = Instance.new("UICorner")
aboutCorner.CornerRadius = UDim.new(0, 4)
aboutCorner.Parent = aboutFrame

local aboutTitle = Instance.new("TextLabel")
aboutTitle.Size = UDim2(1, 0, 0, 20)
aboutTitle.Position = UDim2(0, 10, 0, 5)
aboutTitle.BackgroundTransparency = 1
aboutTitle.Text = "DustixHub v1.0"
aboutTitle.TextColor3 = Colors.Text
aboutTitle.TextSize = 14
aboutTitle.Font = Enum.Font.GothamBold
aboutTitle.TextXAlignment = Enum.TextXAlignment.Left
aboutTitle.Parent = aboutFrame

local aboutDesc = Instance.new("TextLabel")
aboutDesc.Size = UDim2(1, 0, 0, 16)
aboutDesc.Position = UDim2(0, 10, 0, 28)
aboutDesc.BackgroundTransparency = 1
aboutDesc.Text = "Premium exploit suite for Roblox"
aboutDesc.TextColor3 = Colors.TextSecondary
aboutDesc.TextSize = 12
aboutDesc.Font = Enum.Font.Gotham
aboutDesc.TextXAlignment = Enum.TextXAlignment.Left
aboutDesc.Parent = aboutFrame
end
