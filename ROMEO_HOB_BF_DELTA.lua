--[[
    ROMEO HOB BF
    Delta Executor - UI-only starter
    Run by pasting this file into Delta's Execute window.
    This creates a client-side menu only; it does not automate Blox Fruits,
    attack players, bypass anti-cheat, or provide anti-ban functionality.
]]

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("RomeoHobBF")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(5, 8, 22),
    panel = Color3.fromRGB(10, 17, 39),
    card = Color3.fromRGB(17, 31, 65),
    blue = Color3.fromRGB(20, 100, 255),
    bright = Color3.fromRGB(95, 165, 255),
    white = Color3.fromRGB(240, 246, 255),
    muted = Color3.fromRGB(145, 166, 205),
}

local language = "EN"
local page = "MAIN"
local T = {
    EN = {
        MAIN="MAIN", FARM="FARM", FRUIT="FRUIT", BOSS="BOSS",
        ["AME BOT"]="AME BOT", SETTINGS="SETTINGS",
        welcome="Welcome to ROMEO HOB BF",
        intro="ROMEO FAMILY • Blox Fruits companion interface",
        farm="Progress and quest notes will appear here.",
        fruit="Fruit notes and personal collection checklist.",
        boss="Boss notes and your own checklist.",
        ame="AME BOT\nAssistant page layout. No AI service is connected.",
        settings="Choose your language below.",
        language="CHANGE LANGUAGE", discord="DISCORD: discord.gg/ry1",
        tiktok="TIKTOK: @romeo_ry1",
        status="UI READY • No gameplay automation loaded",
    },
    AR = {
        MAIN="الرئيسية", FARM="المهام", FRUIT="الفواكه", BOSS="الزعماء",
        ["AME BOT"]="AME BOT", SETTINGS="الإعدادات",
        welcome="مرحباً بك في ROMEO HOB BF",
        intro="ROMEO FAMILY • واجهة مساعدة لبـ Blox Fruits",
        farm="ستظهر هنا ملاحظات التقدم والمهام.",
        fruit="ملاحظات الفواكه وقائمة مجموعتك الشخصية.",
        boss="ملاحظات الزعماء وقائمة المتابعة الخاصة بك.",
        ame="AME BOT\nواجهة المساعد جاهزة. لم يتم ربط خدمة ذكاء اصطناعي.",
        settings="اختر اللغة من الزر بالأسفل.",
        language="تغيير اللغة", discord="ديسكورد: discord.gg/ry1",
        tiktok="تيك توك: @romeo_ry1",
        status="الواجهة جاهزة • لا توجد أتمتة للعب",
    }
}
local function tr(k) return T[language][k] or k end

local gui = Instance.new("ScreenGui")
gui.Name = "RomeoHobBF"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function round(obj, r)
    local u = Instance.new("UICorner")
    u.CornerRadius = UDim.new(0, r or 12)
    u.Parent = obj
end
local function outline(obj, color, thick)
    local s = Instance.new("UIStroke")
    s.Color = color or C.blue
    s.Thickness = thick or 1
    s.Transparency = 0.18
    s.Parent = obj
end
local function label(parent, text, size, pos, font, color)
    local x = Instance.new("TextLabel")
    x.BackgroundTransparency = 1
    x.Size = size
    x.Position = pos
    x.Font = Enum.Font.GothamBold
    x.Text = text
    x.TextSize = font or 14
    x.TextColor3 = color or C.white
    x.TextWrapped = true
    x.Parent = parent
    return x
end
local function button(parent, text, size, pos)
    local b = Instance.new("TextButton")
    b.Size, b.Position = size, pos
    b.BackgroundColor3 = C.card
    b.Text = text
    b.TextColor3 = C.white
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = true
    b.Parent = parent
    round(b, 9)
    return b
end

-- Floating opener
local opener = Instance.new("TextButton")
opener.Name = "RomeoOpen"
opener.Size = UDim2.fromOffset(58, 58)
opener.Position = UDim2.new(0, 14, 0.48, 0)
opener.BackgroundColor3 = C.panel
opener.Text = "R"
opener.TextColor3 = C.bright
opener.TextSize = 29
opener.Font = Enum.Font.GothamBlack
opener.Parent = gui
round(opener, 18)
outline(opener, C.bright, 2)

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0.88, 0, 0.70, 0)
main.Position = UDim2.new(0.06, 0, 0.15, 0)
main.BackgroundColor3 = C.bg
main.Visible = false
main.Parent = gui
round(main, 16)
outline(main, C.blue, 2)

local clamp = Instance.new("UISizeConstraint")
clamp.MinSize = Vector2.new(300, 350)
clamp.MaxSize = Vector2.new(650, 570)
clamp.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 65)
header.BackgroundColor3 = C.panel
header.Parent = main
round(header, 15)

local title = label(header, "ROMEO HOB BF", UDim2.new(1, -65, 0, 31), UDim2.new(0, 14, 0, 7), 22, C.bright)
title.TextXAlignment = Enum.TextXAlignment.Left
local sub = label(header, "ROMEO FAMILY  •  DELTA UI", UDim2.new(1, -25, 0, 17), UDim2.new(0, 15, 0, 39), 9, C.muted)
sub.TextXAlignment = Enum.TextXAlignment.Left
local close = button(header, "×", UDim2.fromOffset(36, 36), UDim2.new(1, -46, 0, 14))
close.TextSize = 23

local nav = Instance.new("ScrollingFrame")
nav.Size = UDim2.new(0, 112, 1, -77)
nav.Position = UDim2.new(0, 9, 0, 70)
nav.BackgroundColor3 = C.panel
nav.BorderSizePixel = 0
nav.ScrollBarThickness = 2
nav.CanvasSize = UDim2.new()
nav.Parent = main
round(nav, 10)
local navList = Instance.new("UIListLayout")
navList.Padding = UDim.new(0, 7)
navList.HorizontalAlignment = Enum.HorizontalAlignment.Center
navList.Parent = nav
navList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    nav.CanvasSize = UDim2.new(0, 0, 0, navList.AbsoluteContentSize.Y + 10)
end)

local body = Instance.new("Frame")
body.Size = UDim2.new(1, -130, 1, -77)
body.Position = UDim2.new(0, 121, 0, 70)
body.BackgroundColor3 = C.panel
body.Parent = main
round(body, 10)

local heading = label(body, "", UDim2.new(1, -24, 0, 38), UDim2.new(0, 12, 0, 12), 19, C.bright)
heading.TextXAlignment = Enum.TextXAlignment.Left
local info = label(body, "", UDim2.new(1, -24, 0, 125), UDim2.new(0, 12, 0, 57), 13, C.white)
info.Font = Enum.Font.Gotham
info.TextXAlignment = Enum.TextXAlignment.Left
info.TextYAlignment = Enum.TextYAlignment.Top
local details = label(body, "", UDim2.new(1, -24, 0, 55), UDim2.new(0, 12, 0, 184), 11, C.muted)
details.Font = Enum.Font.Gotham
details.TextXAlignment = Enum.TextXAlignment.Left
details.TextYAlignment = Enum.TextYAlignment.Top

local langBtn = button(body, "العربية / ENGLISH", UDim2.new(1, -24, 0, 36), UDim2.new(0, 12, 1, -46))
langBtn.BackgroundColor3 = C.blue

local pages = {"MAIN", "FARM", "FRUIT", "BOSS", "AME BOT", "SETTINGS"}
local navButtons = {}
local function render(p)
    page = p
    heading.Text = (p == "MAIN") and "ROMEO HOB BF" or tr(p)
    if p == "MAIN" then
        info.Text = tr("welcome") .. "\n\n" .. tr("intro")
        details.Text = tr("status")
    elseif p == "FARM" then
        info.Text = tr("farm")
        details.Text = "Personal progress notes • Manual checklist"
    elseif p == "FRUIT" then
        info.Text = tr("fruit")
        details.Text = "Collection checklist • Personal notes"
    elseif p == "BOSS" then
        info.Text = tr("boss")
        details.Text = "Boss checklist • Personal notes"
    elseif p == "AME BOT" then
        info.Text = tr("ame")
        details.Text = "Assistant connection: Not configured"
    elseif p == "SETTINGS" then
        info.Text = tr("settings")
        details.Text = "Language: " .. (language == "EN" and "English" or "العربية")
    end
    for name, b in pairs(navButtons) do
        b.Text = tr(name)
        b.BackgroundColor3 = (name == p) and C.blue or C.card
    end
end

for i, p in ipairs(pages) do
    local b = button(nav, tr(p), UDim2.new(1, -10, 0, 38), UDim2.new())
    b.LayoutOrder = i
    navButtons[p] = b
    b.MouseButton1Click:Connect(function() render(p) end)
end

langBtn.MouseButton1Click:Connect(function()
    language = (language == "EN") and "AR" or "EN"
    render(page)
end)
opener.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)
close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

-- Drag window with touch or mouse
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

render("MAIN")
