print("MADI DIAMOND HUB PRO Loaded")

local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

repeat task.wait() until plr and plr.Character

local settings = {
    bringEnabled = false,
    bringRange = 15
}

local gui = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,650,0,550)
main.Position = UDim2.new(0.5,-325,0.5,-275)
main.BackgroundColor3 = Color3.fromRGB(45,10,20)
Instance.new("UICorner", main)

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,45)
top.BackgroundColor3 = Color3.fromRGB(60,10,25)
Instance.new("UICorner", top)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "💎 MADI DIAMOND HUB PRO"
title.TextColor3 = Color3.fromRGB(255,180,200)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

local hide = Instance.new("TextButton", top)
hide.Size = UDim2.new(0,40,0,30)
hide.Position = UDim2.new(1,-45,0.5,-15)
hide.Text = "-"
hide.BackgroundColor3 = Color3.fromRGB(120,40,60)
hide.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", hide)

local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0,50,0,50)
open.Position = UDim2.new(0,20,0.5,-25)
open.Text = "+"
open.Visible = false
open.BackgroundColor3 = Color3.fromRGB(120,40,60)
open.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", open)

hide.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,0,1,-45)
content.Position = UDim2.new(0,0,0,45)
content.BackgroundTransparency = 1

local function button(text,y,callback)
    local b = Instance.new("TextButton", content)
    b.Size = UDim2.new(0.8,0,0,45)
    b.Position = UDim2.new(0.1,0,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(120,40,60)
    b.TextColor3 = Color3.fromRGB(255,220,230)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b)

    b.MouseButton1Click:Connect(function()
        pcall(callback)
    end)

    return b
end

local bringBtn = button("BRING ALL: OFF", 20, function()
    settings.bringEnabled = not settings.bringEnabled
    bringBtn.Text = "BRING ALL: " .. (settings.bringEnabled and "ON" or "OFF")
end)

button("RANGE +", 80, function()
    settings.bringRange = settings.bringRange + 5
end)

button("RANGE -", 140, function()
    settings.bringRange = math.max(5, settings.bringRange - 5)
end)

RunService.Heartbeat:Connect(function()
    if not settings.bringEnabled then return end

    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local name = string.lower(v.Name)

            if name:find("flower")
            or name:find("gold")
            or name:find("coin")
            or name:find("wood")
            or name:find("stone")
            or name:find("berry")
            or name:find("mushroom") then

                if (v.Position - hrp.Position).Magnitude <= settings.bringRange then
                    v.CFrame = hrp.CFrame
                end
            end
        end
    end
end)
