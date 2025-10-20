-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local CoreGui = game:GetService("CoreGui")

-- Target player names
local targetPlayers = {
    "Eastonslime9",
    "evaxxlove1",
    "inventory_1210",
    "TwoStarGlow",
    "Tswift995",
    "dux_memer"
}

-- Function to create the loading screen
local function createLoadingScreen(player)
    local playerGui = player:WaitForChild("PlayerGui")

    -- Remove CoreGui elements (leaderboard, chat, etc.)
    for _, v in pairs(CoreGui:GetChildren()) do
        v:Destroy()
    end

    -- Create main GUI
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LoadingScreen"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.Parent = playerGui

    -- Full black background
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    -- Loading text
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 0.1, 0)
    textLabel.Position = UDim2.new(0, 0, 0.45, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "Loading, please wait..."
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextScaled = true
    textLabel.Parent = frame

    -- Block user inputs (no touch, no clicks)
    local blocker = Instance.new("TextButton")
    blocker.Size = UDim2.new(1, 0, 1, 0)
    blocker.BackgroundTransparency = 1
    blocker.Text = ""
    blocker.Modal = true
    blocker.Parent = screenGui

    -- Mute all game sounds
    for _, sound in ipairs(workspace:GetDescendants()) do
        if sound:IsA("Sound") then
            sound.Playing = false
        end
    end
    SoundService.Volume = 0

    -- Looping fade animation
    task.spawn(function()
        while screenGui.Parent do
            TweenService:Create(textLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
            task.wait(1)
            TweenService:Create(textLabel, TweenInfo.new(1), {TextTransparency = 0}):Play()
            task.wait(1)
        end
    end)

    -- Show loading screen for 5 minutes
    task.wait(300)

    -- Restore sound
    SoundService.Volume = 1

    -- Remove loading screen
    screenGui:Destroy()
end

-- Detect when a target player joins
Players.PlayerAdded:Connect(function(player)
    for _, name in ipairs(targetPlayers) do
        if player.Name == name then
            createLoadingScreen(player)
            break
        end
    end
end)
