local p = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", game.CoreGui)
local btn = Instance.new("TextButton", gui)
local active = false

btn.Size = UDim2.new(0, 120, 0, 40)
btn.Position = UDim2.new(0.5, -60, 0.5, -20)
btn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
btn.Text = "HANTU: OFF"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.SourceSansBold
btn.TextSize = 18
btn.Draggable = true

btn.MouseButton1Click:Connect(function()
    active = not active
    local char = p.Character
    if char then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("Decal") then
                v.Transparency = active and 1 or 0
                if v.Name == "HumanoidRootPart" then v.Transparency = 1 end
            end
        end
        btn.Text = active and "HANTU: ON" or "HANTU: OFF"
        btn.BackgroundColor3 = active and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
    end
end)
