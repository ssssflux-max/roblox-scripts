local p=game:GetService("Players").LocalPlayer
local sg=game:GetService("StarterGui")
local cas=game:GetService("ContextActionService")
pcall(function()
    sg:SetCore("TopbarEnabled",false)
    sg:SetCore("ResetButtonCallback",false)
end)
local g=Instance.new("ScreenGui",p:WaitForChild("PlayerGui"))
g.IgnoreGuiInset=true
local f=Instance.new("Frame",g)
f.Size=UDim2.new(1,0,1,0)
f.BackgroundColor3=Color3.new(0,0,0)
local t=Instance.new("TextLabel",f)
t.Size=f.Size
t.BackgroundTransparency=1
t.Text="You have been kicked.\nReason: Cheat Detected"
t.TextColor3=Color3.fromRGB(255,0,0)
t.Font=Enum.Font.GothamBlack
t.TextSize=36
t.TextWrapped=true
local function blk() return Enum.ContextActionResult.Sink end
cas:BindAction("BLK",blk,false,unpack(Enum.UserInputType:GetEnumItems()))
cas:BindAction("BLK2",blk,false,unpack(Enum.KeyCode:GetEnumItems()))
local h=(p.Character or p.CharacterAdded:Wait()):WaitForChild("Humanoid")
h.WalkSpeed=0 h.JumpPower=0 h.AutoRotate=false
task.wait(.3)
p:Kick("Cheat Detection")
