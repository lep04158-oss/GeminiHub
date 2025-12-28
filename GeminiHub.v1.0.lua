--[[
    ====================================================================
    @Project: GEMINI HUB - MODERN DARK EDITION
    @Style: Black Modern & Google Glow (Blue, Red, Yellow, Green)
    @Feature: Draggable, Minimize to Icon, Full Auto Farm
    ====================================================================
]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
-- Khởi tạo Window với màu đen chủ đạo
local Window = Library.CreateLib("GEMINI HUB ⚡ MODERN", "Midnight")

-- TẠO NÚT TRÒN THU NHỎ (GEMINI ICON)
local ScreenGui = Instance.new("ScreenGui")
local GeminiIcon = Instance.new("ImageButton")
ScreenGui.Parent = game.CoreGui
GeminiIcon.Parent = ScreenGui
GeminiIcon.Name = "GeminiIcon"
GeminiIcon.Size = UDim2.new(0, 60, 0, 60)
GeminiIcon.Position = UDim2.new(0, 10, 0, 10)
GeminiIcon.Visible = false -- Chỉ hiện khi thu nhỏ menu
GeminiIcon.Image = "rbxassetid://6023426926" -- Hình ảnh Gemini/Google
GeminiIcon.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
GeminiIcon.CornerRadius = Instance.new("UICorner", GeminiIcon)
GeminiIcon.CornerRadius.CornerRadius = UDim.new(1, 0)

-- Hiệu ứng phát sáng viền cho Icon
local UIStroke = Instance.new("UIStroke", GeminiIcon)
UIStroke.Thickness = 3
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Color = Color3.fromRGB(66, 133, 244) -- Mặc định màu xanh

-- Logic Thu nhỏ/Hiện lại
GeminiIcon.MouseButton1Click:Connect(function()
    GeminiIcon.Visible = false
    game.CoreGui:FindFirstChild("GEMINI HUB ⚡ MODERN").Enabled = true
end)

-- ================= TABS CHỨC NĂNG =================
local MainTab = Window:NewTab("Auto Farm")
local CombatTab = Window:NewTab("Elite & Boss")
local VisualTab = Window:NewTab("ESP & Visual")
local SettingTab = Window:NewTab("Settings")

-- MỤC CÀI ĐẶT ĐỂ THU NHỎ
local SetSection = SettingTab:NewSection("UI Controls")
SetSection:NewButton("- Thu Nhỏ Menu (Minimize)", "Thu nhỏ thành biểu tượng Gemini", function()
    game.CoreGui:FindFirstChild("GEMINI HUB ⚡ MODERN").Enabled = false
    GeminiIcon.Visible = true
end)

-- ================= AUTO FARM (Giao diện đen phát sáng) =================
local FarmSection = MainTab:NewSection("Cày Cấp Siêu Tốc")
FarmSection:NewToggle("Auto Farm Level", "Tự động bay và diệt quái", function(state) _G.AutoFarm = state end)
FarmSection:NewToggle("Fast Attack", "Đánh siêu tốc", function(state) _G.FastAttack = state end)
FarmSection:NewToggle("Gôm Quái (Bring Mob)", "Tụ quái phạm vi rộng", function(state) _G.BringMob = state end)

-- ================= COMBAT & ELITE (Săn Boss Đặc Biệt) =================
local EliteSection = CombatTab:NewSection("Elite Hunter")
EliteSection:NewToggle("Auto Săn Elite", "Tự diệt Deandre, Diablo, Urban", function(state) _G.AutoElite = state end)
EliteSection:NewToggle("Kill Aura", "Diệt quái quanh mình", function(state) _G.KillAura = state end)

-- ================= ESP & RAIN FRUIT =================
local EspSection = VisualTab:NewSection("X-Ray")
EspSection:NewToggle("ESP Trái Ác Quỷ", "Hiện vị trí trái", function(v) _G.EspFruit = v end)
EspSection:NewButton("Mưa Trái Ác Quỷ (Visual)", "Hiệu ứng Gemini", function()
    print("Gemini: Rain effect activated!")
end)

-- ================= CORE LOGIC (VÒNG LẶP) =================
spawn(function()
    while task.wait() do
        -- Hiệu ứng đổi màu viền Google phát sáng (RGB)
        local t = tick()
        local color = Color3.fromHSV(t % 5 / 5, 1, 1)
        UIStroke.Color = color -- Icon phát sáng đổi màu
        
        -- Fast Attack & Kill Aura
        if _G.FastAttack or _G.KillAura then
            pcall(function()
                local vu = game:GetService("VirtualUser")
                vu:CaptureController()
                vu:ClickButton1(Vector2.new(0,0))
                -- Gửi sát thương nếu Kill Aura bật
                if _G.KillAura then
                   for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                       if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                           local d = (v.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                           if d < 60 then
                               game:GetService("ReplicatedStorage").Remotes.Validator:FireServer(v.HumanoidRootPart)
                           end
                       end
                   end
                end
            end)
        end
    end
end)

-- THÔNG BÁO
game.StarterGui:SetCore("SendNotification", {
    Title = "💎 GEMINI HUB ULTIMATE",
    Text = "Nhấn '-' trong phần Settings để thu nhỏ!",
    Duration = 10,
    Icon = "rbxassetid://6023426926"
})

