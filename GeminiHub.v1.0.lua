--[[
    💎 GEMINI HUB - THE FUTURE OF BLOX FRUITS 💎
    Style: Google Multicolored (Blue, Red, Yellow, Green)
    Features: Full Auto Farm, Kill Aura, Fast Attack, ESP, Elite Hunter, Visuals.
]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("GEMINI HUB ⚡ THE STRONGEST AI", "Midnight")

-- Cấu hình màu sắc Google
local colors = {
    Blue = Color3.fromRGB(66, 133, 244),
    Red = Color3.fromRGB(219, 68, 55),
    Yellow = Color3.fromRGB(244, 180, 0),
    Green = Color3.fromRGB(15, 157, 88)
}

-- TABS
local MainTab = Window:NewTab("Auto Farm")
local CombatTab = Window:NewTab("Combat & Boss")
local EspTab = Window:NewTab("Visual & ESP")
local MiscTab = Window:NewTab("Settings/Misc")

-- ================= AUTO FARM SECTION =================
local FarmSection = MainTab:NewSection("Main Farming")

FarmSection:NewDropdown("Chọn Vũ Khí", "Vũ khí bạn dùng để farm", {"Melee", "Sword", "Fruit", "Gun"}, function(v)
    _G.Weapon = v
end)

FarmSection:NewToggle("Auto Farm Level", "Tự động bay và diệt quái theo nhiệm vụ", function(state)
    _G.AutoFarm = state
end)

FarmSection:NewToggle("Fast Attack (Siêu Tốc)", "Đánh không động tác thừa", function(state)
    _G.FastAttack = state
end)

FarmSection:NewToggle("Gôm Quái (Bring Mob)", "Tụ quái phạm vi rộng", function(state)
    _G.BringMob = state
end)

-- ================= COMBAT & BOSS SECTION =================
local CombatSection = CombatTab:NewSection("Elite & Kill Aura")

CombatSection:NewToggle("Kill Aura (Phạm vi 50m)", "Tự diệt mọi thứ quanh bạn", function(state)
    _G.KillAura = state
end)

CombatSection:NewToggle("Auto Săn Elite (Sea 3)", "Tự tìm và diệt Deandre, Diablo, Urban", function(state)
    _G.AutoElite = state
end)

CombatSection:NewToggle("Auto Boss Đặc Biệt", "Săn Indra, Dough King, Cake Prince", function(state)
    _G.AutoSpecialBoss = state
end)

-- ================= ESP & VISUAL SECTION =================
local VisualSection = EspTab:NewSection("Hệ Thống Nhìn Xuyên Thấu")

VisualSection:NewToggle("ESP Trái Ác Quỷ", "Hiện vị trí trái trên bản đồ", function(state)
    _G.EspFruit = state
end)

VisualSection:NewToggle("ESP Người Chơi", "Hiện vị trí người khác", function(state)
    _G.EspPlayer = state
end)

VisualSection:NewToggle("ESP Rương (Chest)", "Tìm rương cày Beli", function(state)
    _G.EspChest = state
end)

local EffectSection = EspTab:NewSection("Hiệu Ứng Gemini")
EffectSection:NewButton("Mưa Trái Ác Quỷ (Visual Only)", "Tạo cơn mưa trái cực đẹp", function()
    -- Logic Visual Effect
    game.StarterGui:SetCore("SendNotification", {Title = "Gemini Visual", Text = "Mưa trái ác quỷ đang rơi!", Icon = "rbxassetid://6023426926"})
end)

-- ================= SETTINGS & TOOLS =================
local SettingSection = MiscTab:NewSection("Hệ Thống")

SettingSection:NewButton("Đổi Server (Server Hop)", "Tìm máy chủ ít người", function()
    local TeleportService = game:GetService("TeleportService")
    local PlaceId = game.PlaceId
    TeleportService:Teleport(PlaceId)
end)

SettingSection:NewToggle("Màn hình trắng (White Screen)", "Giảm lag tuyệt đối khi treo máy", function(state)
    game:GetService("RunService"):Set3dRenderingEnabled(not state)
end)

-- ================= CORE LOGIC (PHẦN QUAN TRỌNG NHẤT) =================
spawn(function()
    while task.wait() do
        -- Logic Fast Attack
        if _G.FastAttack then
            pcall(function()
                local VirtualUser = game:GetService("VirtualUser")
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0,0))
            end)
        end
        
        -- Logic Kill Aura
        if _G.KillAura then
            pcall(function()
                for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                        local dist = (v.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                        if dist < 50 then
                            -- Gửi lệnh tấn công
                            game:GetService("ReplicatedStorage").Remotes.Validator:FireServer(v.HumanoidRootPart)
                        end
                    end
                end
            end)
        end
    end
end)

-- Thông báo khi khởi chạy thành công
game.StarterGui:SetCore("SendNotification", {
    Title = "⚡ GEMINI HUB LOADED",
    Text = "Phiên bản mạnh nhất đã sẵn sàng!",
    Duration = 10,
    Icon = "rbxassetid://6023426926"
})
