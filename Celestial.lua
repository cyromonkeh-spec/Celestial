-- Celestial | Rivals Script
-- Made by CyroIsHim x Celestial Studios

-- ── Key Authentication ────────────────────────────────
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

if not script_key or script_key == "" then
    error("[Celestial] No key provided. Set script_key before loading.")
end

local AUTH_URL = "https://your-backend.com/verify" -- replace with your actual API endpoint

local success, response = pcall(function()
    return HttpService:RequestAsync({
        Url = AUTH_URL .. "?key=" .. script_key .. "&hwid=" .. game:GetService("RbxAnalyticsService"):GetClientId(),
        Method = "GET"
    })
end)

if not success or not response or response.StatusCode ~= 200 then
    local gui = Instance.new("ScreenGui")
    gui.Name = "CelestialAuth"
    gui.ResetOnSpawn = false
    gui.Parent = game.CoreGui

    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, 300, 0, 80)
    frame.Position = UDim2.new(0.5, -150, 0.5, -40)
    frame.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Color3.fromRGB(239, 68, 68)
    stroke.Thickness = 1.5

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -20, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "❌ Invalid or expired Celestial key.\nGet a key in our Discord."
    label.TextColor3 = Color3.fromRGB(239, 68, 68)
    label.TextSize = 13
    label.Font = Enum.Font.GothamBold
    label.TextWrapped = true

    task.wait(5)
    gui:Destroy()
    error("[Celestial] Invalid or expired key. Script halted.")
end

-- ── UI Setup ──────────────────────────────────────────
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CelestialUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 320, 0, 420)
Main.Position = UDim2.new(0.5, -160, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(100, 65, 200)
stroke.Thickness = 1.5

-- Title bar
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
TitleBar.BorderSizePixel = 0
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Celestial  |  Rivals"
Title.TextColor3 = Color3.fromRGB(167, 139, 250)
Title.TextSize = 13
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0, 6)
CloseBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
CloseBtn.Text = "x"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 11
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Tab bar
local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -16, 0, 28)
TabBar.Position = UDim2.new(0, 8, 0, 44)
TabBar.BackgroundTransparency = 1
local TabLayout = Instance.new("UIListLayout", TabBar)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 6)

local function makeTab(name)
    local btn = Instance.new("TextButton", TabBar)
    btn.Size = UDim2.new(0, 80, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(140, 140, 160)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end

local CombatTab = makeTab("Combat")
local VisualsTab = makeTab("Visuals")
local MiscTab = makeTab("Misc")

-- Content area
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -16, 1, -90)
Content.Position = UDim2.new(0, 8, 0, 80)
Content.BackgroundTransparency = 1

local function makeToggle(parent, text, yPos, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, 0, 0, 32)
    row.Position = UDim2.new(0, 0, 0, yPos)
    row.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel", row)
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 210)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left

    local toggle = Instance.new("TextButton", row)
    toggle.Size = UDim2.new(0, 36, 0, 18)
    toggle.Position = UDim2.new(1, -44, 0.5, -9)
    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    toggle.Text = ""
    toggle.BorderSizePixel = 0
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

    local dot = Instance.new("Frame", toggle)
    dot.Size = UDim2.new(0, 14, 0, 14)
    dot.Position = UDim2.new(0, 2, 0.5, -7)
    dot.BackgroundColor3 = Color3.fromRGB(150, 150, 170)
    dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local enabled = false
    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            toggle.BackgroundColor3 = Color3.fromRGB(167, 139, 250)
            dot.Position = UDim2.new(1, -16, 0.5, -7)
            dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        else
            toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
            dot.Position = UDim2.new(0, 2, 0.5, -7)
            dot.BackgroundColor3 = Color3.fromRGB(150, 150, 170)
        end
        callback(enabled)
    end)
end

-- ── Combat Page ───────────────────────────────────────
local CombatPage = Instance.new("Frame", Content)
CombatPage.Size = UDim2.new(1, 0, 1, 0)
CombatPage.BackgroundTransparency = 1

makeToggle(CombatPage, "Infinite Ammo", 0, function(v)
    if v then
        RunService.Stepped:Connect(function()
            for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                if tool:FindFirstChild("Ammo") then tool.Ammo.Value = 999 end
            end
            if LocalPlayer.Character then
                for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                    if tool:FindFirstChild("Ammo") then tool.Ammo.Value = 999 end
                end
            end
        end)
    end
end)

makeToggle(CombatPage, "No Reload", 40, function(v)
    if v then
        for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:FindFirstChild("ReloadTime") then tool.ReloadTime.Value = 0 end
        end
    end
end)

makeToggle(CombatPage, "Fast Shoot", 80, function(v)
    if v then
        for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:FindFirstChild("FireRate") then tool.FireRate.Value = 0.01 end
        end
    end
end)

makeToggle(CombatPage, "No Recoil", 120, function(v)
    if v then
        RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character then
                local cam = workspace.CurrentCamera
                if cam then cam.CFrame = CFrame.new(cam.CFrame.Position) * CFrame.Angles(0, 0, 0) end
            end
        end)
    end
end)

-- ── Visuals Page ──────────────────────────────────────
local VisualsPage = Instance.new("Frame", Content)
VisualsPage.Size = UDim2.new(1, 0, 1, 0)
VisualsPage.BackgroundTransparency = 1
VisualsPage.Visible = false

local espEnabled = false
local espBoxes = {}

makeToggle(VisualsPage, "Player ESP", 0, function(v)
    espEnabled = v
    if not v then
        for _, box in pairs(espBoxes) do pcall(function() box:Remove() end) end
        espBoxes = {}
    end
end)

makeToggle(VisualsPage, "Chams", 40, function(v)
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            for _, part in pairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Material = v and Enum.Material.Neon or Enum.Material.SmoothPlastic
                    if v then part.Color = Color3.fromRGB(167, 139, 250) end
                end
            end
        end
    end
end)

makeToggle(VisualsPage, "Fullbright", 80, function(v)
    game:GetService("Lighting").Brightness = v and 10 or 2
    game:GetService("Lighting").ClockTime = v and 14 or 14
    game:GetService("Lighting").FogEnd = v and 100000 or 100000
    game:GetService("Lighting").GlobalShadows = not v
end)

RunService.RenderStepped:Connect(function()
    if not espEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(root.Position)
                if onScreen then
                    if not espBoxes[player.Name] then
                        local box = Drawing.new("Square")
                        box.Visible = true
                        box.Color = Color3.fromRGB(167, 139, 250)
                        box.Thickness = 1.5
                        box.Filled = false
                        espBoxes[player.Name] = box
                    end
                    espBoxes[player.Name].Position = Vector2.new(screenPos.X - 20, screenPos.Y - 40)
                    espBoxes[player.Name].Size = Vector2.new(40, 80)
                    espBoxes[player.Name].Visible = true
                else
                    if espBoxes[player.Name] then
                        espBoxes[player.Name].Visible = false
                    end
                end
            end
        end
    end
end)

-- ── Misc Page ─────────────────────────────────────────
local MiscPage = Instance.new("Frame", Content)
MiscPage.Size = UDim2.new(1, 0, 1, 0)
MiscPage.BackgroundTransparency = 1
MiscPage.Visible = false

makeToggle(MiscPage, "Infinite Jump", 0, function(v)
    if v then
        UserInputService.JumpRequest:Connect(function()
            if LocalPlayer.Character then
                local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    end
end)

makeToggle(MiscPage, "Anti AFK", 40, function(v)
    if v then
        local vu = game:GetService("VirtualUser")
        LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

makeToggle(MiscPage, "Speed Hack", 80, function(v)
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v and 50 or 16 end
    end
end)

makeToggle(MiscPage, "High Jump", 120, function(v)
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = v and 100 or 50 end
    end
end)

-- ── Tab switching ─────────────────────────────────────
local pages = {CombatPage, VisualsPage, MiscPage}
local tabs = {CombatTab, VisualsTab, MiscTab}

local function switchTab(index)
    for i, page in pairs(pages) do
        page.Visible = i == index
        tabs[i].BackgroundColor3 = i == index and Color3.fromRGB(167, 139, 250) or Color3.fromRGB(25, 25, 35)
        tabs[i].TextColor3 = i == index and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 140, 160)
    end
end

CombatTab.MouseButton1Click:Connect(function() switchTab(1) end)
VisualsTab.MouseButton1Click:Connect(function() switchTab(2) end)
MiscTab.MouseButton1Click:Connect(function() switchTab(3) end)

switchTab(1)

-- Toggle UI with Insert key
UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.Insert then
        Main.Visible = not Main.Visible
    end
end)