-- FPS 服务器调试工具 · 菜单 + 透视开关
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui

-- 全局开关
local espEnabled = false

-- 创建界面
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- 主窗口
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 200, 0, 120)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.new(1,1,1)
MainFrame.Parent = ScreenGui

-- 关闭按钮 ×
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -25, 0, 0)
CloseBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextSize = 18
CloseBtn.Parent = MainFrame

-- 标题
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "调试工具"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 16
Title.Parent = MainFrame

-- 透视按钮
local EspBtn = Instance.new("TextButton")
EspBtn.Size = UDim2.new(0, 160, 0, 40)
EspBtn.Position = UDim2.new(0.5, -80, 0, 50)
EspBtn.BackgroundColor3 = Color3.new(0.7, 0, 0)
EspBtn.Text = "透视 [ OFF ]"
EspBtn.TextColor3 = Color3.new(1,1,1)
EspBtn.Parent = MainFrame

-- 拖动功能
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
结束
end)

-- 关闭菜单
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
espEnabled = false
end)

-- 透视开关
EspBtn.MouseButton1Click:Connect(function()
espEnabled = not espEnabled
如果
EspBtn.BackgroundColor3 = Color3.new(0, 0.7, 0)
Text=“透视[ON]”
其他的
EspBtn.BackgroundColor3 = Color3.new(0.7, 0, 0)
EspBtn.Text=“透视[OFF]”
结束
end)

-ESP透视绘制（mayodo+）
本地espFolder=Instance. new（“Folder”）
espFolder.Name = "ESP_Drawings"
espFolder.Parent = ScreenGui

local function createESP(character)
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local outline = Instance.new("Frame")
    outline.BackgroundTransparency = 1
    outline.BorderColor3 = Color3.new(1,0,0)
    outline.BorderSizePixel = 2
    outline.ZIndex = 2
    outline.Parent = espFolder

    当地的 fill = Instance.new("Frame")
fill.BackgroundColor3 = Color3.new(1,0,0)
fill.BackgroundTransparency =0.8
fill.BorderSizePixel =0
fill.ZIndex =1
fill.Parent = espFolder

RenderStepped:Connect（功能（））
如果字符：我向您致以崇高的敬意
Visible=虚假的
局部函数（字符）
如果不是字符，则返回结束
结束

本地 Pos，visible=Camera:WorldToViewportPoint(hrp.Position)
本地 Pos，visible=Camera:WorldToViewportPoint(hrp.Position)
如果看不见
Visible=虚假的
Visible=虚假的
返回

结束
本地 w=com*0.4
本地 h=com*0.6local scale=2000/阿宝

本地 Pos，visible=Camera:WorldToViewportPoint(hrp.Position)
如果看不见
Visible=虚假的
Visible=虚假的
返回
结束
结束)
当地的规模=2000/ pos.Z

本地 w=com*0.4
本地 h=com*0.6
Visible=真正的
玩家
        createESP(char)
结束)
Visible=虚假的

返回
Players.PlayerAdded:Connect(initPlayer)
