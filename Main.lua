-- |★• DW GUI Keyless [Better than boxten sux gui] v1.1 •★|
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
ScreenGui.Name = "DW_v1_1"

local MainGui = Instance.new("Frame", ScreenGui)
MainGui.Size = UDim2.new(0, 300, 0, 480)
MainGui.Position = UDim2.new(0.5, -150, 0.5, -240)
MainGui.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainGui.BorderSizePixel = 5
MainGui.Active = true
MainGui.Draggable = true

-- [RAINBOW EFFECT]
spawn(function()
    while task.wait() do
        MainGui.BorderColor3 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    end
end)

local Title = Instance.new("TextLabel", MainGui)
Title.Size = UDim2.new(1, 0, 0.12, 0)
Title.Text = "DW GUI Keyless v1.1 [Better than Boxten]"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.BackgroundTransparency = 1

local Scroll = Instance.new("ScrollingFrame", MainGui)
Scroll.Size = UDim2.new(1, 0, 0.85, 0)
Scroll.Position = UDim2.new(0, 0, 0.15, 0)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 3, 0)

local UIList = Instance.new("UIListLayout", Scroll)
UIList.Padding = UDim.new(0, 5)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function createBtn(name, color, func)
    local btn = Instance.new("TextButton", Scroll)
    btn.Size = UDim2.new(0.9, 0, 0.07, 0)
    btn.BackgroundColor3 = color
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.MouseButton1Click:Connect(func)
    return btn
end

-- SPEED 50
local speedActive = false
createBtn("SPEED 50 / UNSPEED", Color3.fromRGB(255, 0, 255), function() speedActive = not speedActive end)
spawn(function()
    while task.wait() do
        if speedActive then
            pcall(function()
                local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
                local hum = game.Players.LocalPlayer.Character.Humanoid
                if hum.MoveDirection.Magnitude > 0 then hrp.CFrame = hrp.CFrame + (hum.MoveDirection * 4) end
            end)
        end
    end
end)

-- RUDIE DASH
createBtn("RUDIE DASH (1.0s)", Color3.fromRGB(0, 255, 0), function()
    local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.Velocity = hrp.CFrame.LookVector * 120 end
end)

-- AUTO MACHINES
createBtn("AUTO COMPLETE MACHINES", Color3.fromRGB(0, 255, 0), function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v.Name:lower():find("machine") and v:FindFirstChild("RepairProgress") then v.RepairProgress.Value = 100 end
    end
end)

-- INF ICHOR
createBtn("INF ICHOR", Color3.fromRGB(0, 0, 255), function() game.Players.LocalPlayer.Character:SetAttribute("Ichor", 999999) end)
