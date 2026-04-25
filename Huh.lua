local L = Instance.new("ScreenGui", game:GetService("CoreGui"))
local M = Instance.new("Frame", L)
local C = Instance.new("UICorner", M)
local I = Instance.new("TextBox", M)
local K = Instance.new("TextButton", M)
local S = Instance.new("TextButton", M)
local E = Instance.new("TextButton", M)

-- Positioning next to Jump Button
M.Size = UDim2.new(0, 130, 0, 130)
M.Position = UDim2.new(1, -150, 1, -300) -- Adjusts to side of jump
M.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
M.BackgroundTransparency = 0.2
C.CornerRadius = UDim.new(1, 0)
M.Active, M.Draggable = true, true

-- Compact Elements
local function stl(o, t, p, c)
    o.Size = UDim2.new(0.7, 0, 0, 22); o.Position = p; o.Text = t
    o.BackgroundColor3 = c; o.TextColor3 = Color3.new(1,1,1); o.Font = 3
    Instance.new("UICorner", o)
end

I.Size = UDim2.new(0.6,0,0,20); I.Position = UDim2.new(0.2,0,0,25); I.PlaceholderText = "User"; I.Text = ""
stl(K, "KICK/UN", UDim2.new(0.15,0,0,50), Color3.new(0.6,0,0))
stl(S, "SPIN", UDim2.new(0.15,0,0,77), Color3.fromRGB(40,40,40))
stl(E, "LEAVE", UDim2.new(0.15,0,0,104), Color3.fromRGB(100,0,0))

-- Kick/Unkick (No Delay, No Blocks, No Camera Glitch)
local kkd = {}
K.MouseButton1Click:Connect(function()
    local n = I.Text:lower()
    for _, p in pairs(game.Players:GetPlayers()) do
        if p.Name:lower():find(n) and p.Character then
            kkd[p.Name] = not kkd[p.Name]
            for _, v in pairs(p.Character:GetDescendants()) do
                if v:IsA("BasePart") or v:IsA("Decal") then v.LocalTransparencyModifier = kkd[p.Name] and 1 or 0
                elseif v:IsA("BillboardGui") or v:IsA("SelectionBox") then v.Enabled = not kkd[p.Name] end
            end
        end
    end
end)

-- Stealth Spin (Speed 100)
local spn = false
S.MouseButton1Click:Connect(function()
    spn = not spn
    S.BackgroundColor3 = spn and Color3.new(0, 0.5, 0) or Color3.fromRGB(40,40,40)
    task.spawn(function()
        while spn do
            local h = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if h then h.CFrame *= CFrame.Angles(0, math.rad(100), 0) end
            task.wait()
        end
    end)
end)

E.MouseButton1Click:Connect(function() game:Shutdown() end)
