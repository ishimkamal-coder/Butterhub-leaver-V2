local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ButterHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 220, 0, 120)
Frame.Position = UDim2.new(0.5, -110, 0.5, -60)
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
Title.BorderSizePixel = 0
Title.Text = "Butter Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

local LeaveBtn = Instance.new("TextButton")
LeaveBtn.Size = UDim2.new(0, 160, 0, 45)
LeaveBtn.Position = UDim2.new(0.5, -80, 0, 55)
LeaveBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
LeaveBtn.BorderSizePixel = 0
LeaveBtn.Text = "LEAVE FAST"
LeaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LeaveBtn.TextScaled = true
LeaveBtn.Font = Enum.Font.GothamBold
LeaveBtn.Parent = Frame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 8)
BtnCorner.Parent = LeaveBtn

LeaveBtn.MouseButton1Click:Connect(function()
    LeaveBtn.Text = "Leaving..."
    task.wait(0.1)
    Players.LocalPlayer:Kick("Left the game.")
end)
