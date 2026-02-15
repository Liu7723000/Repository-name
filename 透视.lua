-- 【轮廓高亮透视版】FPS服务器调试工具 · 模型级描边+高光
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

-- ===================== 【一键自定义样式】在这里调整效果 =====================
local CONFIG = {
    -- 基础开关
    ESP_ENABLE_PLAYERS = true,  -- 是否透视玩家
    ESP_ENABLE_NPCS = true,     -- 是否透视NPC人机（测试用必开）
    NPC_SCAN_INTERVAL = 3,      -- 新刷人机自动扫描间隔（秒）

    -- 轮廓描边设置（粗线条）
    OUTLINE_COLOR = Color3.new(1, 0, 0),    -- 轮廓颜色（默认纯红，可改）
    OUTLINE_WIDTH = Enum.OutlineWidth.Thick, -- 线条粗细：Thick(粗)/Medium(中)/Thin(细)
    OUTLINE_TRANSPARENCY = 0,                -- 轮廓透明度（0=完全不透明，越接近1越淡）

    -- 高光填充设置
    FILL_COLOR = Color3.new(1, 0.2, 0.2),    -- 高光填充颜色（默认亮红，比轮廓浅，更有高光感）
    FILL_TRANSPARENCY = 0.7,                  -- 填充透明度（0=完全不透明，0.7=淡高光，越接近1越淡）

    -- 透视核心开关
    SEE_THROUGH_WALLS = true,  -- 穿墙可见（true=隔着墙也能看到轮廓高光，false=只有在视野内才显示）
}
-- ==============================================================================

-- 全局状态
local espEnabled = false
local espCache = {} -- 存储所有高亮对象，防止重复创建、方便管理
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ======================================
-- 菜单UI（完全保留你习惯的操作逻辑）
-- ======================================
local ScreenGui = Instance.new("ScreenGui")
CloseBtn.TextSize ="ServerDebugTool"
CloseBtn.Font = Enum.Font.Ubuntu
CloseBtn.Parent = MainFrame
-- 标题-- ====================================== -- 核心功能：高亮透视生命周期管理
-- ======================================-- 清理单个高亮对象

局部函数清除（id）
如果如果 espCache[id]。高亮，则 espCache[id]"Frame")
结束0, 220, 0, 130)
espCache[id] =0.1, 0, 0.1, 0)
无0.1, 0.1, 0.1)
结束2
结束1, 1, 1)
-- 清理所有高亮对象

局部函数 clearAllESP（）
id成对（espCache）结束"TextButton")
结束0, 28, 0, 28)
-- 关闭按钮逻辑（彻底清理无残留）1espEnabled =28, 0, 0)
虚假的0.25, 0.1, 0.1)
EspBtn.TextSize =EspBtn.Font = Enum.Font.Ubuntu
EspBtn.BorderSizePixel =1, 1, 1)
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.Ubuntu
CloseBtn.Parent = MainFrame

-- 标题
-- ======================================
-- 核心功能：高亮透视生命周期管理
-- ======================================
-- 清理单个高亮对象
局部函数清除（id）
如果
如果espCache[id]. highlight，则espCache[id]. highlight:Destroy（）end
espCache[id] = nil
结束
结束

-- 清理所有高亮对象
局部函数clearAllESP（）
id成对（espCache）做
结束
结束
-- 关闭按钮逻辑（彻底清理无残留）
espEnabled = false
EspBtn.TextSize = 16
EspBtn.Font = Enum.Font.Ubuntu
EspBtn.BorderSizePixel = 1
-- 标题
local Title = Instance.new("TextLabel")

Title.Size = UDim2.new(1, -30, 0, 30)
Title.Position = UDim2.new(0, 5, 0, 0)
MainFrame.InputBegan:Connect(function(input)
Title.BackgroundTransparency = 1
Text=“服务器调试工具”
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 16
        input.Changed:Connect(function()
Title.Font = Enum.Font.Ubuntu
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame
        end)
-- 透视开关按钮
end)
MainFrame.InputChanged:Connect(function(input)
本地EspBtn=Instance. new（“TextButton”）
EspBtn.Size = UDim2.new(0, 180, 0, 45)
EspBtn.Position = UDim2.new(0.5, -90, 0, 55)
EspBtn.BackgroundColor3 = Color3.new(0.7, 0, 0)
end)

EspBtn.Text=“透视[OFF]”
EspBtn.TextColor3 = Color3.new(1, 1, 1)
-- ======================================
-- 清理单个高亮对象
local function clearESP(id)
    if espCache[id] then
        如果 espCache[id].highlight 然后 espCache[id].highlight:Destroy() 结束
CloseBtn.Size = UDim2.new(espCache[id] = 无
结束
-- 清理所有高亮对象

BackgroundColor3=Color3. new-角色重生不销毁 UI-- 左上角关闭按钮 ×
CloseBtn.Text =
"×"
        clearESP(id)
CloseBtn.TextColor3 = Color3.new(
    table.clear(espCache)
结束

当地的
CloseBtn.MouseButton1Click:Connect(CloseBtn = Instance.new(
espEnabled=当地的
    clearAllESP()
    ScreenGui:Destroy()
功能)

如果
为 id paids（espCache）
结束
结束
结束
-- ======================================0, 0.7, 0)0, 0.7, 0)
MouseButton1Click:Connect（-清理单个高亮对象（））
espEnabled=当地的
结束
结束
结束
-- ======================================0, 0.7, 0)0, 0.7, 0)
MouseButton1Click:Connect（-清理单个高亮对象（））
espEnabled=当地的
功能)
如果
MouseButton1Click:Connect（然后（））
espEnabled=如果 espEnabled
为功能
功能
EspBtn.BackgroundColor3 = Color3.new(

如果输入本地拖动，dragInput，dragStart，startPos
-透视开关按钮 delta=inputstartPos=MainFrame
espCache[id]=无拖动=you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you you，dragInput，dragStart，startPos you
结束主机。Position=UDim2。++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
结束
对于_，espObj you(espCache)
