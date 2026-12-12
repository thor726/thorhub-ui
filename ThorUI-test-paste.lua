-- ThorUI v3.0.0 TEST (paste langsung ke executor, tanpa loadstring)
local ThorUI = (function()
--[[
    ThorUI v3.0.0 — UI library for Roblox, ThorHub style
    Dark forge background (#07070d), gold lightning accent (#FFD700).
    API inspired by modern window/tab libraries (WindUI-like):
        local ThorUI = loadstring(game:HttpGet("..."))()
        local Window = ThorUI:CreateWindow({ Title = "ThorHub", Author = "Thor Labs" })
        local Tab = Window:Tab({ Title = "Main", Icon = "⚡" })
        Tab:Toggle({ Title = "Auto Farm", Default = false, Callback = function(v) print(v) end })
]]

local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')
local HttpService = game:GetService('HttpService')
local TextService = game:GetService('TextService')
local LocalPlayer = Players.LocalPlayer

local ThorUI = {
    Version = '3.0.0',
    Services = {},
    TransparencyValue = 0,
    Flags = {},
    Theme = {
        Background = Color3.fromRGB(7, 7, 13), -- #07070d
        Panel = Color3.fromRGB(13, 13, 23),
        Card = Color3.fromRGB(19, 19, 32),
        CardHover = Color3.fromRGB(26, 26, 43),
        Sidebar = Color3.fromRGB(10, 10, 18),
        Accent = Color3.fromRGB(255, 215, 0), -- #FFD700
        AccentDark = Color3.fromRGB(255, 140, 0),
        Text = Color3.fromRGB(245, 245, 250),
        Muted = Color3.fromRGB(150, 150, 170),
        Stroke = Color3.fromRGB(45, 42, 28),
        Danger = Color3.fromRGB(255, 80, 80),
        Success = Color3.fromRGB(80, 220, 130),
    },
}

local Theme = ThorUI.Theme

-- Built-in themes (ThorHub is the default identity)
ThorUI.Themes = {
    ThorHub = ThorUI.Theme,
    Dark = {
        Background = Color3.fromRGB(16, 16, 20),
        Panel = Color3.fromRGB(22, 22, 28),
        Card = Color3.fromRGB(30, 30, 38),
        CardHover = Color3.fromRGB(40, 40, 50),
        Sidebar = Color3.fromRGB(19, 19, 24),
        Accent = Color3.fromRGB(255, 255, 255),
        AccentDark = Color3.fromRGB(180, 180, 190),
        Text = Color3.fromRGB(245, 245, 250),
        Muted = Color3.fromRGB(150, 150, 165),
        Stroke = Color3.fromRGB(55, 55, 68),
        Danger = Color3.fromRGB(255, 80, 80),
        Success = Color3.fromRGB(80, 220, 130),
    },
    Light = {
        Background = Color3.fromRGB(245, 245, 248),
        Panel = Color3.fromRGB(255, 255, 255),
        Card = Color3.fromRGB(235, 235, 242),
        CardHover = Color3.fromRGB(222, 222, 235),
        Sidebar = Color3.fromRGB(238, 238, 244),
        Accent = Color3.fromRGB(200, 150, 0),
        AccentDark = Color3.fromRGB(255, 140, 0),
        Text = Color3.fromRGB(20, 20, 28),
        Muted = Color3.fromRGB(105, 105, 125),
        Stroke = Color3.fromRGB(205, 200, 180),
        Danger = Color3.fromRGB(220, 50, 50),
        Success = Color3.fromRGB(30, 170, 90),
    },
    Midnight = {
        Background = Color3.fromRGB(8, 10, 24),
        Panel = Color3.fromRGB(13, 16, 36),
        Card = Color3.fromRGB(20, 24, 50),
        CardHover = Color3.fromRGB(29, 35, 68),
        Sidebar = Color3.fromRGB(10, 12, 30),
        Accent = Color3.fromRGB(110, 160, 255),
        AccentDark = Color3.fromRGB(160, 100, 255),
        Text = Color3.fromRGB(240, 244, 255),
        Muted = Color3.fromRGB(145, 155, 195),
        Stroke = Color3.fromRGB(42, 50, 92),
        Danger = Color3.fromRGB(255, 80, 100),
        Success = Color3.fromRGB(80, 220, 170),
    },
    Crimson = {
        Background = Color3.fromRGB(18, 7, 9),
        Panel = Color3.fromRGB(28, 11, 14),
        Card = Color3.fromRGB(40, 16, 20),
        CardHover = Color3.fromRGB(55, 22, 27),
        Sidebar = Color3.fromRGB(22, 9, 11),
        Accent = Color3.fromRGB(255, 70, 70),
        AccentDark = Color3.fromRGB(255, 140, 0),
        Text = Color3.fromRGB(255, 242, 242),
        Muted = Color3.fromRGB(190, 150, 152),
        Stroke = Color3.fromRGB(80, 35, 38),
        Danger = Color3.fromRGB(255, 80, 80),
        Success = Color3.fromRGB(80, 220, 130),
    },
    Rose = {
        Background = Color3.fromRGB(24, 10, 16),
        Panel = Color3.fromRGB(36, 16, 24),
        Card = Color3.fromRGB(50, 22, 34),
        CardHover = Color3.fromRGB(66, 30, 45),
        Sidebar = Color3.fromRGB(28, 12, 19),
        Accent = Color3.fromRGB(255, 120, 170),
        AccentDark = Color3.fromRGB(230, 70, 130),
        Text = Color3.fromRGB(255, 240, 246),
        Muted = Color3.fromRGB(200, 155, 175),
        Stroke = Color3.fromRGB(90, 42, 60),
        Danger = Color3.fromRGB(255, 80, 90),
        Success = Color3.fromRGB(90, 220, 150),
    },
    Plant = {
        Background = Color3.fromRGB(9, 18, 12),
        Panel = Color3.fromRGB(14, 28, 19),
        Card = Color3.fromRGB(20, 40, 27),
        CardHover = Color3.fromRGB(28, 55, 37),
        Sidebar = Color3.fromRGB(11, 22, 15),
        Accent = Color3.fromRGB(110, 220, 140),
        AccentDark = Color3.fromRGB(60, 180, 95),
        Text = Color3.fromRGB(238, 255, 242),
        Muted = Color3.fromRGB(150, 195, 165),
        Stroke = Color3.fromRGB(38, 80, 52),
        Danger = Color3.fromRGB(255, 90, 80),
        Success = Color3.fromRGB(110, 230, 150),
    },
    Red = {
        Background = Color3.fromRGB(20, 8, 8),
        Panel = Color3.fromRGB(32, 12, 12),
        Card = Color3.fromRGB(45, 17, 17),
        CardHover = Color3.fromRGB(60, 23, 23),
        Sidebar = Color3.fromRGB(24, 10, 10),
        Accent = Color3.fromRGB(255, 60, 60),
        AccentDark = Color3.fromRGB(200, 35, 35),
        Text = Color3.fromRGB(255, 242, 242),
        Muted = Color3.fromRGB(200, 155, 155),
        Stroke = Color3.fromRGB(90, 38, 38),
        Danger = Color3.fromRGB(255, 80, 80),
        Success = Color3.fromRGB(90, 220, 140),
    },
    Indigo = {
        Background = Color3.fromRGB(13, 12, 32),
        Panel = Color3.fromRGB(20, 19, 48),
        Card = Color3.fromRGB(29, 27, 66),
        CardHover = Color3.fromRGB(39, 37, 88),
        Sidebar = Color3.fromRGB(16, 15, 40),
        Accent = Color3.fromRGB(130, 130, 255),
        AccentDark = Color3.fromRGB(95, 95, 235),
        Text = Color3.fromRGB(242, 242, 255),
        Muted = Color3.fromRGB(165, 165, 210),
        Stroke = Color3.fromRGB(55, 53, 115),
        Danger = Color3.fromRGB(255, 85, 105),
        Success = Color3.fromRGB(85, 225, 175),
    },
    Sky = {
        Background = Color3.fromRGB(8, 18, 28),
        Panel = Color3.fromRGB(13, 28, 42),
        Card = Color3.fromRGB(19, 40, 59),
        CardHover = Color3.fromRGB(26, 54, 78),
        Sidebar = Color3.fromRGB(10, 22, 34),
        Accent = Color3.fromRGB(90, 200, 255),
        AccentDark = Color3.fromRGB(50, 155, 235),
        Text = Color3.fromRGB(240, 250, 255),
        Muted = Color3.fromRGB(150, 190, 215),
        Stroke = Color3.fromRGB(36, 78, 108),
        Danger = Color3.fromRGB(255, 90, 90),
        Success = Color3.fromRGB(85, 225, 180),
    },
    Violet = {
        Background = Color3.fromRGB(20, 10, 32),
        Panel = Color3.fromRGB(31, 16, 48),
        Card = Color3.fromRGB(43, 23, 66),
        CardHover = Color3.fromRGB(57, 31, 86),
        Sidebar = Color3.fromRGB(24, 13, 39),
        Accent = Color3.fromRGB(190, 120, 255),
        AccentDark = Color3.fromRGB(150, 80, 235),
        Text = Color3.fromRGB(248, 242, 255),
        Muted = Color3.fromRGB(190, 165, 215),
        Stroke = Color3.fromRGB(78, 48, 115),
        Danger = Color3.fromRGB(255, 85, 110),
        Success = Color3.fromRGB(95, 225, 170),
    },
    Amber = {
        Background = Color3.fromRGB(24, 17, 7),
        Panel = Color3.fromRGB(36, 26, 11),
        Card = Color3.fromRGB(50, 37, 16),
        CardHover = Color3.fromRGB(66, 49, 22),
        Sidebar = Color3.fromRGB(29, 21, 9),
        Accent = Color3.fromRGB(255, 180, 60),
        AccentDark = Color3.fromRGB(235, 140, 30),
        Text = Color3.fromRGB(255, 248, 235),
        Muted = Color3.fromRGB(210, 185, 145),
        Stroke = Color3.fromRGB(95, 70, 32),
        Danger = Color3.fromRGB(255, 90, 80),
        Success = Color3.fromRGB(110, 225, 140),
    },
    Emerald = {
        Background = Color3.fromRGB(7, 22, 18),
        Panel = Color3.fromRGB(11, 34, 28),
        Card = Color3.fromRGB(16, 48, 39),
        CardHover = Color3.fromRGB(22, 64, 52),
        Sidebar = Color3.fromRGB(9, 27, 22),
        Accent = Color3.fromRGB(60, 230, 170),
        AccentDark = Color3.fromRGB(30, 190, 135),
        Text = Color3.fromRGB(238, 255, 248),
        Muted = Color3.fromRGB(150, 205, 190),
        Stroke = Color3.fromRGB(30, 95, 78),
        Danger = Color3.fromRGB(255, 90, 90),
        Success = Color3.fromRGB(80, 235, 170),
    },
    MonokaiPro = {
        Background = Color3.fromRGB(45, 42, 46),
        Panel = Color3.fromRGB(54, 50, 55),
        Card = Color3.fromRGB(64, 59, 65),
        CardHover = Color3.fromRGB(76, 70, 78),
        Sidebar = Color3.fromRGB(49, 46, 50),
        Accent = Color3.fromRGB(255, 216, 102),
        AccentDark = Color3.fromRGB(255, 97, 136),
        Text = Color3.fromRGB(252, 252, 250),
        Muted = Color3.fromRGB(190, 185, 190),
        Stroke = Color3.fromRGB(95, 90, 96),
        Danger = Color3.fromRGB(255, 97, 136),
        Success = Color3.fromRGB(169, 220, 118),
    },
    CottonCandy = {
        Background = Color3.fromRGB(255, 240, 248),
        Panel = Color3.fromRGB(255, 255, 255),
        Card = Color3.fromRGB(255, 228, 242),
        CardHover = Color3.fromRGB(255, 214, 235),
        Sidebar = Color3.fromRGB(255, 234, 246),
        Accent = Color3.fromRGB(255, 110, 190),
        AccentDark = Color3.fromRGB(120, 190, 255),
        Text = Color3.fromRGB(70, 35, 60),
        Muted = Color3.fromRGB(160, 115, 145),
        Stroke = Color3.fromRGB(245, 195, 225),
        Danger = Color3.fromRGB(230, 60, 90),
        Success = Color3.fromRGB(50, 185, 130),
    },
    Mellowsi = {
        Background = Color3.fromRGB(26, 24, 20),
        Panel = Color3.fromRGB(38, 35, 29),
        Card = Color3.fromRGB(52, 48, 40),
        CardHover = Color3.fromRGB(68, 62, 52),
        Sidebar = Color3.fromRGB(31, 29, 24),
        Accent = Color3.fromRGB(240, 210, 150),
        AccentDark = Color3.fromRGB(205, 170, 105),
        Text = Color3.fromRGB(252, 248, 238),
        Muted = Color3.fromRGB(195, 185, 165),
        Stroke = Color3.fromRGB(95, 88, 72),
        Danger = Color3.fromRGB(255, 100, 90),
        Success = Color3.fromRGB(140, 220, 150),
    },
    Rainbow = {
        Background = Color3.fromRGB(14, 14, 22),
        Panel = Color3.fromRGB(21, 21, 33),
        Card = Color3.fromRGB(30, 30, 46),
        CardHover = Color3.fromRGB(41, 41, 60),
        Sidebar = Color3.fromRGB(17, 17, 27),
        Accent = Color3.fromRGB(255, 120, 200),
        AccentDark = Color3.fromRGB(90, 200, 255),
        Text = Color3.fromRGB(248, 248, 255),
        Muted = Color3.fromRGB(170, 170, 200),
        Stroke = Color3.fromRGB(70, 60, 110),
        Danger = Color3.fromRGB(255, 85, 95),
        Success = Color3.fromRGB(90, 235, 160),
    },
}
ThorUI.CurrentTheme = 'ThorHub'
ThorUI._themeCallbacks = {}
ThorUI._windows = {}

function ThorUI:AddTheme(themeOpts)
    if not themeOpts or not themeOpts.Name then
        return
    end
    local base = {}
    for k, v in pairs(ThorUI.Themes.ThorHub) do
        base[k] = v
    end
    -- WindUI-style keys
    if themeOpts.Accent then
        base.Accent = themeOpts.Accent
    end
    if themeOpts.Background then
        base.Background = themeOpts.Background
        base.Panel = themeOpts.Background
    end
    if themeOpts.Outline then
        base.Stroke = themeOpts.Outline
    end
    if themeOpts.Text then
        base.Text = themeOpts.Text
    end
    if themeOpts.Placeholder then
        base.Muted = themeOpts.Placeholder
    end
    if themeOpts.Button then
        base.Card = themeOpts.Button
        base.CardHover = themeOpts.Button
    end
    if themeOpts.Icon then
        base.Muted = themeOpts.Icon
    end
    for k, v in pairs(themeOpts) do
        if base[k] ~= nil and typeof(v) == 'Color3' then
            base[k] = v
        end
    end
    ThorUI.Themes[themeOpts.Name] = base
    return base
end

function ThorUI:GetCurrentTheme()
    return ThorUI.CurrentTheme
end
function ThorUI:GetThemes()
    local names = {}
    for name in pairs(ThorUI.Themes) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end
function ThorUI:OnThemeChange(fn)
    table.insert(ThorUI._themeCallbacks, fn)
end

function ThorUI:SetTheme(name)
    local newTheme = ThorUI.Themes[name]
    if not newTheme then
        warn('[ThorUI] Theme not found: ' .. tostring(name))
        return false
    end
    local oldTheme = ThorUI.Theme
    -- recolor live windows by swapping exact theme colors
    local swap = {}
    for key, oldColor in pairs(oldTheme) do
        if newTheme[key] and oldColor ~= newTheme[key] then
            swap[oldColor] = newTheme[key]
        end
    end
    local function recolor(root)
        if not root then
            return
        end
        local all = root:GetDescendants()
        table.insert(all, root)
        for _, obj in ipairs(all) do
            for _, prop in ipairs({ 'BackgroundColor3', 'TextColor3', 'ImageColor3', 'Color', 'ScrollBarImageColor3' }) do
                local ok, val = pcall(function()
                    return obj[prop]
                end)
                if ok and typeof(val) == 'Color3' and swap[val] then
                    pcall(function()
                        obj[prop] = swap[val]
                    end)
                end
            end
        end
    end
    for _, win in ipairs(ThorUI._windows) do
        recolor(win.Gui)
    end
    ThorUI.Theme = newTheme
    Theme = newTheme
    ThorUI.CurrentTheme = name
    for _, fn in ipairs(ThorUI._themeCallbacks) do
        task.spawn(fn, name)
    end
    return true
end

function ThorUI:Gradient(stops, opts)
    opts = opts or {}
    local keypoints = {}
    for pos, stop in pairs(stops or {}) do
        table.insert(keypoints, ColorSequenceKeypoint.new(tonumber(pos) / 100, stop.Color))
    end
    table.sort(keypoints, function(a, b)
        return a.Time < b.Time
    end)
    if #keypoints == 0 then
        keypoints = { ColorSequenceKeypoint.new(0, Theme.Accent), ColorSequenceKeypoint.new(1, Theme.AccentDark) }
    end
    return { Color = ColorSequence.new(keypoints), Rotation = opts.Rotation or 0 }
end

local FONT = Enum.Font.Gotham
local FONT_BOLD = Enum.Font.GothamBold
local FONT_MONO = Enum.Font.Code

-- Extra WindUI-compatible top-level API
ThorUI._parent = nil
ThorUI._notificationLower = false
ThorUI._acrylic = true
function ThorUI:SetFont(font)
    if typeof(font) == 'EnumItem' then
        FONT = font
        FONT_BOLD = font
    end
    for _, win in ipairs(ThorUI._windows) do
        if win.Gui then
            for _, obj in ipairs(win.Gui:GetDescendants()) do
                if obj:IsA('TextLabel') or obj:IsA('TextButton') or obj:IsA('TextBox') then
                    pcall(function()
                        obj.Font = FONT
                    end)
                end
            end
        end
    end
end
function ThorUI:SetParent(parent)
    ThorUI._parent = parent
end
function ThorUI:SetNotificationLower(lower)
    ThorUI._notificationLower = lower == true
    if notifyHolder then
        notifyHolder.AnchorPoint = ThorUI._notificationLower and Vector2.new(1, 1) or Vector2.new(1, 0)
        notifyHolder.Position = ThorUI._notificationLower and UDim2.new(1, -16, 1, -16) or UDim2.new(1, -16, 0, 16)
    end
end
function ThorUI:ToggleAcrylic(enabled)
    if enabled == nil then
        ThorUI._acrylic = not ThorUI._acrylic
    else
        ThorUI._acrylic = enabled == true
    end
    for _, win in ipairs(ThorUI._windows) do
        if win.Frame then
            win.Frame.BackgroundTransparency = ThorUI._acrylic and 0.08 or 0
        end
    end
    if ThorUI.Acrylic then
        if ThorUI._acrylic then
            ThorUI.Acrylic.Enable()
        else
            ThorUI.Acrylic.Disable()
        end
    end
    return ThorUI._acrylic
end
function ThorUI:GetTransparency()
    return ThorUI.TransparencyValue
end
function ThorUI:GetWindowSize()
    local win = ThorUI._windows[#ThorUI._windows]
    if win and win.Frame then
        return win.Frame.AbsoluteSize
    end
    return Vector2.new(0, 0)
end
function ThorUI.GenerateGUID()
    return HttpService:GenerateGUID(false)
end

-- Localization
ThorUI._localization = { Enabled = false, Prefix = 'loc:', DefaultLanguage = 'en', Language = nil, Translations = {} }
function ThorUI:Localization(opts)
    for k, v in pairs(opts or {}) do
        ThorUI._localization[k] = v
    end
end
function ThorUI:SetLanguage(lang)
    ThorUI._localization.Language = lang
end
local function localize(text)
    local loc = ThorUI._localization
    if not loc.Enabled or type(text) ~= 'string' then
        return text
    end
    if string.sub(text, 1, #loc.Prefix) ~= loc.Prefix then
        return text
    end
    local key = string.sub(text, #loc.Prefix + 1)
    local lang = loc.Language or loc.DefaultLanguage
    local tableForLang = loc.Translations[lang] or loc.Translations[loc.DefaultLanguage] or {}
    return tableForLang[key] or key
end
ThorUI.Localize = localize

-- Icon names (lucide/geist/craft/solar style) mapped to glyphs; rbxassetid passes through
local ICON_GLYPHS = {
    bird = '🐦',
    settings = '⚙',
    home = '⌂',
    user = '👤',
    users = '👥',
    eye = '👁',
    terminal = '›_',
    ['layout-grid'] = '▦',
    warehouse = '⌂',
    ['locate-fixed'] = '◎',
    ['badge-info'] = 'ⓘ',
    ['refresh-ccw'] = '↻',
    ['log-out'] = '⇥',
    save = '💾',
    folder = '📁',
    x = '✕',
    moon = '☾',
    sun = '☀',
    github = '🐙',
    info = 'ⓘ',
    warning = '⚠',
    ['arrow-right'] = '→',
    check = '✓',
    lock = '🔒',
    unlock = '🔓',
    key = '🔑',
    search = '⌕',
    star = '★',
    heart = '♥',
    zap = '⚡',
    hammer = '🔨',
    shield = '🛡',
    sword = '⚔',
    target = '◎',
    box = '▣',
    smile = '☺',
    droplet = '💧',
    wind = '≋',
    ['door-open'] = '🚪',
    plus = '+',
    minus = '—',
    trash = '🗑',
    copy = '⧉',
    download = '⬇',
    upload = '⬆',
    play = '▶',
    pause = '❚❚',
    bell = '🔔',
    clock = '◷',
    calendar = '▦',
    image = '🖼',
    video = '🎬',
    music = '♪',
    gamepad = '🎮',
    crosshair = '⌖',
    flame = '🔥',
    crown = '♛',
    gem = '◆',
    coins = '●',
    axe = '🪓',
    backpack = '🎒',
    battery = '🔋',
    book = '📖',
    bookmark = '🔖',
    bug = '🐛',
    camera = '📷',
    chart = '📊',
    chat = '💬',
    check2 = '✔',
    circle = '○',
    cloud = '☁',
    compass = '🧭',
    cpu = '▣',
    database = '🗄',
    diamond = '◆',
    dice = '🎲',
    edit = '✎',
    eyeoff = '◌',
    file = '📄',
    filter = '⧩',
    flag = '⚑',
    folderopen = '📂',
    gift = '🎁',
    globe = '🌐',
    headphones = '🎧',
    help = '?',
    history = '↺',
    inbox = '📥',
    layers = '⧉',
    link = '🔗',
    list = '☰',
    map = '🗺',
    medal = '🏅',
    menu = '☰',
    message = '💬',
    mic = '🎤',
    monitor = '🖥',
    mouse = '🖱',
    move = '✥',
    package = '📦',
    paint = '🎨',
    palette = '🎨',
    phone = '📱',
    pin = '📌',
    printer = '🖨',
    rocket = '🚀',
    ruler = '📏',
    scissors = '✂',
    send = '➤',
    server = '🖧',
    settings2 = '⚙',
    share = '↗',
    shuffle = '⇄',
    sliders = '☰',
    sparkles = '✨',
    speaker = '🔊',
    square = '□',
    tag = '🏷',
    thermometer = '🌡',
    thumbsup = '👍',
    ticket = '🎟',
    timer = '⏱',
    tool = '🛠',
    trophy = '🏆',
    truck = '🚚',
    umbrella = '☂',
    userplus = '👤',
    volume = '🔊',
    wallet = '👛',
    wifi = '📶',
    wrench = '🔧',
}
local function resolveIcon(icon)
    if type(icon) ~= 'string' then
        return icon
    end
    if string.find(icon, 'rbxassetid://', 1, true) then
        return icon
    end
    local name = icon
    for _, prefix in ipairs({ 'lucide:', 'geist:', 'craft:', 'solar:' }) do
        if string.sub(name, 1, #prefix) == prefix then
            name = string.sub(name, #prefix + 1)
            break
        end
    end
    name = string.gsub(name, '%-bold$', ''):gsub('%-stroke$', '')
    return ICON_GLYPHS[name] or icon
end
ThorUI.ResolveIcon = resolveIcon

local function tween(obj, time, props)
    local t =
        TweenService:Create(obj, TweenInfo.new(time or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function create(className, props, children)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do
        if k ~= 'Parent' then
            obj[k] = v
        end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = obj
    end
    if props and props.Parent then
        obj.Parent = props.Parent
    end
    return obj
end

local function corner(radius)
    return create('UICorner', { CornerRadius = UDim.new(0, radius or 10) })
end

local function stroke(color, transparency, thickness)
    return create('UIStroke', {
        Color = color or Theme.Stroke,
        Transparency = transparency or 0.35,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function padding(l, r, t, b)
    return create('UIPadding', {
        PaddingLeft = UDim.new(0, l or 0),
        PaddingRight = UDim.new(0, r or 0),
        PaddingTop = UDim.new(0, t or 0),
        PaddingBottom = UDim.new(0, b or 0),
    })
end

local function label(text, size, color, bold, align)
    return create('TextLabel', {
        BackgroundTransparency = 1,
        Text = localize(text) or '',
        TextSize = size or 14,
        TextColor3 = color or Theme.Text,
        Font = bold and FONT_BOLD or FONT,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        RichText = true,
    })
end

-- Ukur tinggi teks terbungkus secara deterministik (tanpa mengandalkan
-- AutomaticSize, yang di sebagian executor/mobile menghasilkan tinggi 0
-- untuk Frame tanpa layout sehingga konten tab tampak kosong).
local function measureTextHeight(text, textSize, font, width)
    text = tostring(text or '')
    if text == '' then
        return 0
    end
    width = math.max(width or 200, 40)
    local ok, size = pcall(function()
        return TextService:GetTextSize(text, textSize or 13, font or FONT, Vector2.new(width, 10000))
    end)
    if ok and size and size.Y and size.Y > 0 then
        return math.ceil(size.Y)
    end
    local charsPerLine = math.max(math.floor(width / ((textSize or 13) * 0.52)), 8)
    local lines = 0
    for line in string.gmatch(text .. '\n', '(.-)\n') do
        lines += math.max(1, math.ceil(#line / charsPerLine))
    end
    return lines * math.ceil((textSize or 13) * 1.35)
end

local function safeCallback(fn, ...)
    if type(fn) ~= 'function' then
        return
    end
    local args = { ... }
    local ok, err = pcall(function()
        fn(table.unpack(args))
    end)
    if not ok then
        warn('[ThorUI] Callback error: ' .. tostring(err))
    end
end

local function getGuiParent()
    if ThorUI._parent then
        return ThorUI._parent
    end
    local ok, gui = pcall(function()
        if type(gethui) == 'function' then
            local hui = gethui()
            if hui then
                return hui
            end
        end
        return game:GetService('CoreGui')
    end)
    if ok and gui then
        return gui
    end
    return LocalPlayer:WaitForChild('PlayerGui')
end

local function getGenEnv()
    if type(getgenv) == 'function' then
        local ok, env = pcall(getgenv)
        if ok and type(env) == 'table' then
            return env
        end
    end
    return nil
end

-- Destroy previous instance on re-execute
do
    local env = getGenEnv()
    if env and env.ThorUIInstance then
        pcall(function()
            env.ThorUIInstance:Destroy()
        end)
        env.ThorUIInstance = nil
    end
end

-- Service key lewat HTTP generik: URL template dengan {key} dan {id}
local function httpVerify(urlTemplate, key, id)
    if not urlTemplate then
        return false, 'URL service belum diisi.'
    end
    local url = string.gsub(urlTemplate, '{key}', HttpService:UrlEncode(key or ''))
    url = string.gsub(url, '{id}', HttpService:UrlEncode(tostring(id or '')))
    local ok, response = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok then
        return false, 'Gagal menghubungi service.'
    end
    local lower = string.lower(tostring(response))
    if
        string.find(lower, 'true', 1, true)
        or string.find(lower, '"valid":true', 1, true)
        or string.find(lower, 'success', 1, true)
    then
        return true, 'Key valid!'
    end
    return false, 'Key tidak valid menurut service.'
end
local function makeHttpService(name, icon, verifyUrl, copyUrl)
    return {
        Name = name,
        Icon = icon,
        Args = { 'Id', 'VerifyUrl', 'CopyUrl' },
        New = function(id, verify, copy)
            return {
                Verify = function(key)
                    return httpVerify(verify or verifyUrl, key, id)
                end,
                Copy = function()
                    local url = copy or copyUrl
                    if url and setclipboard then
                        pcall(setclipboard, string.gsub(url, '{id}', tostring(id or '')))
                    end
                end,
            }
        end,
    }
end
ThorUI.Services.platoboost = makeHttpService('Platoboost', 'key')
ThorUI.Services.pandadevelopment = makeHttpService('PandaDevelopment', 'key')
ThorUI.Services.luarmor = makeHttpService('Luarmor', 'shield')
ThorUI.Services.junkiedevelopment = makeHttpService('JunkieDevelopment', 'key')
ThorUI.HttpVerify = httpVerify

----------------------------------------------------------------------
-- Fase 1: modul inti (Creator, DynamicShape, Highlighter, Acrylic)
----------------------------------------------------------------------
local Creator = {}
ThorUI.Creator = Creator
function Creator.New(className, props, children)
    local obj = Instance.new(className)
    for key, value in pairs(props or {}) do
        if key ~= 'Parent' and key ~= 'Events' then
            local ok = pcall(function()
                obj[key] = value
            end)
            if not ok then
                warn('[ThorUI] Creator gagal set ' .. tostring(key))
            end
        end
    end
    for _, child in ipairs(children or {}) do
        if typeof(child) == 'Instance' then
            child.Parent = obj
        end
    end
    if props and props.Events then
        for eventName, handler in pairs(props.Events) do
            local ok, event = pcall(function()
                return obj[eventName]
            end)
            if ok and event then
                event:Connect(handler)
            end
        end
    end
    if props and props.Parent then
        obj.Parent = props.Parent
    end
    return obj
end
function Creator.Corner(parent, radius)
    return Creator.New('UICorner', { CornerRadius = UDim.new(0, radius or 10), Parent = parent })
end
function Creator.Stroke(parent, color, transparency, thickness)
    return Creator.New('UIStroke', {
        Color = color or Theme.Stroke,
        Transparency = transparency or 0.35,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
end
function Creator.Padding(parent, left, right, top, bottom)
    return Creator.New('UIPadding', {
        PaddingLeft = UDim.new(0, left or 0),
        PaddingRight = UDim.new(0, right or 0),
        PaddingTop = UDim.new(0, top or 0),
        PaddingBottom = UDim.new(0, bottom or 0),
        Parent = parent,
    })
end
function Creator.List(parent, padding, horizontal)
    return Creator.New('UIListLayout', {
        Padding = UDim.new(0, padding or 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
        Parent = parent,
    })
end
function Creator.Tween(obj, duration, props, style, direction)
    local info = TweenInfo.new(duration or 0.2, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    tw:Play()
    return tw
end
function Creator.Shadow(parent, radius, transparency)
    local shadow = Creator.New('ImageLabel', {
        Name = 'ThorShadow',
        BackgroundTransparency = 1,
        Image = 'rbxassetid://5554236805',
        ImageColor3 = Color3.fromRGB(0, 0, 0),
        ImageTransparency = transparency or 0.55,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 4),
        Size = UDim2.new(1, (radius or 24) * 2, 1, (radius or 24) * 2),
        ZIndex = -1,
        Parent = parent,
    })
    return shadow
end

local DynamicShape = {}
ThorUI.DynamicShape = DynamicShape
function DynamicShape.Apply(frame, radius)
    Creator.Corner(frame, radius or 12)
    Creator.Stroke(frame, Theme.Stroke, 0.4, 1)
    local gradient = Creator.New('UIGradient', {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.CardHover),
            ColorSequenceKeypoint.new(1, Theme.Card),
        }),
        Rotation = 90,
        Parent = frame,
    })
    return gradient
end
function DynamicShape.Hover(frame, scale)
    local baseSize = frame.Size
    frame.MouseEnter:Connect(function()
        Creator.Tween(frame, 0.16, { BackgroundColor3 = Theme.CardHover })
    end)
    frame.MouseLeave:Connect(function()
        Creator.Tween(frame, 0.16, { BackgroundColor3 = Theme.Card })
    end)
    return baseSize, scale
end
function DynamicShape.Pulse(frame, color)
    local strokeObj = frame:FindFirstChildOfClass('UIStroke') or Creator.Stroke(frame, color or Theme.Accent, 0, 2)
    strokeObj.Color = color or Theme.Accent
    Creator.Tween(strokeObj, 0.35, { Transparency = 0.85, Thickness = 4 })
    task.delay(0.4, function()
        if strokeObj.Parent then
            Creator.Tween(strokeObj, 0.3, { Transparency = 0.4, Thickness = 1 })
        end
    end)
end

local Highlighter = {}
ThorUI.Highlighter = Highlighter
local LUA_KEYWORDS = {
    ['local'] = true,
    ['function'] = true,
    ['end'] = true,
    ['if'] = true,
    ['then'] = true,
    ['else'] = true,
    ['elseif'] = true,
    ['for'] = true,
    ['while'] = true,
    ['do'] = true,
    ['return'] = true,
    ['break'] = true,
    ['repeat'] = true,
    ['until'] = true,
    ['in'] = true,
    ['and'] = true,
    ['or'] = true,
    ['not'] = true,
    ['nil'] = true,
    ['true'] = true,
    ['false'] = true,
}
local function richEscape(text)
    return (string.gsub(text, '[&<>]', { ['&'] = '&amp;', ['<'] = '&lt;', ['>'] = '&gt;' }))
end
function Highlighter.Highlight(code)
    local out = {}
    local pos = 1
    while pos <= #code do
        local rest = string.sub(code, pos)
        local comment = string.match(rest, '^%-%-[^\n]*')
        local str = string.match(rest, '^"[^"]*"') or string.match(rest, "^'[^']*'")
        local num = string.match(rest, '^%d+%.?%d*')
        local word = string.match(rest, '^[%a_][%w_]*')
        if comment then
            table.insert(out, '<font color="#7a7a8c">' .. richEscape(comment) .. '</font>')
            pos += #comment
        elseif str then
            table.insert(out, '<font color="#a9dc76">' .. richEscape(str) .. '</font>')
            pos += #str
        elseif num then
            table.insert(out, '<font color="#ff9e64">' .. num .. '</font>')
            pos += #num
        elseif word then
            if LUA_KEYWORDS[word] then
                table.insert(out, '<font color="#ffd700"><b>' .. word .. '</b></font>')
            else
                table.insert(out, richEscape(word))
            end
            pos += #word
        else
            table.insert(out, richEscape(string.sub(code, pos, pos)))
            pos += 1
        end
    end
    return table.concat(out)
end

local Acrylic = { Enabled = false, Blur = nil }
ThorUI.Acrylic = Acrylic
function Acrylic.Enable(size)
    local lighting = game:GetService('Lighting')
    if not Acrylic.Blur then
        Acrylic.Blur = Instance.new('BlurEffect')
        Acrylic.Blur.Name = 'ThorUIAcrylic'
        Acrylic.Blur.Parent = lighting
    end
    Acrylic.Blur.Size = size or 14
    Acrylic.Blur.Enabled = true
    Acrylic.Enabled = true
    ThorUI._acrylic = true
    return true
end
function Acrylic.Disable()
    if Acrylic.Blur then
        Acrylic.Blur.Enabled = false
    end
    Acrylic.Enabled = false
    ThorUI._acrylic = false
end
function Acrylic.Toggle(size)
    if Acrylic.Enabled then
        Acrylic.Disable()
    else
        Acrylic.Enable(size)
    end
    return Acrylic.Enabled
end

----------------------------------------------------------------------
-- Notifications
----------------------------------------------------------------------
local notifyGui, notifyHolder
local function ensureNotifyGui()
    if notifyGui and notifyGui.Parent then
        return
    end
    notifyGui = create('ScreenGui', {
        Name = 'ThorHubNotify',
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 1000,
        Parent = getGuiParent(),
    })
    if syn and syn.protect_gui then
        pcall(syn.protect_gui, notifyGui)
    end
    notifyHolder = create('Frame', {
        Name = 'Holder',
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 320, 0, 400),
        Parent = notifyGui,
    }, {
        create('UIListLayout', {
            Padding = UDim.new(0, 8),
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
end

function ThorUI:Notify(opts)
    opts = opts or {}
    ensureNotifyGui()
    local duration = opts.Duration or 4
    local card = create('Frame', {
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.05,
        Size = UDim2.new(0, 320, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 340, 0, 0),
        Parent = notifyHolder,
    }, { corner(12), stroke(Theme.Accent, 0.45, 1), padding(14, 14, 12, 12) })
    local bar = create('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 3, 1, -20),
        Position = UDim2.new(0, -6, 0, 10),
        Parent = card,
    }, { corner(2) })
    local title = label(
        (opts.Icon and (resolveIcon(opts.Icon) .. '  ') or '⚡  ') .. (opts.Title or 'ThorHub'),
        15,
        Theme.Accent,
        true
    )
    title.Size = UDim2.new(1, 0, 0, 20)
    title.Parent = card
    if opts.Content or opts.Description then
        local body = label(opts.Content or opts.Description, 13, Theme.Muted)
        body.Size = UDim2.new(1, 0, 0, 0)
        body.AutomaticSize = Enum.AutomaticSize.Y
        body.TextWrapped = true
        body.TextYAlignment = Enum.TextYAlignment.Top
        body.Position = UDim2.new(0, 0, 0, 22)
        body.Parent = card
    end
    tween(card, 0.3, { Position = UDim2.new(0, 0, 0, 0) })
    -- progress bar + tombol aksi
    local progressTrack = create('Frame', {
        BackgroundColor3 = Theme.CardHover,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 8),
        Size = UDim2.new(1, 0, 0, 3),
        Parent = card,
    }, { corner(2) })
    local progressFill = create('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = progressTrack,
    }, { corner(2) })
    tween(progressFill, duration, { Size = UDim2.new(0, 0, 1, 0) })
    local closed = false
    local function closeNotify()
        if closed or not card.Parent then
            return
        end
        closed = true
        tween(card, 0.3, { Position = UDim2.new(0, 340, 0, 0), BackgroundTransparency = 1 })
        task.delay(0.32, function()
            if card.Parent then
                card:Destroy()
            end
        end)
    end
    if opts.Buttons and #opts.Buttons > 0 then
        local row = create('Frame', {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, 58),
            Size = UDim2.new(1, 0, 0, 32),
            Parent = card,
        }, {
            create('UIListLayout', {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        for i, b in ipairs(opts.Buttons) do
            local primary = b.Variant == 'Primary'
            local btn = create('TextButton', {
                BackgroundColor3 = primary and Theme.Accent or Theme.Card,
                Text = b.Title or 'OK',
                TextSize = 13,
                Font = FONT_BOLD,
                AutoButtonColor = false,
                TextColor3 = primary and Color3.fromRGB(10, 10, 5) or Theme.Text,
                LayoutOrder = i,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, 32),
                Parent = row,
            }, { corner(9), padding(14, 14, 0, 0) })
            btn.MouseButton1Click:Connect(function()
                closeNotify()
                safeCallback(b.Callback)
            end)
        end
    end
    card.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            closeNotify()
        end
    end)
    task.delay(duration, closeNotify)
    return { Frame = card, Close = closeNotify }
end

----------------------------------------------------------------------
-- Popup / Dialog (modal)
----------------------------------------------------------------------
local function showModal(opts, parentGui)
    opts = opts or {}
    local gui = parentGui
    local ownGui = false
    if not gui then
        gui = create('ScreenGui', {
            Name = 'ThorHubPopup',
            ResetOnSpawn = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            DisplayOrder = 1001,
            Parent = getGuiParent(),
        })
        ownGui = true
    end
    local dim = create('Frame', {
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.45,
        Size = UDim2.new(1, 0, 1, 0),
        Visible = not opts._deferred,
        Parent = gui,
    })
    local card = create('Frame', {
        BackgroundColor3 = Theme.Panel,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 20),
        Size = UDim2.new(0, 380, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = dim,
    }, { corner(14), stroke(Theme.Accent, 0.5, 1), padding(20, 20, 18, 18) })
    local iconLbl = label(resolveIcon(opts.Icon) or '⚡', 26, Theme.Accent, true, Enum.TextXAlignment.Center)
    iconLbl.Size = UDim2.new(1, 0, 0, 34)
    iconLbl.Parent = card
    local titleLbl = label(opts.Title or 'ThorHub', 18, Theme.Text, true, Enum.TextXAlignment.Center)
    titleLbl.Position = UDim2.new(0, 0, 0, 38)
    titleLbl.Size = UDim2.new(1, 0, 0, 24)
    titleLbl.Parent = card
    local contentLbl = label(opts.Content or opts.Description or '', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
    contentLbl.Position = UDim2.new(0, 0, 0, 66)
    contentLbl.Size = UDim2.new(1, 0, 0, 0)
    contentLbl.AutomaticSize = Enum.AutomaticSize.Y
    contentLbl.TextWrapped = true
    contentLbl.TextYAlignment = Enum.TextYAlignment.Top
    contentLbl.Parent = card
    local buttons = opts.Buttons or { { Title = 'OK', Variant = 'Primary' } }
    local btnRow = create('Frame', {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 110),
        Size = UDim2.new(1, 0, 0, 38),
        Parent = card,
    }, {
        create('UIListLayout', {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    task.defer(function()
        btnRow.Position = UDim2.new(0, 0, 0, 74 + contentLbl.AbsoluteSize.Y)
    end)
    local dialog = { Frame = dim }
    function dialog:Close()
        tween(dim, 0.2, { BackgroundTransparency = 1 })
        task.delay(0.22, function()
            dim:Destroy()
            if ownGui then
                gui:Destroy()
            end
        end)
    end
    function dialog:Show()
        dim.Visible = true
    end
    for i, b in ipairs(buttons) do
        local primary = (b.Variant == 'Primary')
        local btn = create('TextButton', {
            BackgroundColor3 = primary and Theme.Accent or Theme.Card,
            Text = (b.Icon and (resolveIcon(b.Icon) .. ' ') or '') .. (b.Title or 'OK'),
            TextSize = 14,
            Font = FONT_BOLD,
            AutoButtonColor = false,
            TextColor3 = primary and Color3.fromRGB(10, 10, 5) or Theme.Text,
            LayoutOrder = i,
            Size = UDim2.new(0, math.max(110, 340 / #buttons - 8), 0, 38),
            Parent = btnRow,
        }, { corner(10), stroke(Theme.Stroke, 0.4, 1) })
        btn.MouseButton1Click:Connect(function()
            dialog:Close()
            safeCallback(b.Callback)
        end)
    end
    tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0.5, 0) })
    return dialog
end

function ThorUI:Popup(opts)
    return showModal(opts, nil)
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
function ThorUI:CreateWindow(opts)
    opts = opts or {}
    if opts.Theme and ThorUI.Themes[opts.Theme] then
        ThorUI:SetTheme(opts.Theme)
    end
    local Window = {
        Title = localize(opts.Title or 'ThorHub'),
        Author = opts.Author,
        Folder = opts.Folder or 'ThorHub',
        Tabs = {},
        Elements = {},
        Connections = {},
        FlagElements = {},
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightShift,
        Minimized = false,
        Open = true,
        _onOpen = {},
        _onClose = {},
        _onDestroy = {},
        _sidebarOrder = 0,
        _topbarButtons = {},
        _scrollBarEnabled = opts.ScrollBarEnabled ~= false,
    }
    table.insert(ThorUI._windows, Window)

    local camera = workspace.CurrentCamera
    local vp = camera and camera.ViewportSize or Vector2.new(900, 600)
    local function parseSize(size, fallback)
        if typeof(size) == 'UDim2' then
            return size.X.Offset + size.X.Scale * vp.X, size.Y.Offset + size.Y.Scale * vp.Y
        elseif typeof(size) == 'Vector2' then
            return size.X, size.Y
        elseif type(size) == 'table' then
            return size.X or size[1] or fallback.X, size.Y or size[2] or fallback.Y
        end
        return fallback.X, fallback.Y
    end
    local rawW, rawH = parseSize(opts.Size, Vector2.new(600, 440))
    local minSize = opts.MinSize or Vector2.new(380, 280)
    local maxSize = opts.MaxSize or Vector2.new(1100, 800)
    local width = math.clamp(rawW, math.min(minSize.X, vp.X - 16), math.min(maxSize.X, vp.X - 16))
    local height = math.clamp(rawH, math.min(minSize.Y, vp.Y - 16), math.min(maxSize.Y, vp.Y - 16))
    Window.Width, Window.Height = width, height
    local sidebarWidth = math.min(opts.SideBarWidth or 158, math.floor(width * 0.38))

    local gui = create('ScreenGui', {
        Name = 'ThorHubUI',
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 999,
        Parent = getGuiParent(),
    })
    if syn and syn.protect_gui then
        pcall(syn.protect_gui, gui)
    end
    if not gui.Parent then
        gui.Parent = LocalPlayer:WaitForChild('PlayerGui')
    end
    Window.Gui = gui
    local genEnv = getGenEnv()
    if genEnv then
        genEnv.ThorUIInstance = gui
    end

    local main = create('Frame', {
        Name = 'Main',
        BackgroundColor3 = Theme.Background,
        BackgroundTransparency = opts.Acrylic and 0.28 or (opts.Transparent and 0.12 or ThorUI.TransparencyValue or 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, width, 0, 0),
        ClipsDescendants = true,
        Parent = gui,
    }, { corner(14), stroke(Theme.Accent, opts.HasOutline == false and 1 or 0.55, 1) })
    Window.Main = main
    if opts.Background then
        local bgTransparency = opts.BackgroundImageTransparency or 0.42
        if type(opts.Background) == 'string' and string.sub(opts.Background, 1, 6) == 'video:' then
            local video = create('VideoFrame', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Video = string.sub(opts.Background, 7),
                Looped = true,
                Playing = true,
                Volume = 0,
                Parent = main,
            })
            pcall(function()
                video:Play()
            end)
        else
            create('ImageLabel', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Image = opts.Background,
                ImageTransparency = bgTransparency,
                ScaleType = Enum.ScaleType.Crop,
                Parent = main,
            })
        end
    end
    tween(main, 0.35, { Size = UDim2.new(0, width, 0, height) })

    -- gold gradient hairline at the very top
    create('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 2),
        Parent = main,
    }, {
        create('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.AccentDark),
                ColorSequenceKeypoint.new(0.5, Theme.Accent),
                ColorSequenceKeypoint.new(1, Theme.AccentDark),
            }),
        }),
    })

    -- Top bar
    local topbar = create('Frame', {
        Name = 'Topbar',
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 54),
        Parent = main,
    })
    local logo = create('Frame', {
        BackgroundColor3 = Theme.Accent,
        Position = UDim2.new(0, 14, 0, 11),
        Size = UDim2.new(0, 32, 0, 32),
        Parent = topbar,
    }, {
        corner(9),
        create('UIGradient', {
            Rotation = 45,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.Accent),
                ColorSequenceKeypoint.new(1, Theme.AccentDark),
            }),
        }),
    })
    if type(opts.Icon) == 'string' and string.find(opts.Icon, 'rbxassetid://', 1, true) then
        local logoImg = create('ImageLabel', {
            BackgroundTransparency = 1,
            Image = opts.Icon,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, opts.IconSize or 22, 0, opts.IconSize or 22),
            Parent = logo,
        })
        Window.LogoImage = logoImg
    else
        local logoText = label(
            resolveIcon(opts.Icon) or '⚡',
            opts.IconSize or 18,
            Color3.fromRGB(10, 10, 5),
            true,
            Enum.TextXAlignment.Center
        )
        logoText.Size = UDim2.new(1, 0, 1, 0)
        logoText.Parent = logo
    end

    local titleLbl = label(Window.Title, 17, Theme.Text, true)
    titleLbl.Position = UDim2.new(0, 56, 0, 8)
    titleLbl.Size = UDim2.new(1, -170, 0, 22)
    titleLbl.Parent = topbar
    local subLbl = label(opts.Author or 'Thor Labs  •  Wielder of Mjolnir', 12, Theme.Muted)
    subLbl.Position = UDim2.new(0, 56, 0, 30)
    subLbl.Size = UDim2.new(1, -170, 0, 16)
    subLbl.Parent = topbar
    Window.TitleLabel, Window.AuthorLabel, Window.Topbar = titleLbl, subLbl, topbar
    local tagHolder = create('Frame', {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 220, 0, 9),
        Size = UDim2.new(0, 220, 0, 20),
        Parent = topbar,
    }, {
        create('UIListLayout', {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    task.defer(function()
        tagHolder.Position = UDim2.new(0, 62 + titleLbl.TextBounds.X, 0, 9)
    end)
    Window._tagHolder = tagHolder
    local topbarBtnHolder = create('Frame', {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -86, 0, 13),
        Size = UDim2.new(0, 140, 0, 28),
        Parent = topbar,
    }, {
        create('UIListLayout', {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 5),
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    Window._topbarBtnHolder = topbarBtnHolder

    local function topButton(text, xOffset, color)
        local btn = create('TextButton', {
            BackgroundColor3 = Theme.Card,
            Text = text,
            TextSize = 15,
            TextColor3 = Theme.Muted,
            Font = FONT_BOLD,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, xOffset, 0, 13),
            Size = UDim2.new(0, 30, 0, 28),
            Parent = topbar,
        }, { corner(8), stroke(Theme.Stroke, 0.4, 1) })
        btn.MouseEnter:Connect(function()
            tween(btn, 0.15, { BackgroundColor3 = Theme.CardHover, TextColor3 = color or Theme.Accent })
        end)
        btn.MouseLeave:Connect(function()
            tween(btn, 0.15, { BackgroundColor3 = Theme.Card, TextColor3 = Theme.Muted })
        end)
        return btn
    end
    local closeBtn = topButton('✕', -12, Theme.Danger)
    local minBtn = topButton('—', -48)

    -- Body
    local body = create('Frame', {
        Name = 'Body',
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 54),
        Size = UDim2.new(1, 0, 1, -54),
        Parent = main,
    })

    local sidebar = create('Frame', {
        Name = 'Sidebar',
        BackgroundColor3 = Theme.Sidebar,
        BackgroundTransparency = (opts.Background or opts.Acrylic) and 0.35 or 0,
        Size = UDim2.new(0, sidebarWidth, 1, 0),
        Parent = body,
    })
    create('Frame', { -- sidebar divider
        BackgroundColor3 = Theme.Stroke,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 8),
        Size = UDim2.new(0, 1, 1, -16),
        Parent = sidebar,
    })

    -- Search
    local searchBox = create('Frame', {
        BackgroundColor3 = Theme.Card,
        Position = UDim2.new(0, 10, 0, 10),
        Size = UDim2.new(1, -20, 0, 32),
        Parent = sidebar,
    }, { corner(9), stroke(Theme.Stroke, 0.45, 1) })
    local search = create('TextBox', {
        BackgroundTransparency = 1,
        PlaceholderText = '⌕  Search...',
        PlaceholderColor3 = Theme.Muted,
        Text = '',
        TextSize = 13,
        TextColor3 = Theme.Text,
        Font = FONT,
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -20, 1, 0),
        Parent = searchBox,
    })
    Window.SearchBox = search
    searchBox.Visible = not opts.HideSearchBar

    local userHeight = (opts.User and opts.User.Enabled ~= false) and 56 or 0
    local tabList = create('ScrollingFrame', {
        Name = 'TabList',
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, opts.HideSearchBar and 10 or 52),
        Size = UDim2.new(1, -16, 1, -(opts.HideSearchBar and 54 or 96) - userHeight),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        Parent = sidebar,
    }, { create('UIListLayout', { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })

    local versionLbl = label('ThorUI v' .. ThorUI.Version, 11, Theme.Muted, false, Enum.TextXAlignment.Center)
    versionLbl.AnchorPoint = Vector2.new(0, 1)
    versionLbl.Position = UDim2.new(0, 0, 1, -8)
    versionLbl.Size = UDim2.new(1, 0, 0, 16)
    versionLbl.Parent = sidebar
    Window.Sidebar, Window.TabList = sidebar, tabList
    if opts.User and opts.User.Enabled ~= false then
        local anonymous = opts.User.Anonymous
        local profile = create('TextButton', {
            BackgroundColor3 = Theme.Card,
            Text = '',
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 8, 1, -30),
            Size = UDim2.new(1, -16, 0, 48),
            Parent = sidebar,
        }, { corner(10), stroke(Theme.Stroke, 0.45, 1) })
        if anonymous then
            local av = label('⚡', 18, Theme.Accent, true, Enum.TextXAlignment.Center)
            av.Position = UDim2.new(0, 6, 0, 8)
            av.Size = UDim2.new(0, 32, 0, 32)
            av.Parent = profile
        else
            local avatar = create('ImageLabel', {
                BackgroundColor3 = Theme.CardHover,
                Position = UDim2.new(0, 8, 0, 8),
                Size = UDim2.new(0, 32, 0, 32),
                Parent = profile,
            }, { corner(16) })
            task.spawn(function()
                local ok, thumb = pcall(function()
                    return Players:GetUserThumbnailAsync(
                        LocalPlayer.UserId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size100x100
                    )
                end)
                if ok and thumb then
                    avatar.Image = thumb
                end
            end)
        end
        local nameLbl2 = label(anonymous and 'Anonymous' or LocalPlayer.DisplayName, 13, Theme.Text, true)
        nameLbl2.Position = UDim2.new(0, 48, 0, 7)
        nameLbl2.Size = UDim2.new(1, -54, 0, 18)
        nameLbl2.Parent = profile
        local userLbl = label(anonymous and 'ThorHub User' or ('@' .. LocalPlayer.Name), 11, Theme.Muted)
        userLbl.Position = UDim2.new(0, 48, 0, 25)
        userLbl.Size = UDim2.new(1, -54, 0, 16)
        userLbl.Parent = profile
        profile.MouseButton1Click:Connect(function()
            safeCallback(opts.User.Callback)
        end)
        Window.UserProfile = profile
    end

    local content = create('Frame', {
        Name = 'Content',
        BackgroundTransparency = 1,
        Position = UDim2.new(0, sidebarWidth, 0, 0),
        Size = UDim2.new(1, -sidebarWidth, 1, 0),
        Parent = body,
    })

    -- Floating reopen button (hammer bolt) / OpenButton
    local openBtnOpts = opts.OpenButton or {}
    Window._openButton = {
        Enabled = openBtnOpts.Enabled ~= false,
        Draggable = openBtnOpts.Draggable ~= false,
        Title = openBtnOpts.Title,
        Icon = openBtnOpts.Icon or '⚡',
        CornerRadius = openBtnOpts.CornerRadius or 24,
        Color = openBtnOpts.Color or Theme.Accent,
    }
    local floatBtn = create('TextButton', {
        Name = 'ThorFloat',
        BackgroundColor3 = Window._openButton.Color,
        Text = Window._openButton.Title or resolveIcon(Window._openButton.Icon),
        TextSize = Window._openButton.Title and 14 or 22,
        TextColor3 = Color3.fromRGB(10, 10, 5),
        Font = FONT_BOLD,
        AutoButtonColor = false,
        Visible = false,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 14, 0.5, 0),
        Size = UDim2.new(0, Window._openButton.Title and 110 or 48, 0, 48),
        Parent = gui,
    }, { corner(Window._openButton.CornerRadius), stroke(Theme.AccentDark, 0.2, 2) })
    Window.OpenButtonInstance = floatBtn

    -- Dragging (mouse + touch)
    local function makeDraggable(handle, target)
        local dragging, dragStart, startPos = false, nil, nil
        handle.InputBegan:Connect(function(input)
            if
                input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
            then
                dragging, dragStart, startPos = true, input.Position, target.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        table.insert(
            Window.Connections,
            UserInputService.InputChanged:Connect(function(input)
                if
                    dragging
                    and (
                        input.UserInputType == Enum.UserInputType.MouseMovement
                        or input.UserInputType == Enum.UserInputType.Touch
                    )
                then
                    local delta = input.Position - dragStart
                    target.Position = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + delta.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + delta.Y
                    )
                end
            end)
        )
    end
    makeDraggable(topbar, main)
    if Window._openButton.Draggable then
        makeDraggable(floatBtn, floatBtn)
    end

    function Window:SetOpen(open)
        Window.Open = open
        main.Visible = open
        floatBtn.Visible = (not open) and Window._openButton.Enabled
        if open then
            tween(main, 0.25, { Size = UDim2.new(0, width, 0, Window.Minimized and 54 or height) })
            for _, fn in ipairs(Window._onOpen) do
                safeCallback(fn)
            end
        else
            for _, fn in ipairs(Window._onClose) do
                safeCallback(fn)
            end
        end
    end
    function Window:Open()
        Window:SetOpen(true)
    end
    function Window:Close()
        Window:SetOpen(false)
    end
    function Window:Toggle()
        Window:SetOpen(not Window.Open)
    end
    function Window:ToggleTransparency(transparency)
        if transparency ~= nil then
            ThorUI.TransparencyValue = transparency
        end
        if Window.Frame then
            Window.Frame.BackgroundTransparency = ThorUI.TransparencyValue
        end
        return ThorUI.TransparencyValue
    end
    function Window:OnOpen(fn)
        table.insert(Window._onOpen, fn)
    end
    function Window:OnClose(fn)
        table.insert(Window._onClose, fn)
    end
    function Window:OnDestroy(fn)
        table.insert(Window._onDestroy, fn)
    end
    function Window:SetTitle(title)
        Window.Title = localize(title)
        titleLbl.Text = Window.Title
        task.defer(function()
            tagHolder.Position = UDim2.new(0, 62 + titleLbl.TextBounds.X, 0, 9)
        end)
    end
    function Window:EditOpenButton(editOpts)
        editOpts = editOpts or {}
        for k, v in pairs(editOpts) do
            Window._openButton[k] = v
        end
        floatBtn.Text = Window._openButton.Title or resolveIcon(Window._openButton.Icon)
        floatBtn.TextSize = Window._openButton.Title and 14 or 22
        floatBtn.Size = UDim2.new(0, Window._openButton.Title and 110 or 48, 0, 48)
        if Window._openButton.Color then
            floatBtn.BackgroundColor3 = Window._openButton.Color
        end
        floatBtn.Visible = (not Window.Open) and Window._openButton.Enabled
    end
    function Window:Tag(tagOpts)
        tagOpts = tagOpts or {}
        local color = tagOpts.Color
        if type(color) == 'string' then
            color = Theme[color] or Theme.Accent
        end
        color = color or Theme.Accent
        local tag = create('TextLabel', {
            BackgroundColor3 = Theme.Card,
            Text = (tagOpts.Icon and (resolveIcon(tagOpts.Icon) .. ' ') or '') .. (tagOpts.Title or ''),
            TextSize = 11,
            TextColor3 = color,
            Font = FONT_BOLD,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, 20),
            LayoutOrder = #tagHolder:GetChildren(),
            Parent = tagHolder,
        }, { corner(tagOpts.Radius or 10), stroke(color, 0.4, 1), padding(8, 8, 0, 0) })
        local tagObj = { Frame = tag }
        function tagObj:Destroy()
            tag:Destroy()
        end
        function tagObj:SetTitle(t)
            tag.Text = t
        end
        return tagObj
    end
    function Window:Dialog(dialogOpts)
        local copy = {}
        for k, v in pairs(dialogOpts or {}) do
            copy[k] = v
        end
        copy._deferred = true
        return showModal(copy, gui)
    end
    function Window:Popup(popupOpts)
        return showModal(popupOpts, gui)
    end
    function Window:CreateTopbarButton(idOrOpts, icon, callback)
        local id, btnIcon, btnCallback
        if type(idOrOpts) == 'table' then
            id, btnIcon, btnCallback = idOrOpts.Id or idOrOpts.Title, idOrOpts.Icon, idOrOpts.Callback
        else
            id, btnIcon, btnCallback = idOrOpts, icon, callback
        end
        local btn = create('TextButton', {
            BackgroundColor3 = Theme.Card,
            Text = resolveIcon(btnIcon) or '⚡',
            TextSize = 15,
            TextColor3 = Theme.Muted,
            Font = FONT_BOLD,
            AutoButtonColor = false,
            Size = UDim2.new(0, 30, 0, 28),
            LayoutOrder = #Window._topbarButtons + 1,
            Parent = topbarBtnHolder,
        }, { corner(8), stroke(Theme.Stroke, 0.4, 1) })
        btn.MouseEnter:Connect(function()
            tween(btn, 0.15, { TextColor3 = Theme.Accent })
        end)
        btn.MouseLeave:Connect(function()
            tween(btn, 0.15, { TextColor3 = Theme.Muted })
        end)
        btn.MouseButton1Click:Connect(function()
            safeCallback(btnCallback)
        end)
        local obj = { Id = id, Button = btn }
        function obj:Destroy()
            btn:Destroy()
        end
        function obj:SetIcon(newIcon)
            btn.Text = resolveIcon(newIcon)
        end
        table.insert(Window._topbarButtons, obj)
        return obj
    end
    function Window:Minimize()
        Window.Minimized = not Window.Minimized
        body.Visible = not Window.Minimized
        tween(main, 0.25, { Size = UDim2.new(0, width, 0, Window.Minimized and 54 or height) })
    end
    function Window:Destroy()
        for _, fn in ipairs(Window._onDestroy) do
            safeCallback(fn)
        end
        for _, c in ipairs(Window.Connections) do
            pcall(function()
                c:Disconnect()
            end)
        end
        for i, w in ipairs(ThorUI._windows) do
            if w == Window then
                table.remove(ThorUI._windows, i)
                break
            end
        end
        gui:Destroy()
        local env = getGenEnv()
        if env and env.ThorUIInstance == gui then
            env.ThorUIInstance = nil
        end
    end
    function Window:SetToggleKey(key)
        if type(key) == 'string' then
            key = Enum.KeyCode[key]
        end
        Window.ToggleKey = key
    end
    if opts.Resizable then
        local handle = create('TextButton', {
            BackgroundTransparency = 1,
            Text = '◢',
            TextSize = 14,
            TextColor3 = Theme.Accent,
            Font = FONT_BOLD,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -2, 1, -2),
            Size = UDim2.new(0, 22, 0, 22),
            Parent = main,
        })
        local resizing, resizeStart, startW, startH = false, nil, width, height
        handle.InputBegan:Connect(function(input)
            if
                input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
            then
                resizing, resizeStart, startW, startH = true, input.Position, width, height
            end
        end)
        table.insert(
            Window.Connections,
            UserInputService.InputChanged:Connect(function(input)
                if
                    resizing
                    and (
                        input.UserInputType == Enum.UserInputType.MouseMovement
                        or input.UserInputType == Enum.UserInputType.Touch
                    )
                then
                    local delta = input.Position - resizeStart
                    width = math.clamp(startW + delta.X, math.min(minSize.X, vp.X - 16), math.min(maxSize.X, vp.X - 16))
                    height =
                        math.clamp(startH + delta.Y, math.min(minSize.Y, vp.Y - 16), math.min(maxSize.Y, vp.Y - 16))
                    Window.Width, Window.Height = width, height
                    main.Size = UDim2.new(0, width, 0, Window.Minimized and 54 or height)
                end
            end)
        )
        table.insert(
            Window.Connections,
            UserInputService.InputEnded:Connect(function()
                resizing = false
            end)
        )
    end

    closeBtn.MouseButton1Click:Connect(function()
        Window:SetOpen(false)
    end)
    minBtn.MouseButton1Click:Connect(function()
        Window:Minimize()
    end)
    floatBtn.MouseButton1Click:Connect(function()
        Window:SetOpen(true)
    end)
    table.insert(
        Window.Connections,
        UserInputService.InputBegan:Connect(function(input, processed)
            if not processed and input.KeyCode == Window.ToggleKey then
                Window:SetOpen(not Window.Open)
            end
        end)
    )

    -- Search filtering across all elements
    search:GetPropertyChangedSignal('Text'):Connect(function()
        local q = string.lower(search.Text)
        for _, el in ipairs(Window.Elements) do
            if el.Frame and el.SearchText then
                el.Frame.Visible = (q == '') or string.find(string.lower(el.SearchText), q, 1, true) ~= nil
            end
        end
    end)

    -- Config save/load (executor filesystem, optional)
    function Window:SaveConfig(name)
        if not writefile then
            return false, 'writefile not available'
        end
        local data = {}
        for flag, value in pairs(ThorUI.Flags) do
            if typeof(value) == 'Color3' then
                data[flag] = { __color = { value.R, value.G, value.B } }
            elseif typeof(value) == 'EnumItem' then
                data[flag] = { __key = value.Name }
            else
                data[flag] = value
            end
        end
        local ok, err = pcall(
            writefile,
            (opts.Folder or 'ThorHub') .. '_' .. (name or 'config') .. '.json',
            HttpService:JSONEncode(data)
        )
        return ok, err
    end
    function Window:LoadConfig(name)
        if not (readfile and isfile) then
            return false, 'readfile not available'
        end
        local path = (opts.Folder or 'ThorHub') .. '_' .. (name or 'config') .. '.json'
        if not isfile(path) then
            return false, 'config not found'
        end
        local ok, data = pcall(function()
            return HttpService:JSONDecode(readfile(path))
        end)
        if not ok then
            return false, data
        end
        for flag, value in pairs(data) do
            local el = Window.FlagElements and Window.FlagElements[flag]
            if el and el.SetValue then
                if type(value) == 'table' and value.__color then
                    el:SetValue(Color3.new(value.__color[1], value.__color[2], value.__color[3]))
                elseif type(value) == 'table' and value.__key then
                    el:SetValue(Enum.KeyCode[value.__key])
                else
                    el:SetValue(value)
                end
            end
        end
        return true
    end
    -- ConfigManager (WindUI-style)
    local function serializeValue(value)
        if typeof(value) == 'Color3' then
            return { __color = { value.R, value.G, value.B } }
        elseif typeof(value) == 'EnumItem' then
            return { __key = value.Name }
        elseif type(value) == 'table' then
            -- dropdown multi set {Item=true} -> array; plain arrays pass through
            local arr, isSet = {}, true
            for k, v in pairs(value) do
                if v == true and type(k) == 'string' then
                    table.insert(arr, k)
                elseif type(k) == 'number' then
                    isSet = false
                else
                    isSet = false
                end
            end
            if isSet and #arr > 0 then
                return arr
            end
            return value
        end
        return value
    end
    local function applyValue(el, value)
        if not el then
            return
        end
        local setter = el.SetValue or el.Set
        if not setter then
            return
        end
        if type(value) == 'table' and value.__color then
            setter(el, Color3.new(value.__color[1], value.__color[2], value.__color[3]))
        elseif type(value) == 'table' and value.__key then
            setter(el, Enum.KeyCode[value.__key])
        else
            setter(el, value)
        end
    end
    Window._serializeValue, Window._applyValue = serializeValue, applyValue

    local ConfigManager = { Window = Window, Folder = Window.Folder }
    function ConfigManager:Init(win)
        if win then
            ConfigManager.Window = win
            ConfigManager.Folder = win.Folder or ConfigManager.Folder
        end
        if makefolder and not (isfolder and isfolder(ConfigManager.Folder)) then
            pcall(makefolder, ConfigManager.Folder)
        end
        return ConfigManager
    end
    function ConfigManager:CreateConfig(name)
        name = name or 'default'
        local config = { Name = name, _registered = {}, _data = {} }
        local function configPath()
            return ConfigManager.Folder .. '/' .. name .. '.json'
        end
        function config:Register(regName, element)
            if type(regName) == 'table' and element == nil then
                element = regName
                regName = element.Flag or element.Title or tostring(#config._registered + 1)
            end
            config._registered[regName] = element
            return config
        end
        function config:Set(key, value)
            config._data[key] = value
        end
        function config:Get(key)
            return config._data[key]
        end
        function config:Save()
            if not writefile then
                return false, 'writefile not available'
            end
            ConfigManager:Init(Window)
            local data = { __elements = {}, __data = {} }
            for regName, el in pairs(config._registered) do
                data.__elements[regName] = serializeValue(el.Value)
                if el.Transparency ~= nil then
                    data.__elements[regName .. '__transparency'] = el.Transparency
                end
            end
            -- also persist flagged elements not explicitly registered
            for flag, el in pairs(Window.FlagElements) do
                if data.__elements[flag] == nil then
                    data.__elements[flag] = serializeValue(el.Value)
                end
            end
            for k, v in pairs(config._data) do
                data.__data[k] = serializeValue(v)
            end
            local ok, err = pcall(writefile, configPath(), HttpService:JSONEncode(data))
            return ok, err
        end
        function config:Load()
            if not (readfile and isfile) then
                return false, 'readfile not available'
            end
            if not isfile(configPath()) then
                return false, 'config not found'
            end
            local ok, data = pcall(function()
                return HttpService:JSONDecode(readfile(configPath()))
            end)
            if not ok then
                return false, data
            end
            if data.__elements then
                for regName, value in pairs(data.__elements) do
                    if not string.find(regName, '__transparency', 1, true) then
                        local el = config._registered[regName] or Window.FlagElements[regName]
                        applyValue(el, value)
                        local transp = data.__elements[regName .. '__transparency']
                        if el and transp ~= nil and el.SetTransparency then
                            el:SetTransparency(transp)
                        end
                    end
                end
                for k, v in pairs(data.__data or {}) do
                    config._data[k] = v
                end
            else
                -- legacy flat format
                for flag, value in pairs(data) do
                    applyValue(Window.FlagElements[flag], value)
                end
            end
            return true, data
        end
        function config:Delete()
            if delfile and isfile and isfile(configPath()) then
                local ok, err = pcall(delfile, configPath())
                return ok, err
            end
            return false, 'delfile not available'
        end
        Window.CurrentConfig = config
        return config
    end
    ConfigManager.Config = ConfigManager.CreateConfig
    function ConfigManager:AllConfigs()
        local names = {}
        if listfiles then
            local ok, files = pcall(listfiles, ConfigManager.Folder)
            if ok and files then
                for _, path in ipairs(files) do
                    local name = string.match(path, '([^/\\]+)%.json$')
                    if name then
                        table.insert(names, name)
                    end
                end
            end
        end
        table.sort(names)
        return names
    end

    function ConfigManager:Export(name)
        local cfg = ConfigManager:CreateConfig(name)
        local data = cfg:Get()
        local ok, encoded = pcall(function()
            return HttpService:JSONEncode(data)
        end)
        if ok and setclipboard then
            pcall(setclipboard, encoded)
        end
        return ok and encoded or nil
    end
    function ConfigManager:Import(name, encoded)
        local ok, data = pcall(function()
            return HttpService:JSONDecode(encoded)
        end)
        if not ok or type(data) ~= 'table' then
            return false, 'JSON tidak valid'
        end
        local cfg = ConfigManager:CreateConfig(name)
        for key, value in pairs(data) do
            cfg:Set(key, value)
        end
        return cfg:Save()
    end
    function Window:Search(query)
        query = string.lower(query or '')
        local results = {}
        for _, el in ipairs(Window.Elements) do
            if el.SearchText and (query == '' or string.find(string.lower(el.SearchText), query, 1, true)) then
                table.insert(results, el)
            end
        end
        return results
    end
    function Window:JumpTo(el)
        if not el or not el.Frame then
            return false
        end
        for _, tab in ipairs(Window.Tabs) do
            for _, item in ipairs(tab.Elements) do
                if item == el then
                    tab:Select()
                    if el.Highlight then
                        el:Highlight()
                    end
                    return true
                end
            end
        end
        return false
    end

    function ConfigManager:AutoSave(name, interval)
        local cfg = ConfigManager:CreateConfig(name)
        local alive = true
        task.spawn(function()
            while alive do
                task.wait(interval or 60)
                if alive then
                    cfg:Save()
                end
            end
        end)
        return function()
            alive = false
        end
    end
    function Window:OpenSearch()
        local results = Window:Search('')
        local buttons = {}
        for i, el in ipairs(results) do
            if i > 8 then
                break
            end
            table.insert(buttons, {
                Title = el.Title or 'Element',
                Variant = i == 1 and 'Primary' or 'Secondary',
                Callback = function()
                    Window:JumpTo(el)
                end,
            })
        end
        if #buttons == 0 then
            buttons = { { Title = 'Tutup', Variant = 'Primary' } }
        end
        return showModal({
            Title = '⌕ Search',
            Content = tostring(#results) .. ' elemen ditemukan. Pilih untuk lompat.',
            Buttons = buttons,
        }, gui)
    end
    Window.ConfigManager = ConfigManager
    ThorUI.ConfigManager = ConfigManager

    ------------------------------------------------------------------
    -- Tabs + elements
    ------------------------------------------------------------------
    local function selectTab(tab)
        if tab.Locked then
            ThorUI:Notify({ Title = 'Tab Terkunci', Content = 'Tab "' .. tab.Title .. '" terkunci 🔒', Duration = 3 })
            return false
        end
        for _, t in ipairs(Window.Tabs) do
            local active = (t == tab)
            t.Page.Visible = active
            tween(t.Button, 0.18, { BackgroundColor3 = active and Theme.CardHover or Theme.Sidebar })
            t.TitleLabel.TextColor3 = active and Theme.Accent or Theme.Muted
            t.IconLabel.TextColor3 = active and Theme.Accent or Theme.Muted
            t.Indicator.Visible = active
        end
        Window.CurrentTab = tab
        for _, t in ipairs(Window.Tabs) do
            if t._emptyFrame then
                t._emptyFrame.Visible = (t == tab) and (#t.Elements == 0)
            end
        end
        return true
    end
    Window.SelectTab = selectTab

    -- Sidebar tab-sections / divider / space (WindUI Window:Section)
    function Window:Section(secOpts)
        if type(secOpts) == 'string' then
            secOpts = { Title = secOpts }
        end
        secOpts = secOpts or {}
        Window._sidebarOrder += 1
        local holder = create('Frame', {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = Window._sidebarOrder,
            Parent = tabList,
        })
        local header = create('TextButton', {
            BackgroundTransparency = 1,
            Text = '',
            AutoButtonColor = false,
            Size = UDim2.new(1, 0, 0, 28),
            Parent = holder,
        })
        local hIcon = label(resolveIcon(secOpts.Icon) or '', 13, Theme.Accent, true, Enum.TextXAlignment.Center)
        hIcon.Position = UDim2.new(0, 2, 0, 0)
        hIcon.Size = UDim2.new(0, 24, 1, 0)
        hIcon.Parent = header
        local hTitle = label(string.upper(secOpts.Title or 'Section'), 11, Theme.Muted, true)
        hTitle.Position = UDim2.new(0, secOpts.Icon and 28 or 8, 0, 0)
        hTitle.Size = UDim2.new(1, -56, 1, 0)
        hTitle.Parent = header
        local chevron =
            label(secOpts.Opened == false and '▸' or '▾', 13, Theme.Muted, true, Enum.TextXAlignment.Center)
        chevron.AnchorPoint = Vector2.new(1, 0)
        chevron.Position = UDim2.new(1, -4, 0, 0)
        chevron.Size = UDim2.new(0, 20, 1, 0)
        chevron.Parent = header
        local container = create('Frame', {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 6, 0, 30),
            Size = UDim2.new(1, -6, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Visible = secOpts.Opened ~= false,
            Parent = holder,
        }, { create('UIListLayout', { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })
        local section =
            { Title = secOpts.Title, Frame = holder, Container = container, Opened = secOpts.Opened ~= false }
        local function syncHolderHeight()
            local contentH = 0
            if section.Opened then
                local layout = container:FindFirstChildOfClass('UIListLayout')
                contentH = layout and layout.AbsoluteContentSize.Y or 0
            end
            holder.Size = UDim2.new(1, 0, 0, 30 + contentH)
        end
        section._syncHeight = syncHolderHeight
        local containerLayout = container:FindFirstChildOfClass('UIListLayout')
        if containerLayout then
            containerLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(syncHolderHeight)
        end
        task.defer(syncHolderHeight)
        function section:Tab(tabOpts)
            tabOpts = tabOpts or {}
            tabOpts._container = container
            return Window:Tab(tabOpts)
        end
        function section:SetTitle(t)
            section.Title = t
            hTitle.Text = string.upper(t)
        end
        function section:Toggle()
            section.Opened = not section.Opened
            container.Visible = section.Opened
            chevron.Text = section.Opened and '▾' or '▸'
            syncHolderHeight()
        end
        function section:Destroy()
            holder:Destroy()
        end
        header.MouseButton1Click:Connect(function()
            section:Toggle()
        end)
        return section
    end
    function Window:Divider()
        Window._sidebarOrder += 1
        local line = create('Frame', {
            BackgroundColor3 = Theme.Stroke,
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            Size = UDim2.new(1, -12, 0, 1),
            LayoutOrder = Window._sidebarOrder,
            Parent = tabList,
        })
        local obj = { Frame = line }
        function obj:Destroy()
            line:Destroy()
        end
        return obj
    end
    function Window:Space(height)
        Window._sidebarOrder += 1
        local spacer = create('Frame', {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, height or 12),
            LayoutOrder = Window._sidebarOrder,
            Parent = tabList,
        })
        local obj = { Frame = spacer }
        function obj:Destroy()
            spacer:Destroy()
        end
        return obj
    end

    function Window:Tab(tabOpts)
        tabOpts = tabOpts or {}
        local Tab = { Title = localize(tabOpts.Title or 'Tab'), Elements = {}, Locked = tabOpts.Locked or false }
        Window._sidebarOrder += 1
        local btn = create('TextButton', {
            BackgroundColor3 = Theme.Sidebar,
            Text = '',
            AutoButtonColor = false,
            Size = UDim2.new(1, 0, 0, tabOpts.Desc and 48 or 38),
            LayoutOrder = Window._sidebarOrder,
            Parent = tabOpts._container or tabList,
        }, { corner(10) })
        local indicator = create('Frame', {
            BackgroundColor3 = Theme.Accent,
            BorderSizePixel = 0,
            Visible = false,
            Position = UDim2.new(0, 0, 0.5, -10),
            Size = UDim2.new(0, 3, 0, 20),
            Parent = btn,
        }, { corner(2) })
        local iconLbl
        if type(tabOpts.Icon) == 'string' and string.find(tabOpts.Icon, 'rbxassetid://', 1, true) then
            local iconImg = create('ImageLabel', {
                BackgroundTransparency = 1,
                Image = tabOpts.Icon,
                ImageColor3 = Theme.Muted,
                Position = UDim2.new(0, 9, 0.5, -10),
                Size = UDim2.new(0, 20, 0, 20),
                Parent = btn,
            })
            -- keep a TextColor3-compatible handle for selectTab
            iconLbl = setmetatable({}, {
                __index = function(_, k)
                    return iconImg[k]
                end,
                __newindex = function(_, k, v)
                    if k == 'TextColor3' then
                        iconImg.ImageColor3 = v
                    else
                        iconImg[k] = v
                    end
                end,
            })
        else
            iconLbl = label(resolveIcon(tabOpts.Icon) or '⚡', 16, Theme.Muted, true, Enum.TextXAlignment.Center)
            iconLbl.Position = UDim2.new(0, 4, 0, 0)
            iconLbl.Size = UDim2.new(0, 30, 1, 0)
            iconLbl.Parent = btn
        end
        local nameLbl = label(Tab.Title, 14, Theme.Muted, true)
        nameLbl.Position = UDim2.new(0, 36, 0, tabOpts.Desc and 5 or 0)
        nameLbl.Size = UDim2.new(1, -42, 0, tabOpts.Desc and 20 or 38)
        nameLbl.Parent = btn
        if tabOpts.Desc then
            local d = label(tabOpts.Desc, 11, Theme.Muted)
            d.Position = UDim2.new(0, 36, 0, 25)
            d.Size = UDim2.new(1, -42, 0, 16)
            d.Parent = btn
            Tab.DescLabel = d
        end
        local lockLbl = label('🔒', 12, Theme.Muted, true, Enum.TextXAlignment.Center)
        lockLbl.AnchorPoint = Vector2.new(1, 0.5)
        lockLbl.Position = UDim2.new(1, -6, 0.5, 0)
        lockLbl.Size = UDim2.new(0, 20, 0, 20)
        lockLbl.Visible = Tab.Locked
        lockLbl.Parent = btn
        Tab.LockLabel = lockLbl
        local badgeLbl = label('', 11, Color3.fromRGB(10, 10, 5), true, Enum.TextXAlignment.Center)
        badgeLbl.BackgroundColor3 = Theme.Accent
        badgeLbl.AnchorPoint = Vector2.new(1, 0.5)
        badgeLbl.Position = UDim2.new(1, -30, 0.5, 0)
        badgeLbl.Size = UDim2.new(0, 24, 0, 18)
        badgeLbl.Visible = tabOpts.Badge ~= nil
        badgeLbl.Text = tostring(tabOpts.Badge or '')
        badgeLbl.Parent = btn
        local badgeCorner = corner(9)
        badgeCorner.Parent = badgeLbl
        Tab.BadgeLabel = badgeLbl
        function Tab:SetBadge(text)
            badgeLbl.Text = tostring(text or '')
            badgeLbl.Visible = text ~= nil and text ~= ''
        end

        local pageLayout = create('UIListLayout', { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
        local page = create('ScrollingFrame', {
            Name = Tab.Title,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 14, 0, 12),
            Size = UDim2.new(1, -28, 1, -24),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ScrollingEnabled = true,
            ScrollBarThickness = Window._scrollBarEnabled and 3 or 0,
            ScrollBarImageColor3 = Theme.Accent,
            ScrollBarImageTransparency = 0.4,
            Visible = false,
            Parent = content,
        }, { pageLayout })
        -- CanvasSize manual dari AbsoluteContentSize: AutomaticCanvasSize +
        -- UIPadding di ScrollingFrame terbukti membuat canvas 0 di mobile
        -- sehingga elemen tab tidak tampil sama sekali.
        local function syncCanvas()
            page.CanvasSize = UDim2.new(0, 0, 0, pageLayout.AbsoluteContentSize.Y + 16)
        end
        pageLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(syncCanvas)
        task.defer(syncCanvas)

        Tab.Button, Tab.Page, Tab.TitleLabel, Tab.IconLabel, Tab.Indicator = btn, page, nameLbl, iconLbl, indicator
        btn.MouseButton1Click:Connect(function()
            selectTab(Tab)
        end)
        btn.MouseEnter:Connect(function()
            if Window.CurrentTab ~= Tab then
                tween(btn, 0.15, { BackgroundColor3 = Theme.Card })
            end
        end)
        btn.MouseLeave:Connect(function()
            if Window.CurrentTab ~= Tab then
                tween(btn, 0.15, { BackgroundColor3 = Theme.Sidebar })
            end
        end)
        table.insert(Window.Tabs, Tab)
        function Tab:Select()
            return selectTab(Tab)
        end
        function Tab:SetTitle(t)
            Tab.Title = localize(t)
            nameLbl.Text = Tab.Title
        end
        function Tab:SetDesc(d)
            if Tab.DescLabel then
                Tab.DescLabel.Text = localize(d)
            end
        end
        function Tab:Lock()
            Tab.Locked = true
            lockLbl.Visible = true
        end
        function Tab:Unlock()
            Tab.Locked = false
            lockLbl.Visible = false
        end
        function Tab:Destroy()
            btn:Destroy()
            page:Destroy()
            if Tab._emptyFrame then
                Tab._emptyFrame:Destroy()
            end
            for i, t in ipairs(Window.Tabs) do
                if t == Tab then
                    table.remove(Window.Tabs, i)
                    break
                end
            end
            if Window.CurrentTab == Tab and Window.Tabs[1] then
                selectTab(Window.Tabs[1])
            end
        end
        if tabOpts.CustomEmptyPage then
            local cep = tabOpts.CustomEmptyPage
            local emptyFrame = create('Frame', {
                BackgroundTransparency = 1,
                Visible = false,
                Position = UDim2.new(0, sidebarWidth, 0, 0),
                Size = UDim2.new(1, -sidebarWidth, 1, 0),
                Parent = body,
            })
            local eIcon = label(resolveIcon(cep.Icon) or '⚡', 44, Theme.Accent, true, Enum.TextXAlignment.Center)
            eIcon.AnchorPoint = Vector2.new(0.5, 0.5)
            eIcon.Position = UDim2.new(0.5, 0, 0.5, -70)
            eIcon.Size = UDim2.new(1, -40, 0, 54)
            eIcon.Parent = emptyFrame
            local eTitle = label(cep.Title or 'Kosong', 18, Theme.Text, true, Enum.TextXAlignment.Center)
            eTitle.AnchorPoint = Vector2.new(0.5, 0.5)
            eTitle.Position = UDim2.new(0.5, 0, 0.5, -18)
            eTitle.Size = UDim2.new(1, -40, 0, 26)
            eTitle.Parent = emptyFrame
            local eDesc = label(cep.Desc or '', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            eDesc.AnchorPoint = Vector2.new(0.5, 0.5)
            eDesc.Position = UDim2.new(0.5, 0, 0.5, 14)
            eDesc.Size = UDim2.new(1, -60, 0, 40)
            eDesc.TextWrapped = true
            eDesc.Parent = emptyFrame
            Tab._emptyFrame = emptyFrame
        end
        function Tab:_refreshEmpty()
            if Tab._emptyFrame then
                Tab._emptyFrame.Visible = (Window.CurrentTab == Tab) and (#Tab.Elements == 0)
            end
        end
        if #Window.Tabs == 1 and not Tab.Locked then
            selectTab(Tab)
        end

        -- shared card builder
        local order = 0
        local function newCard(elOpts, minHeight)
            order += 1
            local cardStroke = stroke(Theme.Stroke, 0.5, 1)
            -- Tinggi eksplisit, BUKAN AutomaticSize: rantai AutomaticSize
            -- card -> inner (tanpa layout di inner) menghasilkan tinggi 0
            -- di Roblox mobile/executor, konten tab jadi hitam kosong.
            local textOffset0 = elOpts.Icon and 30 or 0
            local reserve = Window.Width < 520 and 84 or 130
            local textWidth = math.max(Window.Width - sidebarWidth - 28 - 28 - reserve - textOffset0, 90)
            local descText = elOpts.Desc or elOpts.Description
            local descHeight = descText and measureTextHeight(descText, 12, FONT, textWidth) or 0
            local innerHeight = math.max(minHeight or 34, 20 + (descText and descHeight + 2 or 0))
            local card = create('Frame', {
                BackgroundColor3 = Theme.Card,
                Size = UDim2.new(1, 0, 0, innerHeight + 22),
                LayoutOrder = order,
                Parent = Tab._parent or page,
            }, { corner(11), cardStroke, padding(14, 14, 11, 11) })
            local inner = create('Frame', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, innerHeight),
                Parent = card,
            })
            local textOffset = 0
            if elOpts.Icon then
                if type(elOpts.Icon) == 'string' and string.find(elOpts.Icon, 'rbxassetid://', 1, true) then
                    create('ImageLabel', {
                        BackgroundTransparency = 1,
                        Image = elOpts.Icon,
                        ImageColor3 = Theme.Accent,
                        Position = UDim2.new(0, 0, 0, 1),
                        Size = UDim2.new(0, 20, 0, 20),
                        Parent = inner,
                    })
                else
                    local ic = label(resolveIcon(elOpts.Icon), 16, Theme.Accent, true, Enum.TextXAlignment.Center)
                    ic.Position = UDim2.new(0, 0, 0, 0)
                    ic.Size = UDim2.new(0, 24, 0, 22)
                    ic.Parent = inner
                end
                textOffset = 30
            end
            local titleLbl2 = label(elOpts.Title or '', 14, Theme.Text, true)
            titleLbl2.Position = UDim2.new(0, textOffset, 0, 0)
            titleLbl2.Size = UDim2.new(1, -reserve - textOffset, 0, 20)
            titleLbl2.TextTruncate = Enum.TextTruncate.AtEnd
            titleLbl2.Parent = inner
            local descLbl = label(elOpts.Desc or elOpts.Description or '', 12, Theme.Muted)
            descLbl.Position = UDim2.new(0, textOffset, 0, 20)
            descLbl.Size = UDim2.new(1, -reserve - textOffset, 0, descHeight)
            descLbl.TextWrapped = true
            descLbl.TextYAlignment = Enum.TextYAlignment.Top
            descLbl.Visible = (elOpts.Desc or elOpts.Description) ~= nil
            descLbl.Parent = inner
            local lockOverlay = create('TextButton', {
                BackgroundColor3 = Theme.Background,
                BackgroundTransparency = 0.45,
                Text = '🔒',
                TextSize = 18,
                AutoButtonColor = false,
                Size = UDim2.new(1, 28, 1, 22),
                Position = UDim2.new(0, -14, 0, -11),
                Visible = elOpts.Locked or false,
                ZIndex = 20,
                Parent = card,
            }, { corner(11) })
            local el = {
                Frame = card,
                Title = elOpts.Title,
                Flag = elOpts.Flag,
                Locked = elOpts.Locked or false,
                SearchText = (elOpts.Title or '') .. ' ' .. (elOpts.Desc or ''),
                _titleLabel = titleLbl2,
                _descLabel = descLbl,
                _stroke = cardStroke,
                _baseInnerHeight = innerHeight,
            }
            function el:_setInnerHeight(h)
                h = math.max(h or innerHeight, 20)
                inner.Size = UDim2.new(1, 0, 0, h)
                card.Size = UDim2.new(1, 0, 0, h + 22)
            end
            function el:SetTitle(t)
                el.Title = t
                titleLbl2.Text = localize(t)
            end
            function el:SetDesc(d)
                descLbl.Text = localize(d)
                descLbl.Visible = d ~= nil and d ~= ''
            end
            function el:Lock()
                el.Locked = true
                lockOverlay.Visible = true
            end
            function el:Unlock()
                el.Locked = false
                lockOverlay.Visible = false
            end
            function el:Highlight()
                cardStroke.Color = Theme.Accent
                cardStroke.Transparency = 0
                cardStroke.Thickness = 2
                task.delay(1.2, function()
                    if card.Parent then
                        cardStroke.Color = Theme.Stroke
                        cardStroke.Transparency = 0.5
                        cardStroke.Thickness = 1
                    end
                end)
            end
            function el:Destroy()
                card:Destroy()
                for i, e in ipairs(Tab.Elements) do
                    if e == el then
                        table.remove(Tab.Elements, i)
                        break
                    end
                end
                for i, e in ipairs(Window.Elements) do
                    if e == el then
                        table.remove(Window.Elements, i)
                        break
                    end
                end
                if el.Flag and Window.FlagElements[el.Flag] == el then
                    Window.FlagElements[el.Flag] = nil
                end
                Tab:_refreshEmpty()
            end
            function el:Set(...)
                if el.SetValue then
                    return el:SetValue(...)
                end
            end
            function el:Select(...)
                if el.SetValue then
                    return el:SetValue(...)
                end
            end

            if elOpts.Tooltip then
                local tip = label(localize(elOpts.Tooltip), 12, Theme.Text, false, Enum.TextXAlignment.Center)
                tip.BackgroundColor3 = Theme.Panel
                tip.BackgroundTransparency = 0.05
                tip.AutomaticSize = Enum.AutomaticSize.XY
                tip.Visible = false
                tip.ZIndex = 40
                tip.AnchorPoint = Vector2.new(0.5, 1)
                tip.Position = UDim2.new(0.5, 0, 0, -6)
                tip.Parent = card
                local tipPad = padding(10, 10, 5, 5)
                tipPad.Parent = tip
                local tipCorner = corner(8)
                tipCorner.Parent = tip
                card.MouseEnter:Connect(function()
                    tip.Visible = true
                end)
                card.MouseLeave:Connect(function()
                    tip.Visible = false
                end)
                el.TooltipLabel = tip
                function el:SetTooltip(text)
                    tip.Text = localize(text)
                end
            end
            table.insert(Tab.Elements, el)
            table.insert(Window.Elements, el)
            if elOpts.Flag then
                Window.FlagElements[elOpts.Flag] = el
            end
            Tab:_refreshEmpty()
            return card, inner, el
        end
        Tab._newCard = newCard

        local function delegateTo(parentFrame)
            return function(_, key)
                local fn = Tab[key]
                if type(fn) == 'function' and key ~= 'Section' then
                    return function(_, opts)
                        local prev = Tab._parent
                        Tab._parent = parentFrame
                        local ok, result = pcall(fn, Tab, opts)
                        Tab._parent = prev
                        if not ok then
                            error(result)
                        end
                        return result
                    end
                end
                return nil
            end
        end
        Tab._delegateTo = delegateTo

        function Tab:Section(secOpts)
            if type(secOpts) == 'string' then
                secOpts = { Title = secOpts }
            end
            secOpts = secOpts or {}
            order += 1
            local holder = create('Frame', {
                BackgroundColor3 = secOpts.Box and Theme.Panel or Theme.Background,
                BackgroundTransparency = secOpts.Box and 0 or 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = order,
                Parent = Tab._parent or page,
            }, secOpts.Box and {
                corner(12),
                stroke(Theme.Stroke, secOpts.BoxBorder and 0.3 or 0.7, 1),
                padding(12, 12, 8, 10),
            } or {})
            local header = create('TextButton', {
                BackgroundTransparency = 1,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, 0, 0, 28),
                Parent = holder,
            })
            local align = Enum.TextXAlignment.Left
            if secOpts.TextXAlignment == 'Center' then
                align = Enum.TextXAlignment.Center
            elseif secOpts.TextXAlignment == 'Right' then
                align = Enum.TextXAlignment.Right
            end
            local t = label(
                (secOpts.Icon and (resolveIcon(secOpts.Icon) .. ' ') or '') .. string.upper(secOpts.Title or 'Section'),
                secOpts.TextSize or 12,
                Theme.Accent,
                secOpts.FontWeight ~= 'Regular',
                align
            )
            t.TextTransparency = secOpts.TextTransparency or 0
            t.Size = UDim2.new(1, -30, 1, 0)
            t.Parent = header
            local chevron =
                label(secOpts.Opened == false and '▸' or '▾', 14, Theme.Muted, true, Enum.TextXAlignment.Center)
            chevron.AnchorPoint = Vector2.new(1, 0)
            chevron.Position = UDim2.new(1, 0, 0, 0)
            chevron.Size = UDim2.new(0, 24, 1, 0)
            chevron.Parent = header
            local line = create('Frame', {
                BackgroundColor3 = Theme.Accent,
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, 27),
                Size = UDim2.new(1, 0, 0, 1),
                Parent = holder,
            })
            local container = create('Frame', {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0, 36),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Visible = secOpts.Opened ~= false,
                Parent = holder,
            }, {
                create('UIListLayout', { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
            })
            local section = setmetatable({
                Title = secOpts.Title,
                Frame = holder,
                Container = container,
                Opened = secOpts.Opened ~= false,
                SearchText = nil,
            }, { __index = delegateTo(container) })
            local function syncSectionHeight()
                local layout = container:FindFirstChildOfClass('UIListLayout')
                local contentH = (section.Opened and layout) and layout.AbsoluteContentSize.Y or 0
                holder.Size = UDim2.new(1, 0, 0, 36 + contentH + (secOpts.Box and 10 or 0))
            end
            local secLayout = container:FindFirstChildOfClass('UIListLayout')
            if secLayout then
                secLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(syncSectionHeight)
            end
            task.defer(syncSectionHeight)
            function section:SetTitle(newTitle)
                section.Title = newTitle
                t.Text = string.upper(newTitle)
            end
            function section:Toggle()
                section.Opened = not section.Opened
                container.Visible = section.Opened
                chevron.Text = section.Opened and '▾' or '▸'
                syncSectionHeight()
            end
            function section:Destroy()
                holder:Destroy()
            end
            header.MouseButton1Click:Connect(function()
                section:Toggle()
            end)
            table.insert(Window.Elements, section)
            return section
        end

        function Tab:Paragraph(pOpts)
            local card, inner, el = newCard(pOpts, 20)
            if pOpts.Color then
                local c = pOpts.Color
                if type(c) == 'string' then
                    local named = {
                        Red = Color3.fromRGB(90, 25, 25),
                        Green = Color3.fromRGB(25, 70, 40),
                        Blue = Color3.fromRGB(25, 45, 90),
                        Gold = Color3.fromRGB(90, 72, 10),
                    }
                    c = named[c] or Theme[c] or Theme.Card
                end
                card.BackgroundColor3 = c
            end
            local bgImage, thumbImage
            local function setImage(image, size)
                if not image or image == '' then
                    return
                end
                if not bgImage then
                    bgImage = create('ImageLabel', {
                        BackgroundTransparency = 1,
                        ImageTransparency = 0.55,
                        Size = UDim2.new(1, 28, 1, 22),
                        Position = UDim2.new(0, -14, 0, -11),
                        ScaleType = Enum.ScaleType.Crop,
                        Parent = card,
                    }, { corner(11) })
                end
                bgImage.Image = image
                if size then
                    bgImage.Size = UDim2.new(0, size, 0, size)
                end
            end
            local function setThumbnail(image, size)
                if not image or image == '' then
                    return
                end
                if not thumbImage then
                    thumbImage = create('ImageLabel', {
                        BackgroundColor3 = Theme.CardHover,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 0, 0, 0),
                        Size = UDim2.new(0, size or 64, 0, size or 64),
                        Parent = inner,
                    }, { corner(10) })
                end
                thumbImage.Image = image
                if size then
                    thumbImage.Size = UDim2.new(0, size, 0, size)
                end
            end
            setImage(pOpts.Image, pOpts.ImageSize)
            setThumbnail(pOpts.Thumbnail, pOpts.ThumbnailSize)
            local bodyText = pOpts.Content or pOpts.Desc or ''
            local bodyWidth = math.max(
                Window.Width - sidebarWidth - 28 - 28 - (pOpts.Thumbnail and ((pOpts.ThumbnailSize or 64) + 12) or 0),
                90
            )
            local bodyHeight = measureTextHeight(bodyText, 13, FONT, bodyWidth)
            local bodyLbl = label(bodyText, 13, Theme.Muted)
            bodyLbl.Position = UDim2.new(0, 0, 0, 22)
            bodyLbl.Size = UDim2.new(1, pOpts.Thumbnail and -((pOpts.ThumbnailSize or 64) + 12) or 0, 0, bodyHeight)
            bodyLbl.TextWrapped = true
            bodyLbl.TextYAlignment = Enum.TextYAlignment.Top
            bodyLbl.Parent = inner
            el._descLabel.Visible = false
            function el:SetContent(text)
                bodyLbl.Text = localize(text)
            end
            function el:SetDesc(text)
                bodyLbl.Text = localize(text)
            end
            function el:SetImage(image, size)
                setImage(image, size)
            end
            function el:SetThumbnail(image, size)
                setThumbnail(image, size)
            end
            if pOpts.Buttons and #pOpts.Buttons > 0 then
                local row = create('Frame', {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 70),
                    Size = UDim2.new(1, 0, 0, 34),
                    Parent = inner,
                }, {
                    create('UIListLayout', {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }),
                })
                row.Position = UDim2.new(0, 0, 0, 30 + bodyHeight)
                for i, b in ipairs(pOpts.Buttons) do
                    local primary = b.Variant == 'Primary'
                    local pb = create('TextButton', {
                        BackgroundColor3 = primary and Theme.Accent or Theme.CardHover,
                        Text = (b.Icon and (resolveIcon(b.Icon) .. ' ') or '') .. (b.Title or 'Button'),
                        TextSize = 13,
                        Font = FONT_BOLD,
                        AutoButtonColor = false,
                        TextColor3 = primary and Color3.fromRGB(10, 10, 5) or Theme.Text,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 0, 34),
                        LayoutOrder = i,
                        Parent = row,
                    }, { corner(9), padding(14, 14, 0, 0) })
                    pb.MouseButton1Click:Connect(function()
                        if not el.Locked then
                            safeCallback(b.Callback)
                        end
                    end)
                end
            end
            el:_setInnerHeight(22 + bodyHeight + ((pOpts.Buttons and #pOpts.Buttons > 0) and 44 or 0))
            return el
        end

        function Tab:Button(bOpts)
            local card, inner, el = newCard(bOpts, 36)
            local secondary = bOpts.Variant == 'Secondary'
            local btnColor = bOpts.Color or (secondary and Theme.CardHover or Theme.Accent)
            local justifyCenter = bOpts.Justify == 'Center'
            local btn2 = create('TextButton', {
                BackgroundColor3 = btnColor,
                Text = (bOpts.Icon and (resolveIcon(bOpts.Icon) .. ' ') or '')
                    .. (bOpts.ButtonText or (justifyCenter and (bOpts.Title or 'Run') or 'Run')),
                TextSize = 13,
                Font = FONT_BOLD,
                AutoButtonColor = false,
                TextColor3 = secondary and Theme.Text or Color3.fromRGB(10, 10, 5),
                AnchorPoint = justifyCenter and Vector2.new(0.5, 0.5) or Vector2.new(1, 0.5),
                Position = justifyCenter and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0, justifyCenter and 180 or 96, 0, 32),
                Parent = inner,
            }, { corner(9) })
            if justifyCenter then
                el._titleLabel.Visible = false
                el._descLabel.Visible = false
            end
            btn2.MouseEnter:Connect(function()
                tween(btn2, 0.15, { BackgroundColor3 = bOpts.Color or (secondary and Theme.Card or Theme.AccentDark) })
            end)
            btn2.MouseLeave:Connect(function()
                tween(btn2, 0.15, { BackgroundColor3 = btnColor })
            end)
            btn2.MouseButton1Click:Connect(function()
                if not el.Locked then
                    safeCallback(bOpts.Callback)
                end
            end)
            el.Button = btn2
            return el
        end

        function Tab:Toggle(tOpts)
            local card, inner, el = newCard(tOpts, 36)
            if tOpts.Value ~= nil then
                el.Value = tOpts.Value
            else
                el.Value = tOpts.Default or false
            end
            local isCheckbox = tOpts.Type == 'Checkbox'
            local pill = create('TextButton', {
                BackgroundColor3 = el.Value and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = isCheckbox and UDim2.new(0, 26, 0, 26) or UDim2.new(0, 48, 0, 26),
                Parent = inner,
            }, { corner(isCheckbox and 7 or 13), stroke(Theme.Stroke, 0.3, 1) })
            local checkLbl = label('✓', 16, Color3.fromRGB(10, 10, 5), true, Enum.TextXAlignment.Center)
            checkLbl.Size = UDim2.new(1, 0, 1, 0)
            checkLbl.Visible = isCheckbox and el.Value
            checkLbl.Parent = pill
            local knob = create('Frame', {
                BackgroundColor3 = el.Value and Color3.fromRGB(10, 10, 5) or Theme.Muted,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, el.Value and 25 or 3, 0.5, 0),
                Size = UDim2.new(0, 20, 0, 20),
                Visible = not isCheckbox,
                Parent = pill,
            }, { corner(10) })
            local function render()
                checkLbl.Visible = isCheckbox and el.Value
                tween(pill, 0.18, { BackgroundColor3 = el.Value and Theme.Accent or Theme.CardHover })
                tween(knob, 0.18, {
                    Position = UDim2.new(0, el.Value and 25 or 3, 0.5, 0),
                    BackgroundColor3 = el.Value and Color3.fromRGB(10, 10, 5) or Theme.Muted,
                })
            end
            function el:SetValue(v, fire)
                el.Value = v and true or false
                if tOpts.Flag then
                    ThorUI.Flags[tOpts.Flag] = el.Value
                end
                render()
                if fire ~= false then
                    safeCallback(tOpts.Callback, el.Value)
                end
            end
            if tOpts.Flag then
                ThorUI.Flags[tOpts.Flag] = el.Value
            end
            pill.MouseButton1Click:Connect(function()
                el:SetValue(not el.Value)
            end)
            return el
        end

        function Tab:Slider(sOpts)
            local card, inner, el = newCard(sOpts, 58)
            local valueTable = type(sOpts.Value) == 'table' and sOpts.Value or {}
            local minV = sOpts.Min or valueTable.Min or 0
            local maxV = sOpts.Max or valueTable.Max or 100
            local step = sOpts.Step or 1
            el.Min, el.Max = minV, maxV
            el.Value = math.clamp(
                sOpts.Default or valueTable.Default or (type(sOpts.Value) == 'number' and sOpts.Value) or minV,
                minV,
                maxV
            )
            local valueLbl = create('TextBox', {
                BackgroundColor3 = Theme.CardHover,
                Text = '',
                TextSize = 13,
                TextColor3 = Theme.Accent,
                Font = FONT_BOLD,
                ClearTextOnFocus = false,
                TextXAlignment = Enum.TextXAlignment.Center,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 0),
                Size = UDim2.new(0, 76, 0, 24),
                Parent = inner,
            }, { corner(7), stroke(Theme.Stroke, 0.4, 1) })
            local track = create('TextButton', {
                BackgroundColor3 = Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, 40),
                Size = UDim2.new(1, 0, 0, 8),
                Parent = inner,
            }, { corner(4) })
            local fill = create('Frame', {
                BackgroundColor3 = Theme.Accent,
                BorderSizePixel = 0,
                Size = UDim2.new(0, 0, 1, 0),
                Parent = track,
            }, {
                corner(4),
                create('UIGradient', {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Theme.AccentDark),
                        ColorSequenceKeypoint.new(1, Theme.Accent),
                    }),
                }),
            })
            local function render()
                local pct = (el.Value - minV) / math.max(maxV - minV, 0.0001)
                fill.Size = UDim2.new(pct, 0, 1, 0)
                local shown = (step < 1) and string.format('%.2f', el.Value) or tostring(math.floor(el.Value))
                valueLbl.Text = shown .. (sOpts.Suffix or '')
            end
            function el:SetValue(v, fire)
                v = math.clamp(v, minV, maxV)
                v = math.floor(v / step + 0.5) * step
                el.Value = v
                if sOpts.Flag then
                    ThorUI.Flags[sOpts.Flag] = v
                end
                render()
                if fire ~= false then
                    safeCallback(sOpts.Callback, v)
                end
            end
            local dragging = false
            local function fromInput(input)
                local pct =
                    math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
                el:SetValue(minV + pct * (maxV - minV))
            end
            track.InputBegan:Connect(function(input)
                if
                    input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    dragging = true
                    fromInput(input)
                end
            end)
            table.insert(
                Window.Connections,
                UserInputService.InputChanged:Connect(function(input)
                    if
                        dragging
                        and (
                            input.UserInputType == Enum.UserInputType.MouseMovement
                            or input.UserInputType == Enum.UserInputType.Touch
                        )
                    then
                        fromInput(input)
                    end
                end)
            )
            table.insert(
                Window.Connections,
                UserInputService.InputEnded:Connect(function(input)
                    if
                        input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch
                    then
                        dragging = false
                    end
                end)
            )
            valueLbl.FocusLost:Connect(function(enter)
                if not enter then
                    render()
                    return
                end
                local num = tonumber((string.gsub(valueLbl.Text, '[^%d%.%-]', '')))
                if num then
                    el:SetValue(num)
                else
                    render()
                end
            end)
            function el:SetMin(v)
                minV = v
                el.Min = v
                el:SetValue(el.Value, false)
            end
            function el:SetMax(v)
                maxV = v
                el.Max = v
                el:SetValue(el.Value, false)
            end
            el:SetValue(el.Value, false)
            return el
        end

        function Tab:Dropdown(dOpts)
            local card, inner, el = newCard(dOpts, 36)
            el.Values = dOpts.Values or {}
            el.Multi = dOpts.Multi or false
            el.AllowNone = dOpts.AllowNone or false
            if el.Multi then
                el.Value = {}
                for _, v in ipairs(dOpts.Value or dOpts.Default or {}) do
                    el.Value[v] = true
                end
            else
                el.Value = dOpts.Value or dOpts.Default or (el.AllowNone and nil or el.Values[1])
            end
            local btn3 = create('TextButton', {
                BackgroundColor3 = Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 2),
                Size = UDim2.new(0, math.min(150, math.max(Window.Width - sidebarWidth - 140, 96)), 0, 32),
                Parent = inner,
            }, { corner(9), stroke(Theme.Stroke, 0.4, 1) })
            local btnLbl = label('', 13, Theme.Text, false, Enum.TextXAlignment.Left)
            btnLbl.Position = UDim2.new(0, 10, 0, 0)
            btnLbl.Size = UDim2.new(1, -34, 1, 0)
            btnLbl.TextTruncate = Enum.TextTruncate.AtEnd
            btnLbl.Parent = btn3
            local arrow = label('▾', 14, Theme.Accent, true, Enum.TextXAlignment.Center)
            arrow.AnchorPoint = Vector2.new(1, 0)
            arrow.Position = UDim2.new(1, -4, 0, 0)
            arrow.Size = UDim2.new(0, 24, 1, 0)
            arrow.Parent = btn3

            local list = create('Frame', {
                BackgroundTransparency = 1,
                Visible = false,
                Position = UDim2.new(0, 0, 0, 84),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = inner,
            }, {
                create('UIListLayout', { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }),
            })

            local searchBox2 = create('TextBox', {
                BackgroundColor3 = Theme.Panel,
                PlaceholderText = '⌕  Cari...',
                PlaceholderColor3 = Theme.Muted,
                Text = '',
                TextSize = 13,
                TextColor3 = Theme.Text,
                Font = FONT,
                ClearTextOnFocus = false,
                Visible = false,
                Position = UDim2.new(0, 0, 0, 44),
                Size = UDim2.new(1, 0, 0, 32),
                Parent = inner,
            }, { corner(8), stroke(Theme.Stroke, 0.45, 1), padding(12, 12, 0, 0) })
            searchBox2:GetPropertyChangedSignal('Text'):Connect(function()
                local q = string.lower(searchBox2.Text)
                for _, b in ipairs(optionButtons) do
                    local lbl = b:FindFirstChildOfClass('TextLabel')
                    b.Visible = q == '' or (lbl and string.find(string.lower(lbl.Text), q, 1, true) ~= nil)
                end
            end)
            local function displayText()
                if el.Multi then
                    local picked = {}
                    for _, v in ipairs(el.Values) do
                        if el.Value[v] then
                            table.insert(picked, v)
                        end
                    end
                    return #picked > 0 and table.concat(picked, ', ') or 'None'
                end
                return tostring(el.Value or 'None')
            end
            local function fire()
                if dOpts.Flag then
                    ThorUI.Flags[dOpts.Flag] = el.Multi and displayText() or el.Value
                end
                if el.Multi then
                    local picked = {}
                    for _, v in ipairs(el.Values) do
                        if el.Value[v] then
                            table.insert(picked, v)
                        end
                    end
                    safeCallback(dOpts.Callback, picked)
                else
                    safeCallback(dOpts.Callback, el.Value)
                end
            end
            local optionButtons = {}
            local function refreshOptions()
                for _, b in ipairs(optionButtons) do
                    b:Destroy()
                end
                optionButtons = {}
                for i, value in ipairs(el.Values) do
                    local selected = el.Multi and el.Value[value] or (el.Value == value)
                    local ob = create('TextButton', {
                        BackgroundColor3 = selected and Theme.CardHover or Theme.Panel,
                        Text = '',
                        AutoButtonColor = false,
                        LayoutOrder = i,
                        Size = UDim2.new(1, 0, 0, 32),
                        Parent = list,
                    }, {
                        corner(8),
                        stroke(selected and Theme.Accent or Theme.Stroke, selected and 0.25 or 0.55, 1),
                    })
                    local ol = label(
                        (selected and '⚡ ' or '    ') .. tostring(value),
                        13,
                        selected and Theme.Accent or Theme.Text,
                        selected
                    )
                    ol.Position = UDim2.new(0, 12, 0, 0)
                    ol.Size = UDim2.new(1, -24, 1, 0)
                    ol.Parent = ob
                    ob.MouseButton1Click:Connect(function()
                        if el.Multi then
                            el.Value[value] = not el.Value[value] or nil
                        elseif el.AllowNone and el.Value == value then
                            el.Value = nil
                            list.Visible = false
                            searchBox2.Visible = false
                            arrow.Text = '▾'
                            el:_setInnerHeight(el._baseInnerHeight)
                        else
                            el.Value = value
                            list.Visible = false
                            searchBox2.Visible = false
                            arrow.Text = '▾'
                            el:_setInnerHeight(el._baseInnerHeight)
                        end
                        btnLbl.Text = displayText()
                        refreshOptions()
                        fire()
                    end)
                    table.insert(optionButtons, ob)
                end
                btnLbl.Text = displayText()
            end
            function el:SetValue(v, fireCallback)
                if el.Multi then
                    el.Value = {}
                    if type(v) == 'table' then
                        for _, item in ipairs(v) do
                            el.Value[item] = true
                        end
                    end
                else
                    el.Value = v
                end
                refreshOptions()
                if fireCallback ~= false then
                    fire()
                end
            end
            function el:Refresh(values)
                el.Values = values or {}
                refreshOptions()
            end
            local function syncDropdownHeight()
                if list.Visible then
                    el:_setInnerHeight(84 + #el.Values * 37)
                else
                    el:_setInnerHeight(el._baseInnerHeight)
                end
            end
            btn3.MouseButton1Click:Connect(function()
                list.Visible = not list.Visible
                searchBox2.Visible = list.Visible
                arrow.Text = list.Visible and '▴' or '▾'
                syncDropdownHeight()
            end)
            refreshOptions()
            if dOpts.Flag then
                ThorUI.Flags[dOpts.Flag] = el.Multi and displayText() or el.Value
            end
            return el
        end

        function Tab:Input(iOpts)
            local card, inner, el = newCard(iOpts, 36)
            el.Value = iOpts.Value or iOpts.Default or ''
            local isTextarea = iOpts.Type == 'Textarea'
            local boxHolder = create('Frame', {
                BackgroundColor3 = Theme.CardHover,
                AnchorPoint = isTextarea and Vector2.new(0, 0) or Vector2.new(1, 0),
                Position = isTextarea and UDim2.new(0, 0, 0, 44) or UDim2.new(1, 0, 0, 2),
                Size = isTextarea and UDim2.new(1, 0, 0, 84)
                    or UDim2.new(0, math.min(170, math.max(Window.Width - sidebarWidth - 140, 96)), 0, 32),
                Parent = inner,
            }, { corner(9), stroke(Theme.Stroke, 0.4, 1) })
            local box = create('TextBox', {
                BackgroundTransparency = 1,
                Text = el.Value,
                PlaceholderText = iOpts.Placeholder or 'Type here...',
                PlaceholderColor3 = Theme.Muted,
                TextSize = 13,
                TextColor3 = Theme.Text,
                Font = FONT,
                ClearTextOnFocus = false,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = isTextarea and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
                MultiLine = isTextarea,
                TextWrapped = isTextarea,
                Position = UDim2.new(0, 10, 0, isTextarea and 8 or 0),
                Size = UDim2.new(1, -20, 1, isTextarea and -16 or 0),
                Parent = boxHolder,
            })
            function el:SetPlaceholder(text)
                box.PlaceholderText = text
            end
            function el:SetValue(v, fire)
                el.Value = tostring(v or '')
                box.Text = el.Value
                if iOpts.Flag then
                    ThorUI.Flags[iOpts.Flag] = el.Value
                end
                if fire ~= false then
                    safeCallback(iOpts.Callback, el.Value)
                end
            end
            if iOpts.Flag then
                ThorUI.Flags[iOpts.Flag] = el.Value
            end
            local countLbl = label('', 11, Theme.Muted, false, Enum.TextXAlignment.Right)
            countLbl.AnchorPoint = Vector2.new(1, 0)
            countLbl.Position = UDim2.new(1, 0, 0, isTextarea and 132 or 36)
            countLbl.Size = UDim2.new(0, 90, 0, 16)
            countLbl.Parent = inner
            local function refreshCount()
                if iOpts.MaxLength then
                    countLbl.Text = tostring(#box.Text) .. '/' .. tostring(iOpts.MaxLength)
                    countLbl.Visible = true
                else
                    countLbl.Visible = false
                end
            end
            box:GetPropertyChangedSignal('Text'):Connect(function()
                if iOpts.MaxLength and #box.Text > iOpts.MaxLength then
                    box.Text = string.sub(box.Text, 1, iOpts.MaxLength)
                end
                if iOpts.Numeric then
                    box.Text = string.gsub(box.Text, '[^%d%.%-]', '')
                end
                refreshCount()
            end)
            refreshCount()
            if isTextarea then
                el:_setInnerHeight(148)
            end
            box.FocusLost:Connect(function()
                local value = box.Text
                if iOpts.Validator then
                    local ok, valid, msg = pcall(iOpts.Validator, value)
                    if not ok or not valid then
                        ThorUI:Notify({
                            Title = iOpts.Title or 'Input',
                            Content = msg or 'Input tidak valid.',
                            Duration = 3,
                        })
                        box.Text = el.Value
                        return
                    end
                end
                el:SetValue(value)
            end)
            return el
        end

        function Tab:Keybind(kOpts)
            local card, inner, el = newCard(kOpts, 36)
            local function toKeyCode(v)
                if type(v) == 'string' then
                    return Enum.KeyCode[v] or Enum.KeyCode.E
                end
                return v or Enum.KeyCode.E
            end
            el.Value = toKeyCode(kOpts.Value or kOpts.Default)
            local btn4 = create('TextButton', {
                BackgroundColor3 = Theme.CardHover,
                Text = el.Value.Name,
                TextSize = 13,
                TextColor3 = Theme.Accent,
                Font = FONT_BOLD,
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 2),
                Size = UDim2.new(0, 110, 0, 32),
                Parent = inner,
            }, { corner(9), stroke(Theme.Stroke, 0.4, 1) })
            function el:SetValue(v, fire)
                el.Value = toKeyCode(v)
                btn4.Text = el.Value and el.Value.Name or 'None'
                if kOpts.Flag then
                    ThorUI.Flags[kOpts.Flag] = el.Value
                end
                if fire ~= false then
                    safeCallback(kOpts.Callback, el.Value, el.Value and el.Value.Name)
                end
            end
            if kOpts.Flag then
                ThorUI.Flags[kOpts.Flag] = el.Value
            end
            btn4.MouseButton1Click:Connect(function()
                btn4.Text = '...'
                local conn
                conn = UserInputService.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        conn:Disconnect()
                        el:SetValue(input.KeyCode)
                    end
                end)
            end)
            if kOpts.OnPressed then
                table.insert(
                    Window.Connections,
                    UserInputService.InputBegan:Connect(function(input, processed)
                        if not processed and input.KeyCode == el.Value then
                            safeCallback(kOpts.OnPressed)
                        end
                    end)
                )
            end
            return el
        end

        function Tab:Colorpicker(cOpts)
            local card, inner, el = newCard(cOpts, 36)
            el.Value = cOpts.Default or cOpts.Value or Theme.Accent
            el.Transparency = cOpts.Transparency or 0
            local swatch = create('TextButton', {
                BackgroundColor3 = el.Value,
                Text = '',
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 2),
                Size = UDim2.new(0, 64, 0, 32),
                Parent = inner,
            }, { corner(9), stroke(Theme.Stroke, 0.3, 1) })
            local palette = create('Frame', {
                BackgroundTransparency = 1,
                Visible = false,
                Position = UDim2.new(0, 0, 0, 44),
                Size = UDim2.new(1, 0, 0, 36),
                Parent = inner,
            }, {
                create('UIListLayout', {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 7),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }),
            })
            local colors = {
                Color3.fromRGB(255, 215, 0),
                Color3.fromRGB(255, 140, 0),
                Color3.fromRGB(255, 80, 80),
                Color3.fromRGB(255, 105, 180),
                Color3.fromRGB(160, 100, 255),
                Color3.fromRGB(80, 160, 255),
                Color3.fromRGB(80, 220, 130),
                Color3.fromRGB(245, 245, 250),
                Color3.fromRGB(20, 20, 28),
            }
            function el:SetValue(v, fire)
                el.Value = v
                swatch.BackgroundColor3 = v
                swatch.BackgroundTransparency = el.Transparency
                if cOpts.Flag then
                    ThorUI.Flags[cOpts.Flag] = v
                end
                if fire ~= false then
                    safeCallback(cOpts.Callback, v, el.Transparency)
                end
            end
            function el:SetTransparency(t, fire)
                el.Transparency = math.clamp(t or 0, 0, 1)
                swatch.BackgroundTransparency = el.Transparency
                if fire ~= false then
                    safeCallback(cOpts.Callback, el.Value, el.Transparency)
                end
            end
            if cOpts.Flag then
                ThorUI.Flags[cOpts.Flag] = el.Value
            end
            for i, col in ipairs(colors) do
                local b = create('TextButton', {
                    BackgroundColor3 = col,
                    Text = '',
                    AutoButtonColor = false,
                    LayoutOrder = i,
                    Size = UDim2.new(0, 34, 0, 34),
                    Parent = palette,
                }, { corner(9), stroke(Theme.Stroke, 0.35, 1) })
                b.MouseButton1Click:Connect(function()
                    el:SetValue(col)
                    palette.Visible = false
                    transpRow.Visible = false
                    hsvRow.Visible = false
                    el:_setInnerHeight(el._baseInnerHeight)
                end)
            end
            local transpRow = create('Frame', {
                BackgroundTransparency = 1,
                Visible = false,
                Position = UDim2.new(0, 0, 0, 88),
                Size = UDim2.new(1, 0, 0, 30),
                Parent = inner,
            })
            local transpLbl = label('Transparency', 12, Theme.Muted)
            transpLbl.Size = UDim2.new(0, 90, 1, 0)
            transpLbl.Parent = transpRow
            local transpTrack = create('TextButton', {
                BackgroundColor3 = Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 96, 0.5, -4),
                Size = UDim2.new(1, -150, 0, 8),
                Parent = transpRow,
            }, { corner(4) })
            local transpFill = create('Frame', {
                BackgroundColor3 = Theme.Accent,
                BorderSizePixel = 0,
                Size = UDim2.new(el.Transparency, 0, 1, 0),
                Parent = transpTrack,
            }, { corner(4) })
            local transpVal =
                label(string.format('%.2f', el.Transparency), 12, Theme.Accent, true, Enum.TextXAlignment.Right)
            transpVal.AnchorPoint = Vector2.new(1, 0)
            transpVal.Position = UDim2.new(1, 0, 0, 0)
            transpVal.Size = UDim2.new(0, 46, 1, 0)
            transpVal.Parent = transpRow
            local transpDragging = false
            local function transpFromInput(input)
                local pct = math.clamp(
                    (input.Position.X - transpTrack.AbsolutePosition.X) / math.max(transpTrack.AbsoluteSize.X, 1),
                    0,
                    1
                )
                transpFill.Size = UDim2.new(pct, 0, 1, 0)
                transpVal.Text = string.format('%.2f', pct)
                el:SetTransparency(pct)
            end
            transpTrack.InputBegan:Connect(function(input)
                if
                    input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch
                then
                    transpDragging = true
                    transpFromInput(input)
                end
            end)
            table.insert(
                Window.Connections,
                UserInputService.InputChanged:Connect(function(input)
                    if
                        transpDragging
                        and (
                            input.UserInputType == Enum.UserInputType.MouseMovement
                            or input.UserInputType == Enum.UserInputType.Touch
                        )
                    then
                        transpFromInput(input)
                    end
                end)
            )
            table.insert(
                Window.Connections,
                UserInputService.InputEnded:Connect(function()
                    transpDragging = false
                end)
            )

            -- HSV picker (hue, saturation, value, hex)
            local hsvRow = create('Frame', {
                BackgroundTransparency = 1,
                Visible = false,
                Position = UDim2.new(0, 0, 0, 124),
                Size = UDim2.new(1, 0, 0, 132),
                Parent = inner,
            })
            local hue, sat, val = el.Value:ToHSV()
            local hsvSliders = {}
            local function hsvRender()
                local col = Color3.fromHSV(hue, sat, val)
                el:SetValue(col, false)
                safeCallback(cOpts.Callback, col, el.Transparency)
                for _, item in ipairs(hsvSliders) do
                    item.Fill.Size = UDim2.new(item.Get(), 0, 1, 0)
                    item.ValueLabel.Text = string.format('%.2f', item.Get())
                end
                if hsvSliders.HexBox then
                    hsvSliders.HexBox.Text = string.format(
                        '#%02X%02X%02X',
                        math.floor(col.R * 255 + 0.5),
                        math.floor(col.G * 255 + 0.5),
                        math.floor(col.B * 255 + 0.5)
                    )
                end
            end
            local function hsvSlider(name, y, get, set, fillColor)
                local lbl = label(name, 12, Theme.Muted)
                lbl.Position = UDim2.new(0, 0, 0, y)
                lbl.Size = UDim2.new(0, 90, 0, 24)
                lbl.Parent = hsvRow
                local track = create('TextButton', {
                    BackgroundColor3 = Theme.CardHover,
                    Text = '',
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 96, 0, y + 8),
                    Size = UDim2.new(1, -150, 0, 8),
                    Parent = hsvRow,
                }, { corner(4) })
                local fill = create('Frame', {
                    BackgroundColor3 = fillColor,
                    BorderSizePixel = 0,
                    Size = UDim2.new(get(), 0, 1, 0),
                    Parent = track,
                }, { corner(4) })
                local valueLbl = label(string.format('%.2f', get()), 12, Theme.Accent, true, Enum.TextXAlignment.Right)
                valueLbl.AnchorPoint = Vector2.new(1, 0)
                valueLbl.Position = UDim2.new(1, 0, 0, y)
                valueLbl.Size = UDim2.new(0, 46, 0, 24)
                valueLbl.Parent = hsvRow
                local item = { Fill = fill, ValueLabel = valueLbl, Get = get }
                table.insert(hsvSliders, item)
                local dragging = false
                local function fromInput(input)
                    local pct = math.clamp(
                        (input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1),
                        0,
                        1
                    )
                    set(pct)
                    hsvRender()
                end
                track.InputBegan:Connect(function(input)
                    if
                        input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch
                    then
                        dragging = true
                        fromInput(input)
                    end
                end)
                table.insert(
                    Window.Connections,
                    UserInputService.InputChanged:Connect(function(input)
                        if
                            dragging
                            and (
                                input.UserInputType == Enum.UserInputType.MouseMovement
                                or input.UserInputType == Enum.UserInputType.Touch
                            )
                        then
                            fromInput(input)
                        end
                    end)
                )
                table.insert(
                    Window.Connections,
                    UserInputService.InputEnded:Connect(function()
                        dragging = false
                    end)
                )
                return item
            end
            hsvSlider('Hue', 0, function()
                return hue
            end, function(v)
                hue = v
            end, Color3.fromRGB(255, 120, 120))
            hsvSlider('Saturation', 30, function()
                return sat
            end, function(v)
                sat = v
            end, Theme.Accent)
            hsvSlider('Value', 60, function()
                return val
            end, function(v)
                val = v
            end, Color3.fromRGB(245, 245, 250))
            local hexLbl = label('Hex', 12, Theme.Muted)
            hexLbl.Position = UDim2.new(0, 0, 0, 94)
            hexLbl.Size = UDim2.new(0, 90, 0, 28)
            hexLbl.Parent = hsvRow
            local hexBox = create('TextBox', {
                BackgroundColor3 = Theme.CardHover,
                Text = '#FFD700',
                TextSize = 13,
                TextColor3 = Theme.Text,
                Font = FONT_MONO,
                ClearTextOnFocus = false,
                Position = UDim2.new(0, 96, 0, 94),
                Size = UDim2.new(0, 110, 0, 28),
                Parent = hsvRow,
            }, { corner(8), stroke(Theme.Stroke, 0.4, 1) })
            hsvSliders.HexBox = hexBox
            hexBox.FocusLost:Connect(function(enter)
                if not enter then
                    return
                end
                local hex = string.gsub(hexBox.Text, '#', '')
                local r = tonumber(string.sub(hex, 1, 2), 16)
                local g = tonumber(string.sub(hex, 3, 4), 16)
                local b = tonumber(string.sub(hex, 5, 6), 16)
                if r and g and b then
                    hue, sat, val = Color3.fromRGB(r, g, b):ToHSV()
                    hsvRender()
                end
            end)
            function el:SetHSV(h, sv, v)
                hue, sat, val = h or hue, sv or sat, v or val
                hsvRender()
            end
            function el:GetHSV()
                return hue, sat, val
            end
            hsvRender()
            swatch.MouseButton1Click:Connect(function()
                palette.Visible = not palette.Visible
                transpRow.Visible = palette.Visible
                hsvRow.Visible = palette.Visible
                el:_setInnerHeight(palette.Visible and 262 or el._baseInnerHeight)
            end)
            return el
        end

        function Tab:Code(codeOpts)
            local card, inner, el = newCard(codeOpts, 20)
            local codeWidth = math.max(Window.Width - sidebarWidth - 28 - 28 - 24 - 70, 90)
            local codeHeight = measureTextHeight(codeOpts.Code or '', 12, FONT_MONO, codeWidth)
            local holder = create('Frame', {
                BackgroundColor3 = Theme.Background,
                Position = UDim2.new(0, 0, 0, 26),
                Size = UDim2.new(1, 0, 0, codeHeight + 20),
                Parent = inner,
            }, { corner(9), stroke(Theme.Stroke, 0.5, 1), padding(12, 12, 10, 10) })
            local codeLbl = create('TextLabel', {
                BackgroundTransparency = 1,
                Text = ThorUI.Highlighter and ThorUI.Highlighter.Highlight(codeOpts.Code or '')
                    or (codeOpts.Code or ''),
                TextSize = 12,
                TextColor3 = Theme.Accent,
                Font = FONT_MONO,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true,
                Size = UDim2.new(1, -70, 0, codeHeight),
                Parent = holder,
            })
            el:_setInnerHeight(26 + codeHeight + 20)
            local copyBtn = create('TextButton', {
                BackgroundColor3 = Theme.CardHover,
                Text = 'Copy',
                TextSize = 12,
                TextColor3 = Theme.Text,
                Font = FONT_BOLD,
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 0),
                Size = UDim2.new(0, 58, 0, 28),
                Parent = holder,
            }, { corner(8) })
            el.Code = codeOpts.Code or ''
            el._onCopy = {}
            function el:OnCopy(fn)
                table.insert(el._onCopy, fn)
            end
            function el:SetCode(code)
                el.Code = code
                codeLbl.Text = code
            end
            copyBtn.MouseButton1Click:Connect(function()
                if setclipboard then
                    pcall(setclipboard, el.Code)
                end
                copyBtn.Text = 'Copied'
                for _, fn in ipairs(el._onCopy) do
                    safeCallback(fn)
                end
                task.delay(1.2, function()
                    copyBtn.Text = 'Copy'
                end)
            end)
            return el
        end

        function Tab:Divider()
            order += 1
            local line = create('Frame', {
                BackgroundColor3 = Theme.Stroke,
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 1),
                LayoutOrder = order,
                Parent = Tab._parent or page,
            })
            local obj = { Frame = line }
            function obj:Destroy()
                line:Destroy()
            end
            return obj
        end

        function Tab:Space(height)
            order += 1
            local spacer = create('Frame', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, height or 12),
                LayoutOrder = order,
                Parent = Tab._parent or page,
            })
            local obj = { Frame = spacer }
            function obj:Destroy()
                spacer:Destroy()
            end
            return obj
        end

        function Tab:HStack(stackOpts)
            stackOpts = stackOpts or {}
            order += 1
            local row = create('Frame', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = order,
                Parent = Tab._parent or page,
            }, {
                create('UIListLayout', {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, stackOpts.Padding or 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }),
            })
            local stack = setmetatable({ Frame = row, _columns = 0 }, { __index = Tab._delegateTo(row) })
            function stack:VStack()
                stack._columns += 1
                local column = create('Frame', {
                    BackgroundTransparency = 1,
                    LayoutOrder = stack._columns,
                    Size = UDim2.new(0.5, -4, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = row,
                }, {
                    create('UIListLayout', { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
                    create('UIFlexItem', { FlexMode = Enum.UIFlexMode.Fill }),
                })
                local vstack = setmetatable({ Frame = column }, { __index = Tab._delegateTo(column) })
                function vstack:Destroy()
                    column:Destroy()
                end
                return vstack
            end
            function stack:Destroy()
                row:Destroy()
            end
            return stack
        end

        function Tab:VStack()
            order += 1
            local column = create('Frame', {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = order,
                Parent = Tab._parent or page,
            }, {
                create('UIListLayout', { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
            })
            local vstack = setmetatable({ Frame = column }, { __index = Tab._delegateTo(column) })
            function vstack:Destroy()
                column:Destroy()
            end
            return vstack
        end

        function Tab:Viewport(vpOpts)
            vpOpts = vpOpts or {}
            local card, inner, el = newCard(
                { Title = vpOpts.Title or 'Viewport', Desc = vpOpts.Desc, Icon = vpOpts.Icon, Locked = vpOpts.Locked },
                20
            )
            local viewport = create('ViewportFrame', {
                BackgroundColor3 = Theme.Background,
                Position = UDim2.new(0, 0, 0, 28),
                Size = UDim2.new(1, 0, 0, vpOpts.Height or 220),
                Ambient = Color3.fromRGB(200, 190, 160),
                LightColor = Color3.fromRGB(255, 240, 200),
                LightDirection = Vector3.new(-1, -1, -1),
                Parent = inner,
            }, { corner(10), stroke(Theme.Stroke, 0.45, 1) })
            local world = create('WorldModel', { Parent = viewport })
            local cam = create('Camera', { Parent = viewport })
            viewport.CurrentCamera = cam
            local center, radius = Vector3.new(0, 0, 0), 6
            local function setObject(object)
                for _, child in ipairs(world:GetChildren()) do
                    child:Destroy()
                end
                if not object then
                    return
                end
                local clone = object:Clone()
                clone.Parent = world
                if clone:IsA('Model') then
                    local cf, size = clone:GetBoundingBox()
                    center, radius = cf.Position, math.max(size.X, size.Y, size.Z)
                elseif clone:IsA('BasePart') then
                    center, radius = clone.Position, math.max(clone.Size.X, clone.Size.Y, clone.Size.Z)
                end
                el.Object = clone
            end
            local yaw, pitch = math.rad(35), math.rad(20)
            local function updateCamera()
                local dist = radius * 2.2 + 4
                local offset = Vector3.new(
                    math.cos(pitch) * math.sin(yaw),
                    math.sin(pitch),
                    math.cos(pitch) * math.cos(yaw)
                ) * dist
                cam.CFrame = CFrame.lookAt(center + offset, center)
            end
            setObject(vpOpts.Object)
            updateCamera()
            function el:SetObject(object)
                setObject(object)
                updateCamera()
            end
            if vpOpts.Interactive then
                local dragging, lastPos = false, nil
                viewport.InputBegan:Connect(function(input)
                    if
                        input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch
                    then
                        dragging, lastPos = true, input.Position
                    end
                end)
                table.insert(
                    Window.Connections,
                    UserInputService.InputChanged:Connect(function(input)
                        if
                            dragging
                            and lastPos
                            and (
                                input.UserInputType == Enum.UserInputType.MouseMovement
                                or input.UserInputType == Enum.UserInputType.Touch
                            )
                        then
                            local delta = input.Position - lastPos
                            lastPos = input.Position
                            yaw -= delta.X * 0.01
                            pitch = math.clamp(pitch + delta.Y * 0.01, math.rad(-80), math.rad(80))
                            updateCamera()
                        end
                    end)
                )
                table.insert(
                    Window.Connections,
                    UserInputService.InputEnded:Connect(function()
                        dragging = false
                    end)
                )
            end
            el:_setInnerHeight(28 + (vpOpts.Height or 220))
            el.Viewport = viewport
            return el
        end

        function Tab:Image(imgOpts)
            imgOpts = imgOpts or {}
            local card, inner, el =
                newCard({ Title = imgOpts.Title or '', Desc = imgOpts.Desc, Locked = imgOpts.Locked }, 20)
            local img = create('ImageLabel', {
                BackgroundColor3 = Theme.Background,
                Image = imgOpts.Image or '',
                Position = UDim2.new(0, 0, 0, imgOpts.Title and 28 or 0),
                Size = UDim2.new(1, 0, 0, imgOpts.Height or 160),
                ScaleType = Enum.ScaleType.Crop,
                Parent = inner,
            }, { corner(10) })
            function el:SetImage(image)
                img.Image = image
            end
            el:_setInnerHeight((imgOpts.Title and 28 or 0) + (imgOpts.Height or 160))
            return el
        end

        function Tab:ProgressBar(pbOpts)
            pbOpts = pbOpts or {}
            local card, inner, el = newCard(pbOpts, 44)
            local minV = pbOpts.Min or 0
            local maxV = pbOpts.Max or 100
            el.Value = math.clamp(pbOpts.Value or pbOpts.Default or minV, minV, maxV)
            local track = create('Frame', {
                BackgroundColor3 = Theme.CardHover,
                Position = UDim2.new(0, 0, 0, 34),
                Size = UDim2.new(1, -64, 0, 10),
                Parent = inner,
            }, { corner(5) })
            local fill = create('Frame', {
                BackgroundColor3 = pbOpts.Color or Theme.Accent,
                BorderSizePixel = 0,
                Size = UDim2.new((el.Value - minV) / math.max(1, maxV - minV), 0, 1, 0),
                Parent = track,
            }, { corner(5) })
            local pct = label('', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            pct.AnchorPoint = Vector2.new(1, 0)
            pct.Position = UDim2.new(1, 0, 0, 28)
            pct.Size = UDim2.new(0, 56, 0, 20)
            pct.Parent = inner
            local function render()
                local frac = (el.Value - minV) / math.max(1, maxV - minV)
                tween(fill, 0.25, { Size = UDim2.new(frac, 0, 1, 0) })
                pct.Text = tostring(math.floor(frac * 100 + 0.5)) .. '%'
            end
            function el:SetValue(v)
                el.Value = math.clamp(tonumber(v) or minV, minV, maxV)
                render()
                safeCallback(pbOpts.Callback, el.Value)
                return el.Value
            end
            function el:SetMin(v)
                minV = v
                el:SetValue(el.Value)
            end
            function el:SetMax(v)
                maxV = v
                el:SetValue(el.Value)
            end
            render()
            return el
        end

        function Tab:Group(groupOpts)
            groupOpts = groupOpts or {}
            order += 1
            local holder = create('Frame', {
                BackgroundColor3 = Theme.Panel,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = order,
                Parent = Tab._parent or page,
            }, { corner(12), stroke(Theme.Stroke, 0.45, 1), padding(12, 12, 10, 12) })
            if groupOpts.Title then
                local gt = label(
                    (groupOpts.Icon and (resolveIcon(groupOpts.Icon) .. ' ') or '') .. groupOpts.Title,
                    14,
                    Theme.Accent,
                    true
                )
                gt.Size = UDim2.new(1, 0, 0, 22)
                gt.Parent = holder
            end
            local container = create('Frame', {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0, groupOpts.Title and 28 or 0),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = holder,
            }, {
                create('UIListLayout', { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
            })
            local group = setmetatable(
                { Title = groupOpts.Title, Frame = holder, Container = container },
                { __index = delegateTo(container) }
            )
            local function syncGroupHeight()
                local layout = container:FindFirstChildOfClass('UIListLayout')
                local contentH = layout and layout.AbsoluteContentSize.Y or 0
                holder.Size = UDim2.new(1, 0, 0, (groupOpts.Title and 28 or 0) + contentH + 22)
            end
            local groupLayout = container:FindFirstChildOfClass('UIListLayout')
            if groupLayout then
                groupLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(syncGroupHeight)
            end
            task.defer(syncGroupHeight)
            function group:Destroy()
                holder:Destroy()
            end
            table.insert(Window.Elements, group)
            return group
        end

        function Tab:Video(vidOpts)
            vidOpts = vidOpts or {}
            local card, inner, el = newCard({
                Title = vidOpts.Title or 'Video',
                Desc = vidOpts.Desc,
                Icon = vidOpts.Icon,
                Locked = vidOpts.Locked,
                Tooltip = vidOpts.Tooltip,
            }, 20)
            local video = create('VideoFrame', {
                BackgroundColor3 = Theme.Background,
                Video = vidOpts.Video or vidOpts.Url or '',
                Looped = vidOpts.Looped ~= false,
                Playing = vidOpts.Playing ~= false,
                Volume = vidOpts.Volume or 0,
                Position = UDim2.new(0, 0, 0, 28),
                Size = UDim2.new(1, 0, 0, vidOpts.Height or 200),
                Parent = inner,
            }, { corner(10), stroke(Theme.Stroke, 0.45, 1) })
            function el:Play()
                video.Playing = true
            end
            function el:Pause()
                video.Playing = false
            end
            function el:SetVideo(url)
                video.Video = url
            end
            el:_setInnerHeight(28 + (vidOpts.Height or 200))
            el.VideoFrame = video
            return el
        end

        function Tab:Label(lblOpts)
            if type(lblOpts) == 'string' then
                lblOpts = { Title = lblOpts }
            end
            lblOpts = lblOpts or {}
            local card, inner, el = newCard(lblOpts, 24)
            el._titleLabel.TextSize = lblOpts.TextSize or 14
            if lblOpts.Color then
                el._titleLabel.TextColor3 = lblOpts.Color
            end
            function el:SetText(text)
                el:SetTitle(text)
            end
            return el
        end

        -- WindUI-style aliases
        Tab.CreateSection = Tab.Section
        Tab.CreateParagraph = Tab.Paragraph
        Tab.CreateButton = Tab.Button
        Tab.CreateToggle = Tab.Toggle
        Tab.CreateSlider = Tab.Slider
        Tab.CreateDropdown = Tab.Dropdown
        Tab.CreateInput = Tab.Input
        Tab.CreateKeybind = Tab.Keybind
        Tab.CreateColorpicker = Tab.Colorpicker
        Tab.CreateDivider = Tab.Divider
        Tab.CreateSpace = Tab.Space
        Tab.CreateViewport = Tab.Viewport
        Tab.CreateProgressBar = Tab.ProgressBar
        Tab.CreateGroup = Tab.Group
        Tab.CreateVideo = Tab.Video
        Tab.CreateLabel = Tab.Label
        Tab.CreateImage = Tab.Image

        return Tab
    end
    Window.CreateTab = Window.Tab

    -- KeySystem gate
    Window.KeyUnlocked = true
    if opts.KeySystem then
        local ks = opts.KeySystem
        Window.KeyUnlocked = false
        local keyFile = Window.Folder .. '_key.txt'
        local function validateKey(key)
            if not key or key == '' then
                return false, 'Key kosong.'
            end
            if ks.KeyValidator then
                local ok, result, msg = pcall(ks.KeyValidator, key)
                if ok and result then
                    return true, msg or 'Key valid!'
                end
                return false, msg or 'Key tidak valid.'
            end
            if ks.Key then
                local keys = type(ks.Key) == 'table' and ks.Key or { ks.Key }
                for _, valid in ipairs(keys) do
                    if key == valid then
                        return true, 'Key valid!'
                    end
                end
                return false, 'Key tidak valid.'
            end
            if ks.API then
                for _, api in ipairs(ks.API) do
                    local service = ThorUI.Services[api.Type]
                    if api.Validator or api.Verify then
                        local fn = api.Validator or api.Verify
                        local ok, result, msg = pcall(fn, key, api)
                        if ok and result then
                            return true, msg or 'Key valid!'
                        end
                        return false, msg or 'Key tidak valid.'
                    elseif service and service.New then
                        local args = {}
                        for _, argName in ipairs(service.Args or {}) do
                            table.insert(args, api[argName])
                        end
                        local ok, instance = pcall(service.New, table.unpack(args))
                        if ok and instance and instance.Verify then
                            local ok2, result, msg = pcall(instance.Verify, key)
                            if ok2 and result then
                                return true, msg or 'Key valid!'
                            end
                            return false, msg or 'Key tidak valid.'
                        end
                        return false, 'Service ' .. tostring(api.Type) .. ' gagal diinisialisasi.'
                    end
                end
                return false,
                    'Verifikasi service (platoboost/pandadevelopment/luarmor/junkiedevelopment) butuh validator/API resmi yang belum terhubung di ThorUI — daftarkan ThorUI.Services atau KeyValidator.'
            end
            return false, 'KeySystem belum dikonfigurasi (isi Key, KeyValidator, atau API).'
        end
        Window._validateKey = validateKey

        local savedValid = false
        if ks.SaveKey and readfile and isfile and isfile(keyFile) then
            local ok, saved = pcall(readfile, keyFile)
            if ok and saved then
                local valid = validateKey((string.gsub(saved, '%s+$', '')))
                savedValid = valid
            end
        end
        if savedValid then
            Window.KeyUnlocked = true
        else
            local overlay = create('Frame', {
                Name = 'KeySystem',
                BackgroundColor3 = Theme.Background,
                BackgroundTransparency = 0.04,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 50,
                Parent = main,
            }, { corner(14) })
            local card = create('Frame', {
                BackgroundColor3 = Theme.Panel,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 360, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                ZIndex = 51,
                Parent = overlay,
            }, { corner(14), stroke(Theme.Accent, 0.5, 1), padding(22, 22, 20, 20) })
            local y = 0
            if ks.Thumbnail and ks.Thumbnail.Image and ks.Thumbnail.Image ~= '' then
                create('ImageLabel', {
                    BackgroundTransparency = 1,
                    Image = ks.Thumbnail.Image,
                    Size = UDim2.new(1, 0, 0, 90),
                    ScaleType = Enum.ScaleType.Crop,
                    ZIndex = 52,
                    Parent = card,
                }, { corner(10) })
                y = 100
                if ks.Thumbnail.Title then
                    local tt = label(ks.Thumbnail.Title, 13, Theme.Muted, true, Enum.TextXAlignment.Center)
                    tt.Position = UDim2.new(0, 0, 0, y)
                    tt.Size = UDim2.new(1, 0, 0, 18)
                    tt.ZIndex = 52
                    tt.Parent = card
                    y += 22
                end
            end
            local kTitle =
                label('🔑  ' .. (ks.Title or 'Key System'), 19, Theme.Text, true, Enum.TextXAlignment.Center)
            kTitle.Position = UDim2.new(0, 0, 0, y)
            kTitle.Size = UDim2.new(1, 0, 0, 26)
            kTitle.ZIndex = 52
            kTitle.Parent = card
            y += 30
            local kNote = label(
                ks.Note or ks.Description or 'Masukkan key untuk membuka ' .. Window.Title,
                13,
                Theme.Muted,
                false,
                Enum.TextXAlignment.Center
            )
            kNote.Position = UDim2.new(0, 0, 0, y)
            kNote.Size = UDim2.new(1, 0, 0, 0)
            kNote.AutomaticSize = Enum.AutomaticSize.Y
            kNote.TextWrapped = true
            kNote.ZIndex = 52
            kNote.Parent = card
            y += 34
            local keyBoxHolder = create('Frame', {
                BackgroundColor3 = Theme.Card,
                Position = UDim2.new(0, 0, 0, y),
                Size = UDim2.new(1, 0, 0, 40),
                ZIndex = 52,
                Parent = card,
            }, { corner(10), stroke(Theme.Stroke, 0.4, 1) })
            local keyBox = create('TextBox', {
                BackgroundTransparency = 1,
                PlaceholderText = 'Masukkan key...',
                PlaceholderColor3 = Theme.Muted,
                Text = '',
                TextSize = 14,
                TextColor3 = Theme.Text,
                Font = FONT,
                ClearTextOnFocus = false,
                TextXAlignment = Enum.TextXAlignment.Center,
                Size = UDim2.new(1, -20, 1, 0),
                Position = UDim2.new(0, 10, 0, 0),
                ZIndex = 53,
                Parent = keyBoxHolder,
            })
            y += 48
            local status = label('', 12, Theme.Danger, false, Enum.TextXAlignment.Center)
            status.Position = UDim2.new(0, 0, 0, y)
            status.Size = UDim2.new(1, 0, 0, 30)
            status.TextWrapped = true
            status.ZIndex = 52
            status.Parent = card
            y += 34
            local unlockBtn = create('TextButton', {
                BackgroundColor3 = Theme.Accent,
                Text = '⚡  Unlock',
                TextSize = 15,
                TextColor3 = Color3.fromRGB(10, 10, 5),
                Font = FONT_BOLD,
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, y),
                Size = UDim2.new(1, 0, 0, 40),
                ZIndex = 52,
                Parent = card,
            }, { corner(10) })
            y += 48
            local function tryUnlock()
                local key = keyBox.Text
                local valid, msg = validateKey(key)
                if valid then
                    status.TextColor3 = Theme.Success
                    status.Text = msg or 'Key valid!'
                    if ks.SaveKey and writefile then
                        pcall(writefile, keyFile, key)
                    end
                    Window.KeyUnlocked = true
                    task.delay(0.35, function()
                        tween(overlay, 0.3, { BackgroundTransparency = 1 })
                        task.delay(0.32, function()
                            overlay:Destroy()
                        end)
                    end)
                    ThorUI:Notify({ Title = Window.Title, Content = 'Key diterima. Selamat datang di ThorHub ⚡' })
                else
                    status.TextColor3 = Theme.Danger
                    status.Text = msg or 'Key tidak valid.'
                    warn('[ThorUI] KeySystem: ' .. tostring(msg))
                end
            end
            unlockBtn.MouseButton1Click:Connect(tryUnlock)
            keyBox.FocusLost:Connect(function(enter)
                if enter then
                    tryUnlock()
                end
            end)
            if ks.URL then
                local getKeyBtn = create('TextButton', {
                    BackgroundColor3 = Theme.Card,
                    Text = 'Get Key (copy link)',
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    Font = FONT_BOLD,
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 0, 0, y),
                    Size = UDim2.new(1, 0, 0, 36),
                    ZIndex = 52,
                    Parent = card,
                }, { corner(10), stroke(Theme.Stroke, 0.4, 1) })
                y += 44
                getKeyBtn.MouseButton1Click:Connect(function()
                    if setclipboard then
                        pcall(setclipboard, ks.URL)
                    end
                    status.TextColor3 = Theme.Accent
                    status.Text = 'Link get-key tersalin ke clipboard.'
                end)
            end
            for _, api in ipairs(ks.API or {}) do
                local service = ThorUI.Services[api.Type]
                local svcBtn = create('TextButton', {
                    BackgroundColor3 = Theme.Card,
                    Text = (api.Icon and (resolveIcon(api.Icon) .. ' ') or '')
                        .. (api.Title or (service and service.Name) or api.Type)
                        .. (api.Desc and (' — ' .. api.Desc) or ''),
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    Font = FONT,
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 0, 0, y),
                    Size = UDim2.new(1, 0, 0, 36),
                    ZIndex = 52,
                    Parent = card,
                }, { corner(10), stroke(Theme.Stroke, 0.4, 1) })
                y += 44
                svcBtn.MouseButton1Click:Connect(function()
                    if service and service.New then
                        local args = {}
                        for _, argName in ipairs(service.Args or {}) do
                            table.insert(args, api[argName])
                        end
                        local ok, instance = pcall(service.New, table.unpack(args))
                        if ok and instance and instance.Copy then
                            pcall(instance.Copy)
                            status.TextColor3 = Theme.Accent
                            status.Text = 'Link tersalin.'
                            return
                        end
                    end
                    status.TextColor3 = Theme.Danger
                    status.Text = 'Service ' .. tostring(api.Type) .. ' belum terhubung — butuh validator/API resmi.'
                end)
            end
            Window.KeySystemOverlay = overlay
        end
    end

    if opts.Notify ~= false then
        ThorUI:Notify({
            Title = Window.Title,
            Content = Window.KeyUnlocked and ('Loaded. Press ' .. Window.ToggleKey.Name .. ' to hide / show.')
                or 'Masukkan key untuk membuka.',
            Duration = 4,
        })
    end

    return Window
end

-- Ditulis langsung di VS Code, gaya ThorHub
function ThorUI:GetVersionInfo()
    return ThorUI.Version
end
-- Modul Utils ThorUI, diketik langsung di VS Code
local Utils = {}
ThorUI.Utils = Utils
function Utils.Clamp(v, minV, maxV)
    return math.clamp(v, minV, maxV)
end
function Utils.Lerp(a, b, t)
    return a + (b - a) * t
end
function Utils.Round(v, places)
    local mult = 10 ^ (places or 0)
    return math.floor(v * mult + 0.5) / mult
end
function Utils.FormatNumber(v)
    local text = tostring(math.floor(v))
    local out = text:reverse():gsub('(%d%d%d)', '%1,'):reverse()
    return (out:gsub('^,', ''))
end
function Utils.FormatTime(seconds)
    local m = math.floor(seconds / 60)
    local s = math.floor(seconds % 60)
    return string.format('%02d:%02d', m, s)
end
function Utils.TableCopy(t)
    local out = {}
    for k, v in pairs(t or {}) do
        out[k] = type(v) == 'table' and Utils.TableCopy(v) or v
    end
    return out
end
function Utils.TableMerge(a, b)
    local out = Utils.TableCopy(a or {})
    for k, v in pairs(b or {}) do
        out[k] = v
    end
    return out
end
function Utils.Trim(text)
    return (string.gsub(text or '', '^%s*(.-)%s*$', '%1'))
end
function Utils.Split(text, sep)
    local out = {}
    for part in string.gmatch(text or '', '[^' .. (sep or ',') .. ']+') do
        table.insert(out, part)
    end
    return out
end
function Utils.ColorToHex(color)
    return string.format('#%02X%02X%02X', color.R * 255, color.G * 255, color.B * 255)
end
function Utils.Debounce(wait, fn)
    local token = 0
    return function(...)
        token = token + 1
        local mine = token
        local args = { ... }
        task.delay(wait, function()
            if mine == token then
                fn(table.unpack(args))
            end
        end)
    end
end
-- Signal sederhana ala ThorHub
local Signal = {}
Signal.__index = Signal
ThorUI.Signal = Signal
function Signal.new()
    return setmetatable({ Handlers = {} }, Signal)
end
function Signal:Connect(fn)
    table.insert(self.Handlers, fn)
    return function()
        self:Disconnect(fn)
    end
end
function Signal:Disconnect(fn)
    for i, handler in ipairs(self.Handlers) do
        if handler == fn then
            table.remove(self.Handlers, i)
            break
        end
    end
end
function Signal:Fire(...)
    for _, handler in ipairs(self.Handlers) do
        task.spawn(handler, ...)
    end
end
function Signal:Destroy()
    table.clear(self.Handlers)
end
-- Animasi ThorHub
local Animations = {}
ThorUI.Animations = Animations
function Animations.FadeIn(frame, duration)
    frame.Visible = true
    return Creator.Tween(frame, duration or 0.25, { BackgroundTransparency = 0 })
end
function Animations.FadeOut(frame, duration)
    local tw = Creator.Tween(frame, duration or 0.25, { BackgroundTransparency = 1 })
    tw.Completed:Connect(function()
        frame.Visible = false
    end)
    return tw
end
function Animations.SlideIn(frame, offset, duration)
    local target = frame.Position
    frame.Position = target + UDim2.new(0, offset or 40, 0, 0)
    return Creator.Tween(frame, duration or 0.3, { Position = target })
end
function Animations.Pop(frame, duration)
    local scale = frame:FindFirstChildOfClass('UIScale')
    if not scale then
        scale = Creator.New('UIScale', { Scale = 0.9, Parent = frame })
    end
    return Creator.Tween(scale, duration or 0.25, { Scale = 1 })
end
-- Komponen UI ThorHub, setara WindUI
local Components = {}
ThorUI.Components = Components
function Components.Checkbox(parent, opts)
    opts = opts or {}
    local value = opts.Value or false
    local box = Creator.New('TextButton', {
        BackgroundColor3 = value and Theme.Accent or Theme.CardHover,
        Text = value and 'OK' or '',
        TextColor3 = Color3.fromRGB(10, 10, 5),
        AutoButtonColor = false,
        Size = UDim2.new(0, 26, 0, 26),
        Parent = parent,
    })
    Creator.Corner(box, 7)
    Creator.Stroke(box, Theme.Stroke, 0.3, 1)
    local obj = { Frame = box, Value = value }
    function obj:SetValue(v, fire)
        obj.Value = v == true
        box.BackgroundColor3 = obj.Value and Theme.Accent or Theme.CardHover
        box.Text = obj.Value and 'OK' or ''
        if fire ~= false then
            safeCallback(opts.Callback, obj.Value)
        end
    end
    box.MouseButton1Click:Connect(function()
        obj:SetValue(not obj.Value)
    end)
    return obj
end
function Components.Label(parent, text, size, color)
    local lbl = label(text or '', size or 14, color or Theme.Text, false)
    lbl.Parent = parent
    return lbl
end
function Components.Tag(parent, text, color)
    local tag = label(text or '', 12, Color3.fromRGB(10, 10, 5), true, Enum.TextXAlignment.Center)
    tag.BackgroundColor3 = color or Theme.Accent
    tag.AutomaticSize = Enum.AutomaticSize.X
    tag.Size = UDim2.new(0, 0, 0, 22)
    tag.Parent = parent
    Creator.Corner(tag, 11)
    Creator.Padding(tag, 10, 10, 0, 0)
    return tag
end
function Components.Tooltip(parent, text)
    local tip = label(text or '', 12, Theme.Text, false, Enum.TextXAlignment.Center)
    tip.BackgroundColor3 = Theme.Panel
    tip.AutomaticSize = Enum.AutomaticSize.XY
    tip.Visible = false
    tip.ZIndex = 40
    tip.AnchorPoint = Vector2.new(0.5, 1)
    tip.Position = UDim2.new(0.5, 0, 0, -6)
    tip.Parent = parent
    Creator.Corner(tip, 8)
    Creator.Padding(tip, 10, 10, 5, 5)
    parent.MouseEnter:Connect(function()
        tip.Visible = true
    end)
    parent.MouseLeave:Connect(function()
        tip.Visible = false
    end)
    return tip
end
function Components.ScrollSlider(parent, opts)
    opts = opts or {}
    local minV = opts.Min or 0
    local maxV = opts.Max or 100
    local obj = { Value = opts.Value or minV }
    local track = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 8),
        Parent = parent,
    })
    Creator.Corner(track, 4)
    local fill = Creator.New('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
        Parent = track,
    })
    Creator.Corner(fill, 4)
    function obj:SetValue(v, fire)
        obj.Value = math.clamp(v, minV, maxV)
        fill.Size = UDim2.new((obj.Value - minV) / math.max(maxV - minV, 1), 0, 1, 0)
        if fire ~= false then
            safeCallback(opts.Callback, obj.Value)
        end
    end
    local dragging = false
    local function fromInput(input)
        local pct = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        obj:SetValue(minV + pct * (maxV - minV))
    end
    track.InputBegan:Connect(function(input)
        dragging = true
        fromInput(input)
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging then
            fromInput(input)
        end
    end)
    UserInputService.InputEnded:Connect(function()
        dragging = false
    end)
    obj:SetValue(obj.Value, false)
    obj.Frame = track
    return obj
end
-- Discord dan registry ThorHub
function ThorUI:Discord(opts)
    opts = opts or {}
    local invite = opts.Invite or opts.Url or ''
    return ThorUI:Popup({
        Title = opts.Title or 'ThorHub Discord',
        Content = opts.Content or 'Gabung komunitas ThorHub.',
        Icon = 'chat',
        Buttons = {
            {
                Title = 'Copy Invite',
                Variant = 'Primary',
                Callback = function()
                    if setclipboard then
                        pcall(setclipboard, invite)
                    end
                end,
            },
            { Title = 'Tutup', Variant = 'Secondary' },
        },
    })
end
ThorUI.Elements = {}
function ThorUI:RegisterElement(name, builder)
    ThorUI.Elements[name] = builder
    return builder
end
function ThorUI:GetElement(name)
    return ThorUI.Elements[name]
end
function ThorUI:ListElements()
    local names = {}
    for name in pairs(ThorUI.Elements) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end
function ThorUI:GetWindows()
    return ThorUI._windows
end
function ThorUI:DestroyAll()
    for _, win in ipairs(ThorUI._windows) do
        if win.Destroy then
            win:Destroy()
        end
    end
    table.clear(ThorUI._windows)
end
-- Theme editor ThorHub
function ThorUI:CreateTheme(name, colors)
    local base = Utils.TableCopy(ThorUI.Themes.ThorHub)
    for key, value in pairs(colors or {}) do
        base[key] = value
    end
    ThorUI.Themes[name] = base
    return base
end
function ThorUI:GetTheme(name)
    return ThorUI.Themes[name or ThorUI.CurrentTheme]
end
function ThorUI:ExportTheme(name)
    local theme = ThorUI:GetTheme(name)
    local out = {}
    for key, value in pairs(theme) do
        if typeof(value) == 'Color3' then
            out[key] = Utils.ColorToHex(value)
        end
    end
    return HttpService:JSONEncode(out)
end
-- Registry icon ThorHub
ThorUI.Icons = ThorUI.Icons or {}
function ThorUI:RegisterIcon(name, glyph)
    ThorUI.Icons[name] = glyph
    return glyph
end
function ThorUI:GetIcon(name)
    return resolveIcon(name)
end
-- Suara UI ThorHub
local Sounds = {}
ThorUI.Sounds = Sounds
function Sounds.Play(id, volume)
    local sound = Instance.new('Sound')
    sound.SoundId = id
    sound.Volume = volume or 0.5
    sound.Parent = game:GetService('SoundService')
    sound:Play()
    sound.Ended:Connect(function()
        sound:Destroy()
    end)
    return sound
end
function Sounds.Click()
    return Sounds.Play('rbxassetid://6895079853', 0.35)
end
-- Drag dan resize ThorHub
local Drag = {}
ThorUI.Drag = Drag
function Drag.MakeDraggable(handle, frame, onEnd)
    local dragging = false
    local startInput, startPos
    handle.InputBegan:Connect(function(input)
        if
            input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        then
            dragging = true
            startInput = input.Position
            startPos = frame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and startInput then
            local delta = input.Position - startInput
            frame.Position =
                UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function()
        if dragging and onEnd then
            onEnd(frame.Position)
        end
        dragging = false
    end)
end
function Drag.MakeResizable(handle, frame, minSize, maxSize)
    local resizing = false
    local startInput, startSize
    handle.InputBegan:Connect(function(input)
        resizing = true
        startInput = input.Position
        startSize = frame.Size
    end)
    UserInputService.InputChanged:Connect(function(input)
        if resizing and startInput then
            local delta = input.Position - startInput
            local w = math.clamp(
                startSize.X.Offset + delta.X,
                (minSize and minSize.X) or 320,
                (maxSize and maxSize.X) or 1400
            )
            local h = math.clamp(
                startSize.Y.Offset + delta.Y,
                (minSize and minSize.Y) or 240,
                (maxSize and maxSize.Y) or 1000
            )
            frame.Size = UDim2.new(0, w, 0, h)
        end
    end)
    UserInputService.InputEnded:Connect(function()
        resizing = false
    end)
end
-- Layout ThorHub
local Layout = {}
ThorUI.Layout = Layout
function Layout.List(parent, padding, direction)
    local list = Instance.new('UIListLayout')
    list.Padding = UDim.new(0, padding or 8)
    list.FillDirection = direction or Enum.FillDirection.Vertical
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = parent
    return list
end
function Layout.Grid(parent, cellSize, padding)
    local grid = Instance.new('UIGridLayout')
    grid.CellSize = cellSize or UDim2.new(0, 160, 0, 90)
    grid.CellPadding = UDim2.new(0, padding or 8, 0, padding or 8)
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.Parent = parent
    return grid
end
function Layout.Gradient(frame, colors, rotation)
    local grad = Instance.new('UIGradient')
    local seq = {}
    for i, color in ipairs(colors or { Theme.Accent, Theme.Accent2 }) do
        local pos = (#colors > 1) and (i - 1) / (#colors - 1) or 0
        table.insert(seq, ColorSequenceKeypoint.new(pos, color))
    end
    grad.Color = ColorSequence.new(seq)
    grad.Rotation = rotation or 0
    grad.Parent = frame
    return grad
end
function Layout.Shadow(frame, transparency)
    local shadow = Creator.New('ImageLabel', {
        BackgroundTransparency = 1,
        ImageTransparency = transparency or 0.55,
        Image = 'rbxassetid://6014261993',
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(49, 49, 450, 450),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 4),
        Size = UDim2.new(1, 36, 1, 36),
        ZIndex = frame.ZIndex - 1,
        Parent = frame,
    })
    return shadow
end
-- Antrian notifikasi ThorHub
local NotifyQueue = { Items = {}, Busy = false }
ThorUI.NotifyQueue = NotifyQueue
function NotifyQueue.Push(opts)
    table.insert(NotifyQueue.Items, opts)
    NotifyQueue.Run()
end
function NotifyQueue.Run()
    if NotifyQueue.Busy then
        return
    end
    local opts = table.remove(NotifyQueue.Items, 1)
    if not opts then
        return
    end
    NotifyQueue.Busy = true
    ThorUI:Notify(opts)
    task.delay(opts.Duration or 4, function()
        NotifyQueue.Busy = false
        NotifyQueue.Run()
    end)
end
function ThorUI:NotifyQueued(opts)
    NotifyQueue.Push(opts)
end
-- Manajer keybind ThorHub
local Keybinds = {}
ThorUI.Keybinds = Keybinds
function Keybinds.Bind(key, fn)
    Keybinds[key] = fn
end
function Keybinds.Unbind(key)
    Keybinds[key] = nil
end
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then
        return
    end
    local fn = Keybinds[input.KeyCode]
    if fn then
        task.spawn(fn)
    end
end)
-- Profil pemain ThorHub
local Profile = {}
ThorUI.Profile = Profile
function Profile.Get(player)
    player = player or LocalPlayer
    return {
        Name = player.Name,
        DisplayName = player.DisplayName,
        UserId = player.UserId,
        Thumbnail = 'rbxasset://type=AvatarHeadShot&id=' .. player.UserId .. '&w=150&h=150',
    }
end
function Profile.Card(parent, player)
    local data = Profile.Get(player)
    local card = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, 64),
        Parent = parent,
    })
    Creator.Corner(card, 12)
    Creator.Stroke(card, Theme.Stroke, 0.35, 1)
    local avatar = Creator.New('ImageLabel', {
        BackgroundTransparency = 1,
        Image = data.Thumbnail,
        Position = UDim2.new(0, 10, 0, 10),
        Size = UDim2.new(0, 44, 0, 44),
        Parent = card,
    })
    Creator.Corner(avatar, 22)
    local name = label(data.DisplayName, 16, Theme.Text, true)
    name.Position = UDim2.new(0, 66, 0, 12)
    name.Size = UDim2.new(1, -76, 0, 22)
    name.Parent = card
    local sub = label('@' .. data.Name, 13, Theme.Muted, false)
    sub.Position = UDim2.new(0, 66, 0, 34)
    sub.Size = UDim2.new(1, -76, 0, 18)
    sub.Parent = card
    return card
end
-- Pencarian elemen ThorHub
local SearchIndex = { Entries = {} }
ThorUI.SearchIndex = SearchIndex
function SearchIndex.Add(title, tab, element)
    table.insert(SearchIndex.Entries, { Title = title, Tab = tab, Element = element })
end
function SearchIndex.Query(text)
    text = string.lower(text or '')
    local out = {}
    for _, entry in ipairs(SearchIndex.Entries) do
        if text == '' or string.find(string.lower(entry.Title), text, 1, true) then
            table.insert(out, entry)
        end
    end
    return out
end
function SearchIndex.Clear()
    table.clear(SearchIndex.Entries)
end
-- Warna dan kontras ThorHub
local Colors = {}
ThorUI.Colors = Colors
function Colors.Blend(a, b, t)
    return Color3.new(Utils.Lerp(a.R, b.R, t), Utils.Lerp(a.G, b.G, t), Utils.Lerp(a.B, b.B, t))
end
function Colors.Lighten(color, amount)
    return Colors.Blend(color, Color3.new(1, 1, 1), amount or 0.15)
end
function Colors.Darken(color, amount)
    return Colors.Blend(color, Color3.new(0, 0, 0), amount or 0.15)
end
function Colors.Luminance(color)
    return 0.2126 * color.R + 0.7152 * color.G + 0.0722 * color.B
end
function Colors.TextOn(background)
    if Colors.Luminance(background) > 0.55 then
        return Color3.fromRGB(12, 12, 8)
    end
    return Color3.fromRGB(245, 245, 240)
end
function Colors.FromHex(hex)
    hex = string.gsub(hex or '#FFD700', '#', '')
    local r = tonumber(string.sub(hex, 1, 2), 16) or 255
    local g = tonumber(string.sub(hex, 3, 4), 16) or 215
    local b = tonumber(string.sub(hex, 5, 6), 16) or 0
    return Color3.fromRGB(r, g, b)
end
-- Teks dan markdown ringan ThorHub
local Text = {}
ThorUI.Text = Text
function Text.Bold(value)
    return '<b>' .. tostring(value) .. '</b>'
end
function Text.Colored(value, hex)
    return '<font color="' .. hex .. '">' .. tostring(value) .. '</font>'
end
function Text.Strip(value)
    return (string.gsub(tostring(value or ''), '<[^>]->', ''))
end
function Text.Truncate(value, maxLen)
    value = tostring(value or '')
    if #value <= maxLen then
        return value
    end
    return string.sub(value, 1, maxLen - 3) .. '...'
end
-- Penyimpanan ThorHub
local Storage = {}
ThorUI.Storage = Storage
function Storage.Available()
    return type(writefile) == 'function' and type(readfile) == 'function'
end
function Storage.Write(name, data)
    if not Storage.Available() then
        return false
    end
    local ok = pcall(writefile, 'ThorHub_' .. name .. '.json', HttpService:JSONEncode(data))
    return ok
end
function Storage.Read(name)
    if not Storage.Available() then
        return nil
    end
    local ok, raw = pcall(readfile, 'ThorHub_' .. name .. '.json')
    if not ok or not raw then
        return nil
    end
    local ok2, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if ok2 then
        return data
    end
    return nil
end
function Storage.Delete(name)
    if type(delfile) == 'function' then
        pcall(delfile, 'ThorHub_' .. name .. '.json')
    end
end
-- Info perangkat ThorHub
local Device = {}
ThorUI.Device = Device
function Device.IsMobile()
    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end
function Device.IsPC()
    return UserInputService.KeyboardEnabled
end
function Device.Viewport()
    local camera = workspace.CurrentCamera
    if camera then
        return camera.ViewportSize
    end
    return Vector2.new(1280, 720)
end
function Device.Scale()
    local size = Device.Viewport()
    if size.X < 700 then
        return 0.82
    end
    if size.X < 1100 then
        return 0.92
    end
    return 1
end
-- Watermark ThorHub
local Watermark = {}
ThorUI.Watermark = Watermark
function Watermark.Create(gui, text)
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.12,
        Position = UDim2.new(0, 14, 0, 14),
        Size = UDim2.new(0, 220, 0, 34),
        ZIndex = 60,
        Parent = gui,
    })
    Creator.Corner(frame, 10)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local lbl = label(text or 'ThorHub', 14, Theme.Accent, true, Enum.TextXAlignment.Center)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.Parent = frame
    Watermark.Frame = frame
    Watermark.Label = lbl
    return frame
end
function Watermark.SetText(text)
    if Watermark.Label then
        Watermark.Label.Text = text
    end
end
function Watermark.Destroy()
    if Watermark.Frame then
        Watermark.Frame:Destroy()
    end
    Watermark.Frame = nil
end
-- FPS dan ping ThorHub
local Stats = { FPS = 0, Ping = 0 }
ThorUI.Stats = Stats
function Stats.Start()
    if Stats.Connection then
        return
    end
    local frames = 0
    local last = os.clock()
    Stats.Connection = game:GetService('RunService').RenderStepped:Connect(function()
        frames = frames + 1
        local now = os.clock()
        if now - last >= 1 then
            Stats.FPS = frames
            frames = 0
            last = now
            local ok, ping = pcall(function()
                return game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()
            end)
            Stats.Ping = ok and math.floor(ping) or 0
        end
    end)
end
function Stats.Stop()
    if Stats.Connection then
        Stats.Connection:Disconnect()
    end
    Stats.Connection = nil
end
function Stats.Text()
    return 'FPS ' .. Stats.FPS .. ' | Ping ' .. Stats.Ping .. ' ms'
end
-- Toast ThorHub
function ThorUI:Success(title, content)
    return ThorUI:Notify({ Title = title or 'Berhasil', Content = content, Icon = 'check', Duration = 4 })
end
function ThorUI:Error(title, content)
    return ThorUI:Notify({ Title = title or 'Error', Content = content, Icon = 'x', Duration = 5 })
end
function ThorUI:Warning(title, content)
    return ThorUI:Notify({ Title = title or 'Peringatan', Content = content, Icon = 'alert', Duration = 5 })
end
function ThorUI:Info(title, content)
    return ThorUI:Notify({ Title = title or 'Info', Content = content, Icon = 'info', Duration = 4 })
end
-- Jam ThorHub
local Clock = {}
ThorUI.Clock = Clock
function Clock.Now()
    return os.date('%H:%M:%S')
end
function Clock.Date()
    return os.date('%d/%m/%Y')
end
function Clock.Full()
    return os.date('%d/%m/%Y %H:%M:%S')
end
-- Menu konteks ThorHub
local ContextMenu = {}
ThorUI.ContextMenu = ContextMenu
function ContextMenu.Show(gui, items, position)
    ContextMenu.Close()
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Position = position or UDim2.new(0.5, -90, 0.5, -60),
        Size = UDim2.new(0, 180, 0, 12 + #items * 36),
        ZIndex = 70,
        Parent = gui,
    })
    Creator.Corner(frame, 12)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    for i, item in ipairs(items) do
        local btn = Creator.New('TextButton', {
            BackgroundTransparency = 1,
            Text = item.Title or tostring(item),
            TextSize = 14,
            Font = FONT,
            TextColor3 = Theme.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Position = UDim2.new(0, 12, 0, 6 + (i - 1) * 36),
            Size = UDim2.new(1, -24, 0, 32),
            ZIndex = 71,
            Parent = frame,
        })
        btn.MouseButton1Click:Connect(function()
            ContextMenu.Close()
            safeCallback(item.Callback)
        end)
    end
    ContextMenu.Frame = frame
    return frame
end
function ContextMenu.Close()
    if ContextMenu.Frame then
        ContextMenu.Frame:Destroy()
    end
    ContextMenu.Frame = nil
end
-- Profil config ThorHub
local Profiles = {}
ThorUI.Profiles = Profiles
function Profiles.Save(window, name)
    if window and window.ConfigManager then
        return window.ConfigManager:Save(name)
    end
    return false
end
function Profiles.Load(window, name)
    if window and window.ConfigManager then
        return window.ConfigManager:Load(name)
    end
    return false
end
function Profiles.List(window)
    if window and window.ConfigManager and window.ConfigManager.List then
        return window.ConfigManager:List()
    end
    return {}
end
-- Bahasa ThorHub
local Languages = {
    id = { Loaded = 'Dimuat', Search = 'Cari', Settings = 'Pengaturan', Close = 'Tutup' },
    en = { Loaded = 'Loaded', Search = 'Search', Settings = 'Settings', Close = 'Close' },
}
ThorUI.Languages = Languages
function ThorUI:AddLanguage(code, strings)
    Languages[code] = strings
end
function ThorUI:Translate(key, code)
    local lang = Languages[code or ThorUI.Language or 'id'] or Languages.id
    return lang[key] or key
end
function ThorUI:SetLanguage(code)
    ThorUI.Language = code
    return code
end
-- Pintasan elemen ThorHub
function ThorUI:QuickButton(tab, title, callback)
    return tab:Button({ Title = title, Callback = callback })
end
function ThorUI:QuickToggle(tab, title, value, callback)
    return tab:Toggle({ Title = title, Value = value, Callback = callback })
end
function ThorUI:QuickSlider(tab, title, minV, maxV, value, callback)
    return tab:Slider({ Title = title, Min = minV, Max = maxV, Value = value, Callback = callback })
end
function ThorUI:QuickInput(tab, title, placeholder, callback)
    return tab:Input({ Title = title, Placeholder = placeholder, Callback = callback })
end
-- Creator lanjutan ThorHub
function Creator.Frame(parent, size, color, radius)
    local frame = Creator.New('Frame', {
        BackgroundColor3 = color or Theme.Card,
        BorderSizePixel = 0,
        Size = size or UDim2.new(1, 0, 0, 48),
        Parent = parent,
    })
    Creator.Corner(frame, radius or 12)
    return frame
end
function Creator.Card(parent, height)
    local card = Creator.Frame(parent, UDim2.new(1, 0, 0, height or 56), Theme.Card, 14)
    Creator.Stroke(card, Theme.Stroke, 0.35, 1)
    return card
end
function Creator.Button(parent, text, primary)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = primary and Theme.Accent or Theme.CardHover,
        Text = text or 'Button',
        TextSize = 14,
        Font = FONT_BOLD,
        TextColor3 = primary and Color3.fromRGB(10, 10, 5) or Theme.Text,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 38),
        Parent = parent,
    })
    Creator.Corner(btn, 10)
    Creator.Stroke(btn, Theme.Stroke, 0.3, 1)
    DynamicShape.Hover(btn)
    return btn
end
function Creator.TextBox(parent, placeholder)
    local box = Creator.New('TextBox', {
        BackgroundColor3 = Theme.CardHover,
        PlaceholderText = placeholder or 'Ketik di sini',
        PlaceholderColor3 = Theme.Muted,
        Text = '',
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Size = UDim2.new(1, 0, 0, 38),
        Parent = parent,
    })
    Creator.Corner(box, 10)
    Creator.Stroke(box, Theme.Stroke, 0.3, 1)
    Creator.Padding(box, 12, 12, 0, 0)
    box.TextXAlignment = Enum.TextXAlignment.Left
    return box
end
function Creator.Image(parent, image, size)
    local img = Creator.New('ImageLabel', {
        BackgroundTransparency = 1,
        Image = image or '',
        Size = size or UDim2.new(0, 48, 0, 48),
        Parent = parent,
    })
    Creator.Corner(img, 10)
    return img
end
function Creator.Divider(parent, transparency)
    local line = Creator.New('Frame', {
        BackgroundColor3 = Theme.Stroke,
        BackgroundTransparency = transparency or 0.45,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 1),
        Parent = parent,
    })
    return line
end
function Creator.Spacer(parent, height)
    local spacer = Creator.New('Frame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height or 8),
        Parent = parent,
    })
    return spacer
end
function Creator.Aspect(frame, ratio)
    local aspect = Instance.new('UIAspectRatioConstraint')
    aspect.AspectRatio = ratio or 1
    aspect.Parent = frame
    return aspect
end
function Creator.SizeConstraint(frame, minSize, maxSize)
    local constraint = Instance.new('UISizeConstraint')
    constraint.MinSize = minSize or Vector2.new(0, 0)
    constraint.MaxSize = maxSize or Vector2.new(10000, 10000)
    constraint.Parent = frame
    return constraint
end
function Creator.Scale(frame, value)
    local scale = frame:FindFirstChildOfClass('UIScale')
    if not scale then
        scale = Instance.new('UIScale')
        scale.Parent = frame
    end
    scale.Scale = value or 1
    return scale
end
function Creator.Flex(parent, mode)
    local flex = Instance.new('UIFlexItem')
    flex.FlexMode = mode or Enum.UIFlexMode.Fill
    flex.Parent = parent
    return flex
end
function Creator.Clear(parent, keepLayout)
    for _, child in ipairs(parent:GetChildren()) do
        local isLayout = child:IsA('UIListLayout') or child:IsA('UIGridLayout')
        local isPadding = child:IsA('UIPadding')
        if keepLayout and (isLayout or isPadding) then
        else
            child:Destroy()
        end
    end
end
-- DynamicShape lanjutan ThorHub
function DynamicShape.Press(frame)
    local scale = Creator.Scale(frame, 1)
    frame.MouseButton1Down:Connect(function()
        Creator.Tween(scale, 0.12, { Scale = 0.97 })
    end)
    frame.MouseButton1Up:Connect(function()
        Creator.Tween(scale, 0.16, { Scale = 1 })
    end)
    return scale
end
function DynamicShape.Glow(frame, color)
    local stroke = frame:FindFirstChildOfClass('UIStroke')
    if not stroke then
        stroke = Creator.Stroke(frame, color or Theme.Accent, 0.25, 1.5)
    end
    frame.MouseEnter:Connect(function()
        Creator.Tween(stroke, 0.2, { Transparency = 0, Thickness = 2 })
    end)
    frame.MouseLeave:Connect(function()
        Creator.Tween(stroke, 0.2, { Transparency = 0.45, Thickness = 1 })
    end)
    return stroke
end
function DynamicShape.Shine(frame)
    local grad = Layout.Gradient(frame, { Theme.Card, Theme.CardHover, Theme.Card }, 25)
    grad.Offset = Vector2.new(-1, 0)
    frame.MouseEnter:Connect(function()
        Creator.Tween(grad, 0.45, { Offset = Vector2.new(1, 0) })
    end)
    frame.MouseLeave:Connect(function()
        grad.Offset = Vector2.new(-1, 0)
    end)
    return grad
end
function DynamicShape.Ripple(frame)
    frame.ClipsDescendants = true
    frame.MouseButton1Click:Connect(function()
        local ripple = Creator.New('Frame', {
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 0.65,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 8, 0, 8),
            ZIndex = frame.ZIndex + 1,
            Parent = frame,
        })
        Creator.Corner(ripple, 999)
        local tw = Creator.Tween(ripple, 0.45, {
            Size = UDim2.new(0, frame.AbsoluteSize.X * 2, 0, frame.AbsoluteSize.X * 2),
            BackgroundTransparency = 1,
        })
        tw.Completed:Connect(function()
            ripple:Destroy()
        end)
    end)
end
function DynamicShape.Float(frame, amount, duration)
    local base = frame.Position
    local up = true
    local alive = true
    task.spawn(function()
        while alive and frame.Parent do
            local target = base + UDim2.new(0, 0, 0, up and -(amount or 5) or 0)
            local tw = Creator.Tween(frame, duration or 1.6, { Position = target })
            tw.Completed:Wait()
            up = not up
        end
    end)
    return function()
        alive = false
    end
end
-- Highlighter lanjutan ThorHub
function Highlighter.Strip(code)
    return Text.Strip(code or '')
end
function Highlighter.CountLines(code)
    local count = 1
    for _ in string.gmatch(code or '', '\n') do
        count = count + 1
    end
    return count
end
function Highlighter.WithLineNumbers(code)
    local lines = {}
    local index = 0
    for line in string.gmatch((code or '') .. '\n', '(.-)\n') do
        index = index + 1
        table.insert(lines, string.format('%3d  %s', index, line))
    end
    return table.concat(lines, '\n')
end
function Highlighter.Keywords()
    return {
        'local',
        'function',
        'end',
        'if',
        'then',
        'else',
        'elseif',
        'for',
        'while',
        'do',
        'return',
        'break',
        'repeat',
        'until',
        'and',
        'or',
        'not',
        'nil',
        'true',
        'false',
        'in',
    }
end
function Highlighter.IsKeyword(word)
    for _, keyword in ipairs(Highlighter.Keywords()) do
        if keyword == word then
            return true
        end
    end
    return false
end
-- Acrylic lanjutan ThorHub
function Acrylic.SetBlur(size)
    if ThorUI._acrylicBlur then
        ThorUI._acrylicBlur.Size = size or 18
    end
    return size
end
function Acrylic.GetBlur()
    if ThorUI._acrylicBlur then
        return ThorUI._acrylicBlur.Size
    end
    return 0
end
function Acrylic.ApplyTo(frame, transparency)
    frame.BackgroundColor3 = Theme.Panel
    frame.BackgroundTransparency = transparency or 0.14
    Creator.Stroke(frame, Theme.Stroke, 0.25, 1)
    return frame
end
function Acrylic.Frosted(parent, size)
    local frame = Creator.Frame(parent, size or UDim2.new(1, 0, 0, 80), Theme.Panel, 16)
    frame.BackgroundTransparency = 0.14
    Creator.Stroke(frame, Theme.Stroke, 0.25, 1)
    Layout.Shadow(frame, 0.6)
    return frame
end
-- Helper elemen ThorHub
local ElementHelpers = {}
ThorUI.ElementHelpers = ElementHelpers
function ElementHelpers.FilterOptions(options, query)
    query = string.lower(query or '')
    local out = {}
    for _, option in ipairs(options or {}) do
        local title = type(option) == 'table' and (option.Title or option.Name or '') or tostring(option)
        if query == '' or string.find(string.lower(title), query, 1, true) then
            table.insert(out, option)
        end
    end
    return out
end
function ElementHelpers.OptionTitle(option)
    if type(option) == 'table' then
        return option.Title or option.Name or option.Value or ''
    end
    return tostring(option)
end
function ElementHelpers.OptionValue(option)
    if type(option) == 'table' then
        return option.Value or option.Title or option.Name
    end
    return option
end
function ElementHelpers.FindOption(options, value)
    for _, option in ipairs(options or {}) do
        if ElementHelpers.OptionValue(option) == value then
            return option
        end
    end
    return nil
end
function ElementHelpers.SnapValue(value, step)
    step = step or 1
    if step <= 0 then
        return value
    end
    return math.floor(value / step + 0.5) * step
end
function ElementHelpers.SliderPercent(value, minV, maxV)
    if maxV == minV then
        return 0
    end
    return math.clamp((value - minV) / (maxV - minV), 0, 1)
end
function ElementHelpers.SliderValue(percent, minV, maxV, step)
    local value = minV + math.clamp(percent, 0, 1) * (maxV - minV)
    return ElementHelpers.SnapValue(value, step or 1)
end
function ElementHelpers.FormatSlider(value, decimals, suffix)
    local text = string.format('%.' .. tostring(decimals or 0) .. 'f', value)
    if suffix then
        text = text .. suffix
    end
    return text
end
function ElementHelpers.HsvToColor(h, s, v)
    return Color3.fromHSV(math.clamp(h, 0, 1), math.clamp(s, 0, 1), math.clamp(v, 0, 1))
end
function ElementHelpers.ColorToHsv(color)
    local h, s, v = color:ToHSV()
    return { H = h, S = s, V = v }
end
function ElementHelpers.Palette()
    return {
        Color3.fromRGB(255, 215, 0),
        Color3.fromRGB(255, 170, 0),
        Color3.fromRGB(255, 90, 90),
        Color3.fromRGB(255, 105, 180),
        Color3.fromRGB(160, 110, 255),
        Color3.fromRGB(90, 150, 255),
        Color3.fromRGB(70, 220, 255),
        Color3.fromRGB(80, 230, 170),
        Color3.fromRGB(140, 255, 120),
        Color3.fromRGB(245, 245, 240),
        Color3.fromRGB(170, 170, 180),
        Color3.fromRGB(90, 90, 105),
        Color3.fromRGB(45, 45, 60),
        Color3.fromRGB(20, 20, 30),
        Color3.fromRGB(255, 140, 60),
        Color3.fromRGB(255, 230, 140),
    }
end
function ElementHelpers.Swatch(parent, color, callback)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = color,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(0, 30, 0, 30),
        Parent = parent,
    })
    Creator.Corner(btn, 9)
    Creator.Stroke(btn, Theme.Stroke, 0.25, 1)
    DynamicShape.Hover(btn)
    btn.MouseButton1Click:Connect(function()
        safeCallback(callback, color)
    end)
    return btn
end
function ElementHelpers.ToggleSwitch(parent, value, callback)
    local track = Creator.New('TextButton', {
        BackgroundColor3 = value and Theme.Accent or Theme.CardHover,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(0, 52, 0, 28),
        Parent = parent,
    })
    Creator.Corner(track, 14)
    local knob = Creator.New('Frame', {
        BackgroundColor3 = value and Color3.fromRGB(12, 12, 8) or Theme.Text,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = value and UDim2.new(1, -25, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.new(0, 22, 0, 22),
        Parent = track,
    })
    Creator.Corner(knob, 11)
    local obj = { Frame = track, Value = value == true }
    function obj:SetValue(v, fire)
        obj.Value = v == true
        Creator.Tween(track, 0.2, {
            BackgroundColor3 = obj.Value and Theme.Accent or Theme.CardHover,
        })
        Creator.Tween(knob, 0.2, {
            Position = obj.Value and UDim2.new(1, -25, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = obj.Value and Color3.fromRGB(12, 12, 8) or Theme.Text,
        })
        if fire ~= false then
            safeCallback(callback, obj.Value)
        end
    end
    track.MouseButton1Click:Connect(function()
        obj:SetValue(not obj.Value)
    end)
    return obj
end
function ElementHelpers.ValidateInput(value, opts)
    opts = opts or {}
    value = tostring(value or '')
    if opts.Required and Utils.Trim(value) == '' then
        return false, 'Wajib diisi'
    end
    if opts.MaxLength and #value > opts.MaxLength then
        return false, 'Terlalu panjang'
    end
    if opts.MinLength and #value < opts.MinLength then
        return false, 'Terlalu pendek'
    end
    if opts.Numeric and tonumber(value) == nil then
        return false, 'Harus angka'
    end
    if opts.Pattern and not string.match(value, opts.Pattern) then
        return false, 'Format salah'
    end
    if opts.Validator then
        local ok, message = opts.Validator(value)
        if not ok then
            return false, message or 'Tidak valid'
        end
    end
    return true, nil
end
function ElementHelpers.KeyName(keyCode)
    if not keyCode then
        return 'None'
    end
    return keyCode.Name
end
function ElementHelpers.IsModifier(keyCode)
    return keyCode == Enum.KeyCode.LeftShift
        or keyCode == Enum.KeyCode.RightShift
        or keyCode == Enum.KeyCode.LeftControl
        or keyCode == Enum.KeyCode.RightControl
        or keyCode == Enum.KeyCode.LeftAlt
        or keyCode == Enum.KeyCode.RightAlt
end
function ElementHelpers.ProgressText(value, maxV)
    local percent = math.floor(ElementHelpers.SliderPercent(value, 0, maxV or 100) * 100)
    return tostring(percent) .. '%'
end
function ElementHelpers.ProgressBar(parent, value, maxV)
    local track = Creator.New('Frame', {
        BackgroundColor3 = Theme.CardHover,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 10),
        Parent = parent,
    })
    Creator.Corner(track, 5)
    local fill = Creator.New('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(ElementHelpers.SliderPercent(value or 0, 0, maxV or 100), 0, 1, 0),
        Parent = track,
    })
    Creator.Corner(fill, 5)
    local obj = { Frame = track, Fill = fill, Value = value or 0, Max = maxV or 100 }
    function obj:SetValue(v)
        obj.Value = math.clamp(v, 0, obj.Max)
        Creator.Tween(fill, 0.25, {
            Size = UDim2.new(ElementHelpers.SliderPercent(obj.Value, 0, obj.Max), 0, 1, 0),
        })
    end
    function obj:SetMax(v)
        obj.Max = v
        obj:SetValue(obj.Value)
    end
    return obj
end
function ElementHelpers.Chip(parent, text, selected, callback)
    local chip = Creator.New('TextButton', {
        BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
        Text = text or '',
        TextSize = 13,
        Font = FONT_BOLD,
        TextColor3 = selected and Color3.fromRGB(12, 12, 8) or Theme.Text,
        AutoButtonColor = false,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 30),
        Parent = parent,
    })
    Creator.Corner(chip, 15)
    Creator.Padding(chip, 14, 14, 0, 0)
    local obj = { Frame = chip, Selected = selected == true }
    function obj:SetSelected(v, fire)
        obj.Selected = v == true
        chip.BackgroundColor3 = obj.Selected and Theme.Accent or Theme.CardHover
        chip.TextColor3 = obj.Selected and Color3.fromRGB(12, 12, 8) or Theme.Text
        if fire ~= false then
            safeCallback(callback, obj.Selected)
        end
    end
    chip.MouseButton1Click:Connect(function()
        obj:SetSelected(not obj.Selected)
    end)
    return obj
end
function ElementHelpers.Rating(parent, value, maxV, callback)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34),
        Parent = parent,
    })
    Layout.List(holder, 6, Enum.FillDirection.Horizontal)
    local obj = { Frame = holder, Value = value or 0, Buttons = {} }
    local function render()
        for i, btn in ipairs(obj.Buttons) do
            btn.TextColor3 = i <= obj.Value and Theme.Accent or Theme.Muted
        end
    end
    for i = 1, maxV or 5 do
        local btn = Creator.New('TextButton', {
            BackgroundTransparency = 1,
            Text = '*',
            TextSize = 26,
            Font = FONT_BOLD,
            TextColor3 = Theme.Muted,
            Size = UDim2.new(0, 30, 0, 34),
            Parent = holder,
        })
        obj.Buttons[i] = btn
        btn.MouseButton1Click:Connect(function()
            obj.Value = i
            render()
            safeCallback(callback, i)
        end)
    end
    render()
    return obj
end
-- Window dan Tab helper ThorHub
local WindowHelpers = {}
ThorUI.WindowHelpers = WindowHelpers
function WindowHelpers.Center(frame)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    return frame
end
function WindowHelpers.ClampToScreen(frame, margin)
    margin = margin or 12
    local viewport = Device.Viewport()
    local size = frame.AbsoluteSize
    local pos = frame.AbsolutePosition
    local x = math.clamp(pos.X, margin, math.max(margin, viewport.X - size.X - margin))
    local y = math.clamp(pos.Y, margin, math.max(margin, viewport.Y - size.Y - margin))
    frame.Position = UDim2.new(0, x, 0, y)
    return frame.Position
end
function WindowHelpers.Snap(frame, grid)
    grid = grid or 8
    local pos = frame.Position
    local x = math.floor(pos.X.Offset / grid + 0.5) * grid
    local y = math.floor(pos.Y.Offset / grid + 0.5) * grid
    frame.Position = UDim2.new(pos.X.Scale, x, pos.Y.Scale, y)
    return frame.Position
end
function WindowHelpers.FitContent(frame, maxHeight)
    local layout = frame:FindFirstChildOfClass('UIListLayout')
    if not layout then
        return frame.Size
    end
    local height = layout.AbsoluteContentSize.Y + 24
    if maxHeight then
        height = math.min(height, maxHeight)
    end
    frame.Size = UDim2.new(frame.Size.X.Scale, frame.Size.X.Offset, 0, height)
    return frame.Size
end
function WindowHelpers.BringToFront(frame)
    frame.ZIndex = frame.ZIndex + 10
    for _, child in ipairs(frame:GetDescendants()) do
        if child:IsA('GuiObject') then
            child.ZIndex = child.ZIndex + 10
        end
    end
    return frame.ZIndex
end
function WindowHelpers.SetVisible(frame, visible, animate)
    if animate then
        if visible then
            Animations.FadeIn(frame, 0.22)
            Animations.Pop(frame, 0.22)
        else
            Animations.FadeOut(frame, 0.2)
        end
    else
        frame.Visible = visible == true
    end
    return visible
end
function WindowHelpers.TitleBar(parent, title, icon)
    local bar = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 44),
        Parent = parent,
    })
    local iconLabel = label(resolveIcon(icon or 'zap'), 20, Theme.Accent, true, Enum.TextXAlignment.Center)
    iconLabel.Position = UDim2.new(0, 4, 0, 6)
    iconLabel.Size = UDim2.new(0, 34, 0, 32)
    iconLabel.Parent = bar
    local titleLabel = label(title or 'ThorHub', 18, Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 44, 0, 4)
    titleLabel.Size = UDim2.new(1, -54, 0, 24)
    titleLabel.Parent = bar
    local sub = label('Thor Labs', 12, Theme.Muted, false)
    sub.Position = UDim2.new(0, 44, 0, 26)
    sub.Size = UDim2.new(1, -54, 0, 16)
    sub.Parent = bar
    return bar
end
function WindowHelpers.TabButton(parent, title, icon, selected)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = selected and Theme.CardHover or Theme.Panel,
        BackgroundTransparency = selected and 0 or 1,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 42),
        Parent = parent,
    })
    Creator.Corner(btn, 11)
    local iconLabel = label(
        resolveIcon(icon or 'home'),
        17,
        selected and Theme.Accent or Theme.Muted,
        true,
        Enum.TextXAlignment.Center
    )
    iconLabel.Position = UDim2.new(0, 6, 0, 5)
    iconLabel.Size = UDim2.new(0, 32, 0, 32)
    iconLabel.Parent = btn
    local text = label(title or 'Tab', 15, selected and Theme.Text or Theme.Muted, selected)
    text.Position = UDim2.new(0, 44, 0, 9)
    text.Size = UDim2.new(1, -54, 0, 24)
    text.Parent = btn
    local obj = { Frame = btn, Icon = iconLabel, Text = text, Selected = selected == true }
    function obj:SetSelected(v)
        obj.Selected = v == true
        btn.BackgroundColor3 = obj.Selected and Theme.CardHover or Theme.Panel
        btn.BackgroundTransparency = obj.Selected and 0 or 1
        iconLabel.TextColor3 = obj.Selected and Theme.Accent or Theme.Muted
        text.TextColor3 = obj.Selected and Theme.Text or Theme.Muted
        text.Font = obj.Selected and FONT_BOLD or FONT
    end
    function obj:SetTitle(v)
        text.Text = v
    end
    function obj:SetBadge(v)
        if v and v ~= '' then
            text.Text = tostring(v)
        end
    end
    return obj
end
function WindowHelpers.EmptyState(parent, title, content, icon)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 150),
        Parent = parent,
    })
    local iconLabel = label(resolveIcon(icon or 'search'), 36, Theme.Accent, true, Enum.TextXAlignment.Center)
    iconLabel.Position = UDim2.new(0, 0, 0, 12)
    iconLabel.Size = UDim2.new(1, 0, 0, 44)
    iconLabel.Parent = holder
    local titleLabel = label(title or 'Kosong', 17, Theme.Text, true, Enum.TextXAlignment.Center)
    titleLabel.Position = UDim2.new(0, 16, 0, 62)
    titleLabel.Size = UDim2.new(1, -32, 0, 26)
    titleLabel.Parent = holder
    local contentLabel = label(content or '', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
    contentLabel.Position = UDim2.new(0, 24, 0, 90)
    contentLabel.Size = UDim2.new(1, -48, 0, 44)
    contentLabel.TextWrapped = true
    contentLabel.Parent = holder
    return holder
end
-- Search lanjutan ThorHub
local SearchHelpers = {}
ThorUI.SearchHelpers = SearchHelpers
function SearchHelpers.Score(title, query)
    title = string.lower(title or '')
    query = string.lower(query or '')
    if query == '' then
        return 1
    end
    if title == query then
        return 100
    end
    if string.sub(title, 1, #query) == query then
        return 80
    end
    local found = string.find(title, query, 1, true)
    if found then
        return 60 - math.min(found, 40)
    end
    local score = 0
    local pos = 1
    for i = 1, #query do
        local char = string.sub(query, i, i)
        local at = string.find(title, char, pos, true)
        if not at then
            return 0
        end
        score = score + 2
        pos = at + 1
    end
    return score
end
function SearchHelpers.Rank(entries, query, limit)
    local scored = {}
    for _, entry in ipairs(entries or {}) do
        local title = type(entry) == 'table' and (entry.Title or '') or tostring(entry)
        local score = SearchHelpers.Score(title, query)
        if score > 0 then
            table.insert(scored, { Entry = entry, Score = score })
        end
    end
    table.sort(scored, function(a, b)
        return a.Score > b.Score
    end)
    local out = {}
    for i, item in ipairs(scored) do
        if limit and i > limit then
            break
        end
        table.insert(out, item.Entry)
    end
    return out
end
function SearchHelpers.Highlight(title, query)
    local lowerTitle = string.lower(title or '')
    local lowerQuery = string.lower(query or '')
    local at = string.find(lowerTitle, lowerQuery, 1, true)
    if not at or lowerQuery == '' then
        return title
    end
    local before = string.sub(title, 1, at - 1)
    local match = string.sub(title, at, at + #query - 1)
    local after = string.sub(title, at + #query)
    return before .. Text.Bold(Text.Colored(match, '#FFD700')) .. after
end
function SearchHelpers.Recent(limit)
    ThorUI._recentSearch = ThorUI._recentSearch or {}
    local out = {}
    for i, item in ipairs(ThorUI._recentSearch) do
        if limit and i > limit then
            break
        end
        table.insert(out, item)
    end
    return out
end
function SearchHelpers.Remember(query)
    if not query or query == '' then
        return
    end
    ThorUI._recentSearch = ThorUI._recentSearch or {}
    for i, item in ipairs(ThorUI._recentSearch) do
        if item == query then
            table.remove(ThorUI._recentSearch, i)
            break
        end
    end
    table.insert(ThorUI._recentSearch, 1, query)
    while #ThorUI._recentSearch > 12 do
        table.remove(ThorUI._recentSearch)
    end
end
-- KeySystem helper ThorHub
local KeyHelpers = {}
ThorUI.KeyHelpers = KeyHelpers
function KeyHelpers.Normalize(key)
    key = Utils.Trim(tostring(key or ''))
    key = string.gsub(key, '%s+', '')
    return key
end
function KeyHelpers.IsValidFormat(key)
    key = KeyHelpers.Normalize(key)
    return #key >= 8 and string.match(key, '^[%w%-_]+$') ~= nil
end
function KeyHelpers.Mask(key)
    key = KeyHelpers.Normalize(key)
    if #key <= 4 then
        return '****'
    end
    return string.rep('*', #key - 4) .. string.sub(key, -4)
end
function KeyHelpers.Save(key, folder)
    return Storage.Write((folder or 'ThorHub') .. '_key', { Key = KeyHelpers.Normalize(key) })
end
function KeyHelpers.Load(folder)
    local data = Storage.Read((folder or 'ThorHub') .. '_key')
    if data and data.Key then
        return data.Key
    end
    return nil
end
function KeyHelpers.Clear(folder)
    Storage.Delete((folder or 'ThorHub') .. '_key')
end
function KeyHelpers.CheckList(key, list)
    key = KeyHelpers.Normalize(key)
    for _, item in ipairs(list or {}) do
        if KeyHelpers.Normalize(item) == key then
            return true
        end
    end
    return false
end
function KeyHelpers.Remaining(expiresAt)
    if not expiresAt then
        return nil
    end
    local left = expiresAt - os.time()
    if left <= 0 then
        return 'Kedaluwarsa'
    end
    local days = math.floor(left / 86400)
    local hours = math.floor((left % 86400) / 3600)
    if days > 0 then
        return days .. ' hari ' .. hours .. ' jam'
    end
    return hours .. ' jam'
end
-- Config lanjutan ThorHub
local ConfigHelpers = {}
ThorUI.ConfigHelpers = ConfigHelpers
function ConfigHelpers.DeepCopy(data)
    return Utils.TableCopy(data or {})
end
function ConfigHelpers.Diff(a, b)
    local out = {}
    for key, value in pairs(b or {}) do
        if a == nil or a[key] ~= value then
            out[key] = value
        end
    end
    for key in pairs(a or {}) do
        if b == nil or b[key] == nil then
            out[key] = false
        end
    end
    return out
end
function ConfigHelpers.ApplyDefaults(data, defaults)
    local out = Utils.TableCopy(defaults or {})
    for key, value in pairs(data or {}) do
        out[key] = value
    end
    return out
end
function ConfigHelpers.Validate(data, schema)
    for key, rule in pairs(schema or {}) do
        local value = data and data[key]
        if rule.Required and value == nil then
            return false, key .. ' wajib ada'
        end
        if value ~= nil and rule.Type and type(value) ~= rule.Type then
            return false, key .. ' harus ' .. rule.Type
        end
        if type(value) == 'number' and rule.Min and value < rule.Min then
            return false, key .. ' terlalu kecil'
        end
        if type(value) == 'number' and rule.Max and value > rule.Max then
            return false, key .. ' terlalu besar'
        end
    end
    return true, nil
end
function ConfigHelpers.Encode(data)
    return HttpService:JSONEncode(data or {})
end
function ConfigHelpers.Decode(raw)
    local ok, data = pcall(function()
        return HttpService:JSONDecode(raw or '{}')
    end)
    if ok then
        return data
    end
    return nil
end
function ConfigHelpers.Backup(name, data)
    local stamp = os.date('%Y%m%d_%H%M%S')
    return Storage.Write(name .. '_backup_' .. stamp, data)
end
function ConfigHelpers.Summary(data)
    local keys = {}
    for key in pairs(data or {}) do
        table.insert(keys, key)
    end
    table.sort(keys)
    return keys
end
-- Notification lanjutan ThorHub
local NotifyHelpers = {}
ThorUI.NotifyHelpers = NotifyHelpers
function NotifyHelpers.IconFor(kind)
    local icons = {
        success = 'check',
        error = 'x',
        warning = 'alert',
        info = 'info',
        key = 'key',
        update = 'download',
    }
    return icons[kind] or 'bell'
end
function NotifyHelpers.ColorFor(kind)
    if kind == 'success' then
        return Theme.Success or Theme.Accent
    end
    if kind == 'error' then
        return Theme.Danger
    end
    if kind == 'warning' then
        return Color3.fromRGB(255, 180, 60)
    end
    return Theme.Accent
end
function NotifyHelpers.Send(kind, title, content, duration)
    return ThorUI:Notify({
        Title = title,
        Content = content,
        Icon = NotifyHelpers.IconFor(kind),
        Duration = duration or 4,
    })
end
function NotifyHelpers.Countdown(title, seconds, done)
    local left = seconds or 5
    task.spawn(function()
        while left > 0 do
            ThorUI:Notify({
                Title = title or 'Menunggu',
                Content = left .. ' detik lagi',
                Icon = 'clock',
                Duration = 1,
            })
            task.wait(1)
            left = left - 1
        end
        safeCallback(done)
    end)
end
function NotifyHelpers.Once(id, opts)
    ThorUI._notifyOnce = ThorUI._notifyOnce or {}
    if ThorUI._notifyOnce[id] then
        return nil
    end
    ThorUI._notifyOnce[id] = true
    return ThorUI:Notify(opts)
end
function NotifyHelpers.ResetOnce(id)
    if ThorUI._notifyOnce then
        ThorUI._notifyOnce[id] = nil
    end
end
-- Popup dan Dialog helper ThorHub
local DialogHelpers = {}
ThorUI.DialogHelpers = DialogHelpers
function DialogHelpers.Confirm(title, content, onYes, onNo)
    return ThorUI:Popup({
        Title = title or 'Konfirmasi',
        Content = content or 'Lanjutkan?',
        Icon = 'alert',
        Buttons = {
            { Title = 'Ya', Variant = 'Primary', Callback = onYes },
            { Title = 'Batal', Variant = 'Secondary', Callback = onNo },
        },
    })
end
function DialogHelpers.Alert(title, content, onClose)
    return ThorUI:Popup({
        Title = title or 'Info',
        Content = content or '',
        Icon = 'info',
        Buttons = {
            { Title = 'OK', Variant = 'Primary', Callback = onClose },
        },
    })
end
function DialogHelpers.Choice(title, content, choices, callback)
    local buttons = {}
    for _, choice in ipairs(choices or {}) do
        table.insert(buttons, {
            Title = choice.Title or tostring(choice),
            Variant = choice.Variant or 'Secondary',
            Callback = function()
                safeCallback(callback, choice)
            end,
        })
    end
    return ThorUI:Popup({
        Title = title or 'Pilih',
        Content = content or '',
        Icon = 'list',
        Buttons = buttons,
    })
end
function DialogHelpers.DeleteConfirm(name, callback)
    return DialogHelpers.Confirm('Hapus ' .. tostring(name) .. '?', 'Tindakan ini tidak bisa dibatalkan.', callback)
end
function DialogHelpers.UpdateAvailable(version, callback)
    return ThorUI:Popup({
        Title = 'Update Tersedia',
        Content = 'Versi ' .. tostring(version) .. ' sudah tersedia.',
        Icon = 'download',
        Buttons = {
            { Title = 'Update', Variant = 'Primary', Callback = callback },
            { Title = 'Nanti', Variant = 'Secondary' },
        },
    })
end
function DialogHelpers.KeyExpired(callback)
    return ThorUI:Popup({
        Title = 'Key Kedaluwarsa',
        Content = 'Key kamu sudah habis. Ambil key baru untuk lanjut.',
        Icon = 'key',
        Buttons = {
            { Title = 'Ambil Key', Variant = 'Primary', Callback = callback },
            { Title = 'Tutup', Variant = 'Secondary' },
        },
    })
end
-- Section dan Group helper ThorHub
local SectionHelpers = {}
ThorUI.SectionHelpers = SectionHelpers
function SectionHelpers.Header(parent, title, desc, icon)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, desc and 52 or 34),
        Parent = parent,
    })
    local iconLabel = label(resolveIcon(icon or 'layers'), 18, Theme.Accent, true, Enum.TextXAlignment.Center)
    iconLabel.Position = UDim2.new(0, 0, 0, 4)
    iconLabel.Size = UDim2.new(0, 30, 0, 28)
    iconLabel.Parent = holder
    local titleLabel = label(title or 'Section', 16, Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 36, 0, 2)
    titleLabel.Size = UDim2.new(1, -42, 0, 24)
    titleLabel.Parent = holder
    if desc then
        local descLabel = label(desc, 13, Theme.Muted, false)
        descLabel.Position = UDim2.new(0, 36, 0, 26)
        descLabel.Size = UDim2.new(1, -42, 0, 20)
        descLabel.Parent = holder
    end
    return holder
end
function SectionHelpers.Card(parent, title, desc, icon)
    local card = Creator.Card(parent, desc and 76 or 58)
    local header = SectionHelpers.Header(card, title, desc, icon)
    header.Position = UDim2.new(0, 14, 0, 10)
    header.Size = UDim2.new(1, -28, 0, desc and 52 or 34)
    return card
end
function SectionHelpers.Collapsible(parent, title, contentHeight)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 42),
        ClipsDescendants = true,
        Parent = parent,
    })
    local header = Creator.Button(holder, title or 'Section', false)
    header.Size = UDim2.new(1, 0, 0, 42)
    header.TextXAlignment = Enum.TextXAlignment.Left
    Creator.Padding(header, 14, 14, 0, 0)
    local body = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 50),
        Size = UDim2.new(1, 0, 0, contentHeight or 160),
        Parent = holder,
    })
    Layout.List(body, 8)
    local obj = { Frame = holder, Body = body, Open = false }
    function obj:SetOpen(v)
        obj.Open = v == true
        Creator.Tween(holder, 0.25, {
            Size = UDim2.new(1, 0, 0, obj.Open and (58 + (contentHeight or 160)) or 42),
        })
    end
    header.MouseButton1Click:Connect(function()
        obj:SetOpen(not obj.Open)
    end)
    return obj
end
function SectionHelpers.TwoColumn(parent, leftWidth)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 120),
        Parent = parent,
    })
    local left = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(leftWidth or 0.5, -6, 1, 0),
        Parent = holder,
    })
    local right = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(1 - (leftWidth or 0.5), -6, 1, 0),
        Parent = holder,
    })
    Layout.List(left, 8)
    Layout.List(right, 8)
    return holder, left, right
end
function SectionHelpers.Row(parent, height)
    local row = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, height or 42),
        Parent = parent,
    })
    Layout.List(row, 8, Enum.FillDirection.Horizontal)
    return row
end
function SectionHelpers.Column(parent, width)
    local col = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, width or 180, 1, 0),
        Parent = parent,
    })
    Layout.List(col, 8)
    return col
end
-- Media helper ThorHub
local MediaHelpers = {}
ThorUI.MediaHelpers = MediaHelpers
function MediaHelpers.ImageCard(parent, image, title, desc)
    local card = Creator.Card(parent, 150)
    card.ClipsDescendants = true
    local img = Creator.New('ImageLabel', {
        BackgroundColor3 = Theme.CardHover,
        Image = image or '',
        ScaleType = Enum.ScaleType.Crop,
        Size = UDim2.new(1, 0, 0, 96),
        Parent = card,
    })
    local titleLabel = label(title or '', 15, Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 14, 0, 104)
    titleLabel.Size = UDim2.new(1, -28, 0, 22)
    titleLabel.Parent = card
    local descLabel = label(desc or '', 13, Theme.Muted, false)
    descLabel.Position = UDim2.new(0, 14, 0, 126)
    descLabel.Size = UDim2.new(1, -28, 0, 18)
    descLabel.Parent = card
    return card
end
function MediaHelpers.Avatar(parent, userId, size)
    local img = Creator.New('ImageLabel', {
        BackgroundColor3 = Theme.CardHover,
        Image = 'rbxasset://type=AvatarHeadShot&id=' .. tostring(userId) .. '&w=150&h=150',
        Size = UDim2.new(0, size or 48, 0, size or 48),
        Parent = parent,
    })
    Creator.Corner(img, (size or 48) / 2)
    Creator.Stroke(img, Theme.Accent, 0.35, 1.5)
    return img
end
function MediaHelpers.Thumbnail(parent, assetId, size)
    local img = Creator.New('ImageLabel', {
        BackgroundColor3 = Theme.CardHover,
        Image = 'rbxasset://type=Asset&id=' .. tostring(assetId) .. '&w=420&h=420',
        ScaleType = Enum.ScaleType.Crop,
        Size = size or UDim2.new(1, 0, 0, 140),
        Parent = parent,
    })
    Creator.Corner(img, 14)
    return img
end
function MediaHelpers.VideoCard(parent, videoId, title)
    local card = Creator.Card(parent, 170)
    local video = Creator.New('VideoFrame', {
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Video = videoId or '',
        Size = UDim2.new(1, 0, 0, 122),
        Parent = card,
    })
    Creator.Corner(video, 14)
    local titleLabel = label(title or 'Video', 15, Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 14, 0, 130)
    titleLabel.Size = UDim2.new(1, -110, 0, 24)
    titleLabel.Parent = card
    local play = Creator.Button(card, 'Play', true)
    play.AnchorPoint = Vector2.new(1, 0)
    play.Position = UDim2.new(1, -14, 0, 126)
    play.Size = UDim2.new(0, 82, 0, 32)
    local playing = false
    play.MouseButton1Click:Connect(function()
        playing = not playing
        if playing then
            video:Play()
        else
            video:Pause()
        end
        play.Text = playing and 'Pause' or 'Play'
    end)
    return card, video
end
function MediaHelpers.ViewportCard(parent, title)
    local card = Creator.Card(parent, 190)
    local viewport = Creator.New('ViewportFrame', {
        BackgroundColor3 = Theme.Panel,
        Ambient = Color3.fromRGB(180, 180, 190),
        LightColor = Color3.fromRGB(255, 240, 200),
        Size = UDim2.new(1, 0, 0, 142),
        Parent = card,
    })
    Creator.Corner(viewport, 14)
    local camera = Instance.new('Camera')
    camera.CFrame = CFrame.new(Vector3.new(0, 2, 7), Vector3.new(0, 1, 0))
    camera.Parent = viewport
    viewport.CurrentCamera = camera
    local titleLabel = label(title or 'Preview', 15, Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 14, 0, 150)
    titleLabel.Size = UDim2.new(1, -28, 0, 24)
    titleLabel.Parent = card
    local obj = { Frame = card, Viewport = viewport, Camera = camera }
    function obj:SetModel(model)
        for _, child in ipairs(viewport:GetChildren()) do
            if child:IsA('Model') then
                child:Destroy()
            end
        end
        if model then
            local clone = model:Clone()
            clone.Parent = viewport
        end
    end
    function obj:Rotate(angle)
        camera.CFrame = CFrame.new(Vector3.new(math.sin(angle) * 7, 2, math.cos(angle) * 7), Vector3.new(0, 1, 0))
    end
    return obj
end
function MediaHelpers.Gallery(parent, images, callback)
    local holder = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollBarThickness = 4,
        ScrollingDirection = Enum.ScrollingDirection.X,
        Size = UDim2.new(1, 0, 0, 112),
        Parent = parent,
    })
    Layout.List(holder, 10, Enum.FillDirection.Horizontal)
    for _, image in ipairs(images or {}) do
        local btn = Creator.New('ImageButton', {
            BackgroundColor3 = Theme.CardHover,
            Image = image,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.new(0, 150, 0, 100),
            Parent = holder,
        })
        Creator.Corner(btn, 14)
        btn.MouseButton1Click:Connect(function()
            safeCallback(callback, image)
        end)
    end
    return holder
end
-- Tema lanjutan ThorHub
local ThemeHelpers = {}
ThorUI.ThemeHelpers = ThemeHelpers
function ThemeHelpers.Preview(parent, name)
    local theme = ThorUI:GetTheme(name) or Theme
    local card = Creator.New('Frame', {
        BackgroundColor3 = theme.Panel or Theme.Panel,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 74),
        Parent = parent,
    })
    Creator.Corner(card, 14)
    Creator.Stroke(card, theme.Stroke or Theme.Stroke, 0.3, 1)
    local dot = Creator.New('Frame', {
        BackgroundColor3 = theme.Accent or Theme.Accent,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 14, 0, 14),
        Size = UDim2.new(0, 28, 0, 28),
        Parent = card,
    })
    Creator.Corner(dot, 14)
    local titleLabel = label(name, 15, theme.Text or Theme.Text, true)
    titleLabel.Position = UDim2.new(0, 54, 0, 12)
    titleLabel.Size = UDim2.new(1, -68, 0, 22)
    titleLabel.Parent = card
    local sub = label('Klik untuk pakai tema ini', 13, theme.Muted or Theme.Muted, false)
    sub.Position = UDim2.new(0, 54, 0, 36)
    sub.Size = UDim2.new(1, -68, 0, 20)
    sub.Parent = card
    local btn = Creator.New('TextButton', {
        BackgroundTransparency = 1,
        Text = '',
        Size = UDim2.new(1, 0, 1, 0),
        Parent = card,
    })
    btn.MouseButton1Click:Connect(function()
        ThorUI:SetTheme(name)
        ThorUI:Success('Tema Diganti', name)
    end)
    return card
end
function ThemeHelpers.List(parent)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.List(holder, 8)
    for _, name in ipairs(ThorUI:GetThemes()) do
        ThemeHelpers.Preview(holder, name)
    end
    return holder
end
function ThemeHelpers.Random()
    local themes = ThorUI:GetThemes()
    local name = themes[math.random(1, #themes)]
    ThorUI:SetTheme(name)
    return name
end
function ThemeHelpers.AccentGradient(frame)
    return Layout.Gradient(frame, { Theme.Accent, Theme.Accent2 or Theme.Accent }, 35)
end
-- Localization lanjutan ThorHub
local LocaleHelpers = {}
ThorUI.LocaleHelpers = LocaleHelpers
function LocaleHelpers.Format(template, values)
    local out = template or ''
    for key, value in pairs(values or {}) do
        out = string.gsub(out, '{' .. key .. '}', tostring(value))
    end
    return out
end
function LocaleHelpers.Plural(count, singular, plural)
    if count == 1 then
        return count .. ' ' .. singular
    end
    return count .. ' ' .. plural
end
function LocaleHelpers.RelativeTime(timestamp)
    local diff = os.time() - (timestamp or os.time())
    if diff < 60 then
        return 'baru saja'
    end
    if diff < 3600 then
        return math.floor(diff / 60) .. ' menit lalu'
    end
    if diff < 86400 then
        return math.floor(diff / 3600) .. ' jam lalu'
    end
    return math.floor(diff / 86400) .. ' hari lalu'
end
function LocaleHelpers.Currency(amount)
    return 'Rp' .. Utils.FormatNumber(amount or 0)
end
-- Services dan HTTP ThorHub
local ServiceHelpers = {}
ThorUI.ServiceHelpers = ServiceHelpers
function ServiceHelpers.Get(url, headers)
    local ok, result = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok then
        return result
    end
    return nil
end
function ServiceHelpers.GetJson(url)
    local raw = ServiceHelpers.Get(url)
    if not raw then
        return nil
    end
    return ConfigHelpers.Decode(raw)
end
function ServiceHelpers.Post(url, data)
    local ok, result = pcall(function()
        return game:HttpPost(url, HttpService:JSONEncode(data or {}), 'application/json')
    end)
    if ok then
        return result
    end
    return nil
end
function ServiceHelpers.CopyLink(url, title)
    if setclipboard then
        pcall(setclipboard, url)
    end
    ThorUI:Success(title or 'Link Tersalin', url)
end
function ServiceHelpers.OpenLink(url)
    ServiceHelpers.CopyLink(url, 'Link Disalin')
    ThorUI:Info('Buka di Browser', 'Link sudah disalin, tempel di browser kamu.')
end
function ServiceHelpers.CheckVersion(url, current)
    local data = ServiceHelpers.GetJson(url)
    if not data or not data.Version then
        return false, nil
    end
    return data.Version ~= current, data.Version
end
function ServiceHelpers.Ping(url)
    local started = os.clock()
    local raw = ServiceHelpers.Get(url)
    if not raw then
        return nil
    end
    return math.floor((os.clock() - started) * 1000)
end
-- Utils lanjutan ThorHub
function Utils.IsEmpty(value)
    if value == nil then
        return true
    end
    if type(value) == 'string' then
        return Utils.Trim(value) == ''
    end
    if type(value) == 'table' then
        return next(value) == nil
    end
    return false
end
function Utils.Default(value, fallback)
    if Utils.IsEmpty(value) then
        return fallback
    end
    return value
end
function Utils.Contains(list, value)
    for _, item in ipairs(list or {}) do
        if item == value then
            return true
        end
    end
    return false
end
function Utils.IndexOf(list, value)
    for i, item in ipairs(list or {}) do
        if item == value then
            return i
        end
    end
    return nil
end
function Utils.Remove(list, value)
    local index = Utils.IndexOf(list, value)
    if index then
        table.remove(list, index)
    end
    return index
end
function Utils.Unique(list)
    local seen = {}
    local out = {}
    for _, item in ipairs(list or {}) do
        if not seen[item] then
            seen[item] = true
            table.insert(out, item)
        end
    end
    return out
end
function Utils.Map(list, fn)
    local out = {}
    for i, item in ipairs(list or {}) do
        out[i] = fn(item, i)
    end
    return out
end
function Utils.Filter(list, fn)
    local out = {}
    for i, item in ipairs(list or {}) do
        if fn(item, i) then
            table.insert(out, item)
        end
    end
    return out
end
function Utils.Sum(list)
    local total = 0
    for _, item in ipairs(list or {}) do
        total = total + (tonumber(item) or 0)
    end
    return total
end
function Utils.Average(list)
    if not list or #list == 0 then
        return 0
    end
    return Utils.Sum(list) / #list
end
function Utils.Min(list)
    local best = nil
    for _, item in ipairs(list or {}) do
        if best == nil or item < best then
            best = item
        end
    end
    return best
end
function Utils.Max(list)
    local best = nil
    for _, item in ipairs(list or {}) do
        if best == nil or item > best then
            best = item
        end
    end
    return best
end
function Utils.Shuffle(list)
    local out = Utils.TableCopy(list or {})
    for i = #out, 2, -1 do
        local j = math.random(1, i)
        out[i], out[j] = out[j], out[i]
    end
    return out
end
function Utils.Chunk(list, size)
    size = size or 10
    local out = {}
    local current = {}
    for _, item in ipairs(list or {}) do
        table.insert(current, item)
        if #current >= size then
            table.insert(out, current)
            current = {}
        end
    end
    if #current > 0 then
        table.insert(out, current)
    end
    return out
end
function Utils.Throttle(wait, fn)
    local last = 0
    return function(...)
        local now = os.clock()
        if now - last >= wait then
            last = now
            return fn(...)
        end
    end
end
function Utils.Once(fn)
    local called = false
    local result = nil
    return function(...)
        if not called then
            called = true
            result = fn(...)
        end
        return result
    end
end
function Utils.Retry(times, fn)
    local lastError = nil
    for attempt = 1, times or 3 do
        local ok, result = pcall(fn, attempt)
        if ok then
            return result
        end
        lastError = result
        task.wait(0.4 * attempt)
    end
    return nil, lastError
end
function Utils.FormatBytes(bytes)
    bytes = bytes or 0
    if bytes < 1024 then
        return bytes .. ' B'
    end
    if bytes < 1024 * 1024 then
        return string.format('%.1f KB', bytes / 1024)
    end
    if bytes < 1024 * 1024 * 1024 then
        return string.format('%.1f MB', bytes / 1024 / 1024)
    end
    return string.format('%.2f GB', bytes / 1024 / 1024 / 1024)
end
function Utils.FormatDuration(seconds)
    seconds = math.floor(seconds or 0)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local secs = seconds % 60
    if hours > 0 then
        return string.format('%d:%02d:%02d', hours, minutes, secs)
    end
    return string.format('%02d:%02d', minutes, secs)
end
function Utils.Percent(part, total)
    if not total or total == 0 then
        return 0
    end
    return math.floor(part / total * 100 + 0.5)
end
-- Icons lanjutan ThorHub
local IconHelpers = {}
ThorUI.IconHelpers = IconHelpers
function IconHelpers.Names()
    local names = {}
    if ThorUI.Icons then
        for name in pairs(ThorUI.Icons) do
            table.insert(names, name)
        end
    end
    table.sort(names)
    return names
end
function IconHelpers.Label(parent, name, size, color)
    local lbl = label(resolveIcon(name), size or 18, color or Theme.Accent, true, Enum.TextXAlignment.Center)
    lbl.Size = UDim2.new(0, (size or 18) + 12, 0, (size or 18) + 12)
    lbl.Parent = parent
    return lbl
end
function IconHelpers.Button(parent, name, callback)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = resolveIcon(name),
        TextSize = 18,
        Font = FONT_BOLD,
        TextColor3 = Theme.Accent,
        AutoButtonColor = false,
        Size = UDim2.new(0, 40, 0, 40),
        Parent = parent,
    })
    Creator.Corner(btn, 12)
    Creator.Stroke(btn, Theme.Stroke, 0.3, 1)
    DynamicShape.Hover(btn)
    DynamicShape.Press(btn)
    btn.MouseButton1Click:Connect(function()
        safeCallback(callback)
    end)
    return btn
end
function IconHelpers.Badge(parent, text)
    local badge = Components.Tag(parent, text, Theme.Accent)
    badge.AnchorPoint = Vector2.new(1, 0)
    badge.Position = UDim2.new(1, 6, 0, -6)
    badge.ZIndex = 30
    return badge
end
-- Animasi lanjutan ThorHub
function Animations.Bounce(frame, duration)
    local scale = Creator.Scale(frame, 0.85)
    local tw = Creator.Tween(scale, duration or 0.35, { Scale = 1 })
    return tw
end
function Animations.Shake(frame, strength)
    local base = frame.Position
    task.spawn(function()
        for i = 1, 6 do
            local offset = (i % 2 == 0) and (strength or 6) or -(strength or 6)
            Creator.Tween(frame, 0.05, {
                Position = base + UDim2.new(0, offset, 0, 0),
            })
            task.wait(0.055)
        end
        Creator.Tween(frame, 0.08, { Position = base })
    end)
end
function Animations.PulseScale(frame, amount, duration)
    local scale = Creator.Scale(frame, 1)
    local alive = true
    task.spawn(function()
        while alive and frame.Parent do
            Creator.Tween(scale, duration or 0.7, { Scale = 1 + (amount or 0.04) })
            task.wait(duration or 0.7)
            Creator.Tween(scale, duration or 0.7, { Scale = 1 })
            task.wait(duration or 0.7)
        end
    end)
    return function()
        alive = false
    end
end
function Animations.Typewriter(textLabel, text, speed)
    textLabel.Text = ''
    task.spawn(function()
        for i = 1, #text do
            textLabel.Text = string.sub(text, 1, i)
            task.wait(speed or 0.03)
        end
    end)
end
function Animations.CountUp(textLabel, fromValue, toValue, duration, suffix)
    task.spawn(function()
        local started = os.clock()
        while true do
            local t = math.clamp((os.clock() - started) / (duration or 1), 0, 1)
            local value = math.floor(Utils.Lerp(fromValue, toValue, t))
            textLabel.Text = Utils.FormatNumber(value) .. (suffix or '')
            if t >= 1 then
                break
            end
            task.wait()
        end
    end)
end
-- Dropdown dalam ThorHub
local DropdownDeep = {}
ThorUI.DropdownDeep = DropdownDeep
function DropdownDeep.Normalize(options)
    local out = {}
    for i, option in ipairs(options or {}) do
        if type(option) == 'table' then
            out[i] = {
                Title = option.Title or option.Name or tostring(option.Value),
                Value = option.Value,
                Icon = option.Icon,
                Disabled = option.Disabled == true,
            }
        else
            out[i] = { Title = tostring(option), Value = option, Disabled = false }
        end
    end
    return out
end
function DropdownDeep.Enabled(options)
    local out = {}
    for _, option in ipairs(DropdownDeep.Normalize(options)) do
        if not option.Disabled then
            table.insert(out, option)
        end
    end
    return out
end
function DropdownDeep.Find(options, value)
    for i, option in ipairs(DropdownDeep.Normalize(options)) do
        if option.Value == value or option.Title == value then
            return option, i
        end
    end
    return nil, 0
end
function DropdownDeep.ToggleValue(selected, value, multi)
    local out = {}
    if not multi then
        return { value }
    end
    local found = false
    for _, item in ipairs(selected or {}) do
        if item == value then
            found = true
        else
            table.insert(out, item)
        end
    end
    if not found then
        table.insert(out, value)
    end
    return out
end
function DropdownDeep.Contains(selected, value)
    for _, item in ipairs(selected or {}) do
        if item == value then
            return true
        end
    end
    return false
end
function DropdownDeep.Summary(options, selected, placeholder)
    if not selected or #selected == 0 then
        return placeholder or 'Pilih...'
    end
    local titles = {}
    for _, value in ipairs(selected) do
        local option = DropdownDeep.Find(options, value)
        table.insert(titles, option and option.Title or tostring(value))
    end
    if #titles <= 2 then
        return table.concat(titles, ', ')
    end
    return titles[1] .. ' +' .. (#titles - 1) .. ' lainnya'
end
function DropdownDeep.Sort(options, descending)
    local out = DropdownDeep.Normalize(options)
    table.sort(out, function(a, b)
        if descending then
            return a.Title > b.Title
        end
        return a.Title < b.Title
    end)
    return out
end
function DropdownDeep.Group(options)
    local groups = {}
    local order = {}
    for _, option in ipairs(DropdownDeep.Normalize(options)) do
        local key = option.Group or 'Umum'
        if not groups[key] then
            groups[key] = {}
            table.insert(order, key)
        end
        table.insert(groups[key], option)
    end
    return groups, order
end
function DropdownDeep.VisibleRange(total, scrollY, rowHeight, viewHeight)
    rowHeight = math.max(rowHeight or 36, 1)
    local first = math.clamp(math.floor((scrollY or 0) / rowHeight) + 1, 1, math.max(total, 1))
    local count = math.ceil((viewHeight or 240) / rowHeight) + 2
    local last = math.clamp(first + count - 1, first, total)
    return first, last
end
function DropdownDeep.NextIndex(options, current, step)
    local list = DropdownDeep.Normalize(options)
    if #list == 0 then
        return 0
    end
    local index = current or 0
    for _ = 1, #list do
        index = index + (step or 1)
        if index > #list then
            index = 1
        end
        if index < 1 then
            index = #list
        end
        if not list[index].Disabled then
            return index
        end
    end
    return current or 1
end
function DropdownDeep.List(parent, options, opts)
    opts = opts or {}
    local list = Creator.New('ScrollingFrame', {
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, opts.Height or 220),
        Parent = parent,
    })
    Creator.Corner(list, 12)
    Creator.Stroke(list, Theme.Stroke, 0.3, 1)
    Creator.Padding(list, 6, 6, 6, 6)
    Layout.List(list, 4)
    local selected = opts.Selected or {}
    local buttons = {}
    local function refresh()
        for value, btn in pairs(buttons) do
            local active = DropdownDeep.Contains(selected, value)
            btn.BackgroundColor3 = active and Theme.Accent or Theme.Card
            btn.TextColor3 = active and Color3.fromRGB(12, 12, 8) or Theme.Text
        end
    end
    for _, option in ipairs(DropdownDeep.Normalize(options)) do
        local btn = Creator.New('TextButton', {
            BackgroundColor3 = Theme.Card,
            Text = (option.Icon and (resolveIcon(option.Icon) .. ' ') or '') .. option.Title,
            TextSize = 14,
            Font = FONT,
            TextColor3 = Theme.Text,
            AutoButtonColor = false,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.new(1, 0, 0, 36),
            Parent = list,
        })
        Creator.Corner(btn, 9)
        Creator.Padding(btn, 12, 12, 0, 0)
        buttons[option.Value] = btn
        btn.MouseButton1Click:Connect(function()
            if option.Disabled then
                return
            end
            selected = DropdownDeep.ToggleValue(selected, option.Value, opts.Multi)
            refresh()
            safeCallback(opts.Callback, opts.Multi and selected or option.Value, option)
        end)
    end
    refresh()
    return {
        Frame = list,
        GetSelected = function()
            return selected
        end,
        Refresh = refresh,
    }
end
-- Warna dalam ThorHub
local ColorDeep = {}
ThorUI.ColorDeep = ColorDeep
function ColorDeep.RotateHue(color, degrees)
    local h, s, v = color:ToHSV()
    h = (h + (degrees or 0) / 360) % 1
    return Color3.fromHSV(h, s, v)
end
function ColorDeep.Complementary(color)
    return ColorDeep.RotateHue(color, 180)
end
function ColorDeep.Triadic(color)
    return { color, ColorDeep.RotateHue(color, 120), ColorDeep.RotateHue(color, 240) }
end
function ColorDeep.Analogous(color, spread)
    spread = spread or 30
    return { ColorDeep.RotateHue(color, -spread), color, ColorDeep.RotateHue(color, spread) }
end
function ColorDeep.SplitComplementary(color)
    return { color, ColorDeep.RotateHue(color, 150), ColorDeep.RotateHue(color, 210) }
end
function ColorDeep.Shades(color, count)
    count = math.max(count or 5, 2)
    local out = {}
    for i = 0, count - 1 do
        table.insert(out, Colors.Darken(color, i / (count - 1) * 0.8))
    end
    return out
end
function ColorDeep.Tints(color, count)
    count = math.max(count or 5, 2)
    local out = {}
    for i = 0, count - 1 do
        table.insert(out, Colors.Lighten(color, i / (count - 1) * 0.8))
    end
    return out
end
function ColorDeep.Tones(color, count)
    count = math.max(count or 5, 2)
    local gray = Color3.fromRGB(128, 128, 128)
    local out = {}
    for i = 0, count - 1 do
        table.insert(out, Colors.Blend(color, gray, i / (count - 1) * 0.8))
    end
    return out
end
function ColorDeep.ContrastRatio(a, b)
    local la = Colors.Luminance(a) + 0.05
    local lb = Colors.Luminance(b) + 0.05
    if la < lb then
        la, lb = lb, la
    end
    return la / lb
end
function ColorDeep.IsReadable(textColor, background)
    return ColorDeep.ContrastRatio(textColor, background) >= 4.5
end
function ColorDeep.BestText(background, candidates)
    local best, bestRatio = nil, 0
    for _, candidate in ipairs(candidates or { Theme.Text, Color3.new(0, 0, 0), Theme.Accent }) do
        local ratio = ColorDeep.ContrastRatio(candidate, background)
        if ratio > bestRatio then
            best, bestRatio = candidate, ratio
        end
    end
    return best
end
function ColorDeep.GradientStops(colors)
    local seq = {}
    local total = math.max(#colors, 1)
    for i, color in ipairs(colors) do
        local pos = total > 1 and (i - 1) / (total - 1) or 0
        table.insert(seq, ColorSequenceKeypoint.new(pos, color))
    end
    return ColorSequence.new(seq)
end
function ColorDeep.WheelPoint(center, radius, hue, saturation)
    local angle = hue * math.pi * 2 - math.pi / 2
    local dist = radius * math.clamp(saturation, 0, 1)
    return Vector2.new(center.X + math.cos(angle) * dist, center.Y + math.sin(angle) * dist)
end
function ColorDeep.FromWheel(center, radius, point, value)
    local delta = point - center
    local hue = (math.atan2(delta.Y, delta.X) + math.pi / 2) / (math.pi * 2) % 1
    local saturation = math.clamp(delta.Magnitude / math.max(radius, 1), 0, 1)
    return Color3.fromHSV(hue, saturation, value or 1), hue, saturation
end
function ColorDeep.SwatchRow(parent, colors, onPick)
    local row = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34),
        Parent = parent,
    })
    Layout.List(row, 6, Enum.FillDirection.Horizontal)
    for _, color in ipairs(colors or {}) do
        local swatch = Creator.New('TextButton', {
            BackgroundColor3 = color,
            Text = '',
            AutoButtonColor = false,
            Size = UDim2.new(0, 34, 0, 34),
            Parent = row,
        })
        Creator.Corner(swatch, 9)
        Creator.Stroke(swatch, Theme.Stroke, 0.25, 1)
        swatch.MouseButton1Click:Connect(function()
            safeCallback(onPick, color)
        end)
    end
    return row
end
function ColorDeep.Palette(base)
    return {
        Base = base,
        Light = Colors.Lighten(base, 0.25),
        Dark = Colors.Darken(base, 0.25),
        Complement = ColorDeep.Complementary(base),
        Triadic = ColorDeep.Triadic(base),
        Shades = ColorDeep.Shades(base, 5),
        Tints = ColorDeep.Tints(base, 5),
        Text = ColorDeep.BestText(base),
    }
end

-- Slider dalam ThorHub
local SliderDeep = {}
ThorUI.SliderDeep = SliderDeep
function SliderDeep.Percent(value, minV, maxV)
    if maxV == minV then
        return 0
    end
    return math.clamp((value - minV) / (maxV - minV), 0, 1)
end
function SliderDeep.FromPercent(pct, minV, maxV)
    return minV + math.clamp(pct, 0, 1) * (maxV - minV)
end
function SliderDeep.Snap(value, step)
    if not step or step <= 0 then
        return value
    end
    return math.floor(value / step + 0.5) * step
end
function SliderDeep.ClampSnap(value, minV, maxV, step)
    return math.clamp(SliderDeep.Snap(value, step), minV, maxV)
end
function SliderDeep.Ticks(minV, maxV, count)
    count = math.max(count or 5, 2)
    local out = {}
    for i = 0, count - 1 do
        table.insert(out, SliderDeep.FromPercent(i / (count - 1), minV, maxV))
    end
    return out
end
function SliderDeep.Format(value, decimals, suffix)
    decimals = decimals or 0
    local text = string.format('%.' .. decimals .. 'f', value)
    return text .. (suffix or '')
end
function SliderDeep.Parse(text, minV, maxV)
    local value = tonumber((string.gsub(tostring(text or ''), '[^0-9%.%-]', '')))
    if not value then
        return nil
    end
    return math.clamp(value, minV, maxV)
end
function SliderDeep.StepValue(value, minV, maxV, step, direction)
    return SliderDeep.ClampSnap(value + (step or 1) * (direction or 1), minV, maxV, step)
end
function SliderDeep.Range(low, high, minV, maxV)
    low = math.clamp(low or minV, minV, maxV)
    high = math.clamp(high or maxV, minV, maxV)
    if low > high then
        low, high = high, low
    end
    return low, high
end
function SliderDeep.RangeText(low, high, decimals, suffix)
    return SliderDeep.Format(low, decimals, suffix) .. ' - ' .. SliderDeep.Format(high, decimals, suffix)
end
function SliderDeep.Track(parent, opts)
    opts = opts or {}
    local minV, maxV = opts.Min or 0, opts.Max or 100
    local obj = { Value = SliderDeep.ClampSnap(opts.Value or minV, minV, maxV, opts.Step) }
    local track = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 10),
        Parent = parent,
    })
    Creator.Corner(track, 5)
    local fill = Creator.New('Frame', {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
        Parent = track,
    })
    Creator.Corner(fill, 5)
    local knob = Creator.New('Frame', {
        BackgroundColor3 = Theme.Text,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 18),
        Parent = track,
    })
    Creator.Corner(knob, 9)
    Creator.Stroke(knob, Theme.Accent, 0, 2)
    function obj:SetValue(value, fire)
        obj.Value = SliderDeep.ClampSnap(value, minV, maxV, opts.Step)
        local pct = SliderDeep.Percent(obj.Value, minV, maxV)
        fill.Size = UDim2.new(pct, 0, 1, 0)
        knob.Position = UDim2.new(pct, 0, 0.5, 0)
        if fire ~= false then
            safeCallback(opts.Callback, obj.Value)
        end
    end
    function obj:GetValue()
        return obj.Value
    end
    local dragging = false
    local function fromInput(input)
        local pct = (input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
        obj:SetValue(SliderDeep.FromPercent(pct, minV, maxV))
    end
    track.InputBegan:Connect(function(input)
        dragging = true
        fromInput(input)
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging then
            fromInput(input)
        end
    end)
    UserInputService.InputEnded:Connect(function()
        dragging = false
    end)
    obj:SetValue(obj.Value, false)
    obj.Frame = track
    return obj
end
-- Toggle dalam ThorHub
local ToggleDeep = {}
ThorUI.ToggleDeep = ToggleDeep
function ToggleDeep.StateText(value, onText, offText)
    if value then
        return onText or 'ON'
    end
    return offText or 'OFF'
end
function ToggleDeep.Switch(parent, opts)
    opts = opts or {}
    local obj = { Value = opts.Value == true }
    local track = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = '',
        AutoButtonColor = false,
        Size = UDim2.new(0, 52, 0, 28),
        Parent = parent,
    })
    Creator.Corner(track, 14)
    local knob = Creator.New('Frame', {
        BackgroundColor3 = Theme.Text,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 4, 0.5, 0),
        Size = UDim2.new(0, 20, 0, 20),
        Parent = track,
    })
    Creator.Corner(knob, 10)
    function obj:SetValue(value, fire)
        obj.Value = value == true
        Creator.Tween(track, 0.2, { BackgroundColor3 = obj.Value and Theme.Accent or Theme.CardHover })
        Creator.Tween(knob, 0.2, { Position = UDim2.new(0, obj.Value and 28 or 4, 0.5, 0) })
        if fire ~= false then
            safeCallback(opts.Callback, obj.Value)
        end
    end
    function obj:Toggle()
        obj:SetValue(not obj.Value)
    end
    track.MouseButton1Click:Connect(function()
        obj:Toggle()
    end)
    obj:SetValue(obj.Value, false)
    obj.Frame = track
    return obj
end
function ToggleDeep.Group(parent, items, opts)
    opts = opts or {}
    local state = {}
    local frame = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.List(frame, 6)
    for _, item in ipairs(items or {}) do
        state[item.Title] = item.Value == true
        local row = Creator.New('Frame', {
            BackgroundColor3 = Theme.Card,
            Size = UDim2.new(1, 0, 0, 44),
            Parent = frame,
        })
        Creator.Corner(row, 11)
        local lbl = label(item.Title, 14, Theme.Text, false)
        lbl.Position = UDim2.new(0, 14, 0, 0)
        lbl.Size = UDim2.new(1, -84, 1, 0)
        lbl.Parent = row
        local sw = ToggleDeep.Switch(row, {
            Value = state[item.Title],
            Callback = function(value)
                state[item.Title] = value
                safeCallback(opts.Callback, item.Title, value, state)
            end,
        })
        sw.Frame.AnchorPoint = Vector2.new(1, 0.5)
        sw.Frame.Position = UDim2.new(1, -12, 0.5, 0)
    end
    return { Frame = frame, State = state }
end
-- Input dalam ThorHub
local InputDeep = {}
ThorUI.InputDeep = InputDeep
function InputDeep.Clean(text, opts)
    opts = opts or {}
    text = tostring(text or '')
    if opts.Trim ~= false then
        text = Utils.Trim(text)
    end
    if opts.Numeric then
        text = string.gsub(text, '[^0-9%.%-]', '')
    end
    if opts.MaxLength and #text > opts.MaxLength then
        text = string.sub(text, 1, opts.MaxLength)
    end
    return text
end
function InputDeep.Validate(text, opts)
    opts = opts or {}
    text = InputDeep.Clean(text, opts)
    if opts.Required and text == '' then
        return false, 'Wajib diisi', text
    end
    if opts.MinLength and #text < opts.MinLength then
        return false, 'Minimal ' .. opts.MinLength .. ' karakter', text
    end
    if opts.Numeric and text ~= '' and not tonumber(text) then
        return false, 'Harus angka', text
    end
    if opts.Pattern and not string.match(text, opts.Pattern) then
        return false, 'Format tidak valid', text
    end
    if opts.Validator then
        local ok, message = opts.Validator(text)
        if not ok then
            return false, message or 'Tidak valid', text
        end
    end
    return true, nil, text
end
function InputDeep.Box(parent, opts)
    opts = opts or {}
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, 44),
        Parent = parent,
    })
    Creator.Corner(frame, 11)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local box = Creator.New('TextBox', {
        BackgroundTransparency = 1,
        Text = opts.Value or '',
        PlaceholderText = opts.Placeholder or 'Ketik di sini...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(1, -28, 1, 0),
        Parent = frame,
    })
    local obj = { Frame = frame, Box = box, Value = opts.Value or '' }
    function obj:SetValue(value)
        obj.Value = InputDeep.Clean(value, opts)
        box.Text = obj.Value
    end
    function obj:GetValue()
        return obj.Value
    end
    box.FocusLost:Connect(function(enter)
        local ok, message, cleaned = InputDeep.Validate(box.Text, opts)
        if ok then
            obj.Value = cleaned
            box.Text = cleaned
            safeCallback(opts.Callback, cleaned, enter)
        else
            ThorUI:Notify({ Title = 'Input', Content = message, Icon = 'alert', Duration = 3 })
            box.Text = obj.Value
        end
    end)
    return obj
end
function InputDeep.SearchBox(parent, opts)
    opts = opts or {}
    local obj = InputDeep.Box(parent, { Placeholder = opts.Placeholder or 'Cari...' })
    local debounce = Utils.Debounce(opts.Delay or 0.25, function(text)
        safeCallback(opts.Callback, text)
    end)
    obj.Box:GetPropertyChangedSignal('Text'):Connect(function()
        debounce(obj.Box.Text)
    end)
    return obj
end
-- Keybind dalam ThorHub
local KeybindDeep = {}
ThorUI.KeybindDeep = KeybindDeep
function KeybindDeep.Name(key)
    if not key then
        return 'None'
    end
    if typeof(key) == 'EnumItem' then
        return key.Name
    end
    return tostring(key)
end
function KeybindDeep.IsBindable(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        return false
    end
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        return false
    end
    if input.KeyCode == Enum.KeyCode.Unknown then
        return false
    end
    return true
end
function KeybindDeep.Conflicts(bindings, key, except)
    for name, bound in pairs(bindings or {}) do
        if name ~= except and bound == key then
            return name
        end
    end
    return nil
end
function KeybindDeep.Capture(callback, timeout)
    local done = false
    local connection
    connection = UserInputService.InputBegan:Connect(function(input)
        if done or not KeybindDeep.IsBindable(input) then
            return
        end
        done = true
        connection:Disconnect()
        safeCallback(callback, input.KeyCode)
    end)
    if timeout then
        task.delay(timeout, function()
            if not done then
                done = true
                connection:Disconnect()
                safeCallback(callback, nil)
            end
        end)
    end
    return function()
        done = true
        connection:Disconnect()
    end
end
function KeybindDeep.Chip(parent, opts)
    opts = opts or {}
    local obj = { Value = opts.Value }
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = KeybindDeep.Name(obj.Value),
        TextSize = 13,
        Font = FONT_BOLD,
        TextColor3 = Theme.Accent,
        AutoButtonColor = false,
        Size = UDim2.new(0, 110, 0, 34),
        Parent = parent,
    })
    Creator.Corner(btn, 9)
    Creator.Stroke(btn, Theme.Stroke, 0.25, 1)
    function obj:SetValue(key, fire)
        obj.Value = key
        btn.Text = KeybindDeep.Name(key)
        if fire ~= false then
            safeCallback(opts.Callback, key)
        end
    end
    btn.MouseButton1Click:Connect(function()
        btn.Text = 'Tekan tombol...'
        KeybindDeep.Capture(function(key)
            if key then
                obj:SetValue(key)
            else
                btn.Text = KeybindDeep.Name(obj.Value)
            end
        end, 6)
    end)
    obj.Frame = btn
    return obj
end
-- Window dalam ThorHub
local WindowDeep = {}
ThorUI.WindowDeep = WindowDeep
function WindowDeep.SnapZone(position, viewport, margin)
    margin = margin or 24
    if position.X < margin and position.Y < margin then
        return 'TopLeft'
    end
    if position.X > viewport.X - margin and position.Y < margin then
        return 'TopRight'
    end
    if position.X < margin and position.Y > viewport.Y - margin then
        return 'BottomLeft'
    end
    if position.X > viewport.X - margin and position.Y > viewport.Y - margin then
        return 'BottomRight'
    end
    if position.Y < margin then
        return 'Top'
    end
    if position.X < margin then
        return 'Left'
    end
    if position.X > viewport.X - margin then
        return 'Right'
    end
    return 'None'
end
function WindowDeep.DockPosition(zone, size, viewport, margin)
    margin = margin or 14
    local x, y = margin, margin
    if string.find(zone, 'Right') then
        x = viewport.X - size.X - margin
    end
    if string.find(zone, 'Bottom') then
        y = viewport.Y - size.Y - margin
    end
    if zone == 'Top' or zone == 'Bottom' then
        x = (viewport.X - size.X) / 2
    end
    if zone == 'Left' or zone == 'Right' then
        y = (viewport.Y - size.Y) / 2
    end
    return UDim2.new(0, x, 0, y)
end
function WindowDeep.ClampPosition(position, size, viewport)
    local x = math.clamp(position.X.Offset, 0, math.max(viewport.X - size.X, 0))
    local y = math.clamp(position.Y.Offset, 0, math.max(viewport.Y - size.Y, 0))
    return UDim2.new(0, x, 0, y)
end
function WindowDeep.Centered(size, viewport)
    return UDim2.new(0, (viewport.X - size.X) / 2, 0, (viewport.Y - size.Y) / 2)
end
function WindowDeep.FitSize(preferred, viewport, ratio)
    ratio = ratio or 0.92
    local w = math.min(preferred.X, viewport.X * ratio)
    local h = math.min(preferred.Y, viewport.Y * ratio)
    return Vector2.new(math.floor(w), math.floor(h))
end
function WindowDeep.TabOrder(tabs)
    local out = {}
    for i, tab in ipairs(tabs or {}) do
        out[i] = { Index = i, Title = tab.Title or tab.Name or ('Tab ' .. i), Tab = tab }
    end
    return out
end
function WindowDeep.MoveTab(tabs, fromIndex, toIndex)
    if fromIndex < 1 or fromIndex > #tabs then
        return tabs
    end
    toIndex = math.clamp(toIndex, 1, #tabs)
    local tab = table.remove(tabs, fromIndex)
    table.insert(tabs, toIndex, tab)
    return tabs
end
function WindowDeep.FindTab(tabs, title)
    for i, tab in ipairs(tabs or {}) do
        if tab.Title == title or tab.Name == title then
            return tab, i
        end
    end
    return nil, 0
end
function WindowDeep.NextTab(tabs, current, step)
    if not tabs or #tabs == 0 then
        return nil, 0
    end
    local index = current or 1
    for _ = 1, #tabs do
        index = index + (step or 1)
        if index > #tabs then
            index = 1
        end
        if index < 1 then
            index = #tabs
        end
        if not tabs[index].Locked then
            return tabs[index], index
        end
    end
    return tabs[current or 1], current or 1
end
function WindowDeep.Breadcrumb(parts)
    local clean = {}
    for _, part in ipairs(parts or {}) do
        if part and part ~= '' then
            table.insert(clean, tostring(part))
        end
    end
    return table.concat(clean, ' / ')
end
function WindowDeep.SidebarWidth(collapsed, expandedWidth)
    if collapsed then
        return 64
    end
    return expandedWidth or 210
end
function WindowDeep.TitleBar(parent, opts)
    opts = opts or {}
    local bar = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = UDim2.new(1, 0, 0, 48),
        Parent = parent,
    })
    Creator.Corner(bar, 14)
    local title = label(opts.Title or 'ThorHub', 16, Theme.Text, true)
    title.Position = UDim2.new(0, 16, 0, 0)
    title.Size = UDim2.new(1, -140, 1, 0)
    title.Parent = bar
    local function button(text, offset, callback, color)
        local btn = Creator.New('TextButton', {
            BackgroundColor3 = Theme.CardHover,
            Text = text,
            TextSize = 14,
            Font = FONT_BOLD,
            TextColor3 = color or Theme.Text,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, offset, 0.5, 0),
            Size = UDim2.new(0, 34, 0, 34),
            Parent = bar,
        })
        Creator.Corner(btn, 10)
        btn.MouseButton1Click:Connect(function()
            safeCallback(callback)
        end)
        return btn
    end
    button('X', -12, opts.OnClose, Theme.Danger)
    button('-', -54, opts.OnMinimize)
    button('+', -96, opts.OnMaximize, Theme.Accent)
    return bar
end
function WindowDeep.StatusBar(parent, text)
    local bar = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 30),
        Parent = parent,
    })
    local lbl = label(text or 'Thor Labs', 12, Theme.Muted, false)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.Size = UDim2.new(1, -28, 1, 0)
    lbl.Parent = bar
    return {
        Frame = bar,
        Label = lbl,
        SetText = function(value)
            lbl.Text = value
        end,
    }
end
-- Section dan stack dalam ThorHub
local SectionDeep = {}
ThorUI.SectionDeep = SectionDeep
function SectionDeep.Header(parent, title, subtitle, icon)
    local frame = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, subtitle and 52 or 34),
        Parent = parent,
    })
    local titleLabel = label((icon and (resolveIcon(icon) .. ' ') or '') .. (title or 'Section'), 16, Theme.Text, true)
    titleLabel.Size = UDim2.new(1, 0, 0, 26)
    titleLabel.Parent = frame
    if subtitle then
        local sub = label(subtitle, 13, Theme.Muted, false)
        sub.Position = UDim2.new(0, 0, 0, 26)
        sub.Size = UDim2.new(1, 0, 0, 20)
        sub.Parent = frame
    end
    local line = Creator.Divider(frame, 0.55)
    line.AnchorPoint = Vector2.new(0, 1)
    line.Position = UDim2.new(0, 0, 1, 0)
    return frame
end
function SectionDeep.Collapsible(parent, opts)
    opts = opts or {}
    local open = opts.Open ~= false
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Creator.Corner(frame, 14)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    Creator.Padding(frame, 14, 14, 10, 12)
    local header = Creator.New('TextButton', {
        BackgroundTransparency = 1,
        Text = (opts.Title or 'Section') .. (open and '  v' or '  >'),
        TextSize = 15,
        Font = FONT_BOLD,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 30),
        Parent = frame,
    })
    local body = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Visible = open,
        Parent = frame,
    })
    Layout.List(body, 8)
    local obj = { Frame = frame, Body = body, Open = open }
    function obj:SetOpen(value)
        obj.Open = value == true
        body.Visible = obj.Open
        header.Text = (opts.Title or 'Section') .. (obj.Open and '  v' or '  >')
        safeCallback(opts.OnToggle, obj.Open)
    end
    header.MouseButton1Click:Connect(function()
        obj:SetOpen(not obj.Open)
    end)
    return obj
end
function SectionDeep.Row(parent, gap)
    local row = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.List(row, gap or 8, Enum.FillDirection.Horizontal)
    return row
end
function SectionDeep.Column(parent, gap)
    local col = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.List(col, gap or 8)
    return col
end
function SectionDeep.Grid(parent, columns, cellHeight, gap)
    columns = math.max(columns or 2, 1)
    gap = gap or 8
    local frame = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    local grid = Instance.new('UIGridLayout')
    grid.CellSize = UDim2.new(1 / columns, -gap, 0, cellHeight or 64)
    grid.CellPadding = UDim2.new(0, gap, 0, gap)
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.Parent = frame
    return frame
end
function SectionDeep.Card(parent, opts)
    opts = opts or {}
    local card = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Creator.Corner(card, 14)
    Creator.Stroke(card, Theme.Stroke, 0.3, 1)
    Creator.Padding(card, 14, 14, 12, 12)
    Layout.List(card, 8)
    if opts.Title then
        local title = label(opts.Title, 15, Theme.Text, true)
        title.Size = UDim2.new(1, 0, 0, 24)
        title.Parent = card
    end
    if opts.Content then
        local content = label(opts.Content, 13, Theme.Muted, false)
        content.TextWrapped = true
        content.AutomaticSize = Enum.AutomaticSize.Y
        content.Size = UDim2.new(1, 0, 0, 0)
        content.Parent = card
    end
    return card
end
function SectionDeep.Empty(parent, title, content, icon)
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, 150),
        Parent = parent,
    })
    Creator.Corner(frame, 16)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    local iconLabel = label(resolveIcon(icon or 'info'), 34, Theme.Accent, true, Enum.TextXAlignment.Center)
    iconLabel.Position = UDim2.new(0, 0, 0, 22)
    iconLabel.Size = UDim2.new(1, 0, 0, 44)
    iconLabel.Parent = frame
    local titleLabel = label(title or 'Kosong', 16, Theme.Text, true, Enum.TextXAlignment.Center)
    titleLabel.Position = UDim2.new(0, 16, 0, 72)
    titleLabel.Size = UDim2.new(1, -32, 0, 26)
    titleLabel.Parent = frame
    local contentLabel = label(content or '', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
    contentLabel.Position = UDim2.new(0, 16, 0, 100)
    contentLabel.Size = UDim2.new(1, -32, 0, 36)
    contentLabel.TextWrapped = true
    contentLabel.Parent = frame
    return frame
end
-- Tab dalam ThorHub
local TabDeep = {}
ThorUI.TabDeep = TabDeep
function TabDeep.BadgeText(count)
    if not count or count <= 0 then
        return nil
    end
    if count > 99 then
        return '99+'
    end
    return tostring(count)
end
function TabDeep.SortTabs(tabs)
    local out = {}
    for _, tab in ipairs(tabs or {}) do
        table.insert(out, tab)
    end
    table.sort(out, function(a, b)
        return (a.Order or 0) < (b.Order or 0)
    end)
    return out
end
function TabDeep.FindByTitle(tabs, title)
    for _, tab in ipairs(tabs or {}) do
        if tab.Title == title then
            return tab
        end
    end
    return nil
end
function TabDeep.EnabledTabs(tabs)
    local out = {}
    for _, tab in ipairs(tabs or {}) do
        if not tab.Locked and not tab.Disabled then
            table.insert(out, tab)
        end
    end
    return out
end
function TabDeep.NextEnabled(tabs, current)
    local list = TabDeep.EnabledTabs(tabs)
    if #list == 0 then
        return nil
    end
    for i, tab in ipairs(list) do
        if tab == current then
            return list[i % #list + 1]
        end
    end
    return list[1]
end
function TabDeep.PreviousEnabled(tabs, current)
    local list = TabDeep.EnabledTabs(tabs)
    if #list == 0 then
        return nil
    end
    for i, tab in ipairs(list) do
        if tab == current then
            return list[(i - 2) % #list + 1]
        end
    end
    return list[#list]
end
function TabDeep.TotalElements(tabs)
    local total = 0
    for _, tab in ipairs(tabs or {}) do
        total = total + #(tab.Elements or {})
    end
    return total
end
function TabDeep.SearchElements(tabs, query)
    query = string.lower(query or '')
    local out = {}
    for _, tab in ipairs(tabs or {}) do
        for _, el in ipairs(tab.Elements or {}) do
            local title = string.lower(el.Title or '')
            if query == '' or string.find(title, query, 1, true) then
                table.insert(out, { Tab = tab, Element = el })
            end
        end
    end
    return out
end
function TabDeep.GroupBySection(tabs)
    local groups = {}
    for _, tab in ipairs(tabs or {}) do
        local key = tab.Section or 'Umum'
        groups[key] = groups[key] or {}
        table.insert(groups[key], tab)
    end
    return groups
end
function TabDeep.SidebarHeight(tabs, rowHeight, sectionHeight)
    local height = 0
    local seen = {}
    for _, tab in ipairs(tabs or {}) do
        height = height + (rowHeight or 38)
        local key = tab.Section or 'Umum'
        if not seen[key] then
            seen[key] = true
            height = height + (sectionHeight or 24)
        end
    end
    return height
end
-- Elemen dalam ThorHub
local ElementDeep = {}
ThorUI.ElementDeep = ElementDeep
function ElementDeep.VisibleElements(elements)
    local out = {}
    for _, el in ipairs(elements or {}) do
        if el.Visible ~= false then
            table.insert(out, el)
        end
    end
    return out
end
function ElementDeep.ByFlag(elements, flag)
    for _, el in ipairs(elements or {}) do
        if el.Flag == flag then
            return el
        end
    end
    return nil
end
function ElementDeep.Flags(elements)
    local out = {}
    for _, el in ipairs(elements or {}) do
        if el.Flag then
            out[el.Flag] = el.Value
        end
    end
    return out
end
function ElementDeep.ApplyFlags(elements, flags)
    local applied = 0
    for _, el in ipairs(elements or {}) do
        if el.Flag and flags[el.Flag] ~= nil and el.SetValue then
            el:SetValue(flags[el.Flag], false)
            applied = applied + 1
        end
    end
    return applied
end
function ElementDeep.ResetAll(elements)
    for _, el in ipairs(elements or {}) do
        if el.Default ~= nil and el.SetValue then
            el:SetValue(el.Default, false)
        end
    end
end
function ElementDeep.SetAllVisible(elements, visible)
    for _, el in ipairs(elements or {}) do
        if el.SetVisible then
            el:SetVisible(visible)
        end
    end
end
function ElementDeep.CountByType(elements)
    local counts = {}
    for _, el in ipairs(elements or {}) do
        local kind = el.Type or 'Unknown'
        counts[kind] = (counts[kind] or 0) + 1
    end
    return counts
end
function ElementDeep.Height(elements, gap)
    local total = 0
    for _, el in ipairs(ElementDeep.VisibleElements(elements)) do
        total = total + (el.Height or 44) + (gap or 8)
    end
    return math.max(total - (gap or 8), 0)
end
function ElementDeep.ValidateAll(elements)
    local errors = {}
    for _, el in ipairs(elements or {}) do
        if el.Validator then
            local ok, msg = el.Validator(el.Value)
            if not ok then
                table.insert(errors, { Element = el, Message = msg })
            end
        end
    end
    return #errors == 0, errors
end
-- Dropdown dalam ThorHub
local DropdownDeep = {}
ThorUI.DropdownDeep = DropdownDeep
function DropdownDeep.Normalize(options)
    local out = {}
    for i, opt in ipairs(options or {}) do
        if type(opt) == 'table' then
            table.insert(
                out,
                { Title = opt.Title or opt.Name or tostring(i), Value = opt.Value or opt.Title or opt.Name }
            )
        else
            table.insert(out, { Title = tostring(opt), Value = opt })
        end
    end
    return out
end
function DropdownDeep.Filter(options, query)
    query = string.lower(query or '')
    local out = {}
    for _, opt in ipairs(DropdownDeep.Normalize(options)) do
        if query == '' or string.find(string.lower(opt.Title), query, 1, true) then
            table.insert(out, opt)
        end
    end
    return out
end
function DropdownDeep.ToggleValue(selected, value, multi)
    selected = selected or {}
    if not multi then
        return { value }
    end
    local out = {}
    local found = false
    for _, item in ipairs(selected) do
        if item == value then
            found = true
        else
            table.insert(out, item)
        end
    end
    if not found then
        table.insert(out, value)
    end
    return out
end
function DropdownDeep.Contains(selected, value)
    for _, item in ipairs(selected or {}) do
        if item == value then
            return true
        end
    end
    return false
end
function DropdownDeep.DisplayText(selected, placeholder, maxShow)
    if not selected or #selected == 0 then
        return placeholder or 'Pilih...'
    end
    maxShow = maxShow or 3
    local parts = {}
    for i = 1, math.min(#selected, maxShow) do
        table.insert(parts, tostring(selected[i]))
    end
    local text = table.concat(parts, ', ')
    if #selected > maxShow then
        text = text .. ' +' .. (#selected - maxShow)
    end
    return text
end
function DropdownDeep.ListHeight(count, rowHeight, maxHeight)
    return math.min(count * (rowHeight or 34) + 8, maxHeight or 220)
end
function DropdownDeep.Page(options, page, perPage)
    perPage = perPage or 8
    local out = {}
    local start = (page - 1) * perPage + 1
    for i = start, math.min(start + perPage - 1, #options) do
        table.insert(out, options[i])
    end
    return out, math.max(math.ceil(#options / perPage), 1)
end
function DropdownDeep.Sort(options)
    local out = DropdownDeep.Normalize(options)
    table.sort(out, function(a, b)
        return a.Title < b.Title
    end)
    return out
end
-- Slider dalam ThorHub
local SliderDeep = {}
ThorUI.SliderDeep = SliderDeep
function SliderDeep.Snap(value, minV, maxV, step)
    step = step or 1
    local snapped = math.floor((value - minV) / step + 0.5) * step + minV
    return math.clamp(snapped, minV, maxV)
end
function SliderDeep.Percent(value, minV, maxV)
    if maxV == minV then
        return 0
    end
    return math.clamp((value - minV) / (maxV - minV), 0, 1)
end
function SliderDeep.FromPercent(pct, minV, maxV, step)
    return SliderDeep.Snap(minV + pct * (maxV - minV), minV, maxV, step)
end
function SliderDeep.Format(value, suffix, decimals)
    decimals = decimals or 0
    return string.format('%.' .. decimals .. 'f', value) .. (suffix or '')
end
function SliderDeep.Ticks(minV, maxV, count)
    local out = {}
    for i = 0, count do
        table.insert(out, minV + (maxV - minV) * i / count)
    end
    return out
end
function SliderDeep.Nudge(value, direction, step, minV, maxV)
    return SliderDeep.Snap(value + direction * (step or 1), minV, maxV, step)
end
function SliderDeep.RangeText(minV, maxV, suffix)
    return SliderDeep.Format(minV, suffix) .. ' - ' .. SliderDeep.Format(maxV, suffix)
end
function SliderDeep.IsAtLimit(value, minV, maxV)
    if value <= minV then
        return 'Min'
    end
    if value >= maxV then
        return 'Max'
    end
    return nil
end
-- Input dalam ThorHub
local InputDeep = {}
ThorUI.InputDeep = InputDeep
function InputDeep.Sanitize(text, maxLength)
    text = tostring(text or '')
    text = string.gsub(text, '[\r\n]', ' ')
    if maxLength and #text > maxLength then
        text = string.sub(text, 1, maxLength)
    end
    return text
end
function InputDeep.Numeric(text)
    return string.gsub(tostring(text or ''), '[^0-9%.%-]', '')
end
function InputDeep.IsEmail(text)
    return string.match(tostring(text or ''), '^[^@%s]+@[^@%s]+%.[^@%s]+$') ~= nil
end
function InputDeep.IsUrl(text)
    return string.match(tostring(text or ''), '^https?://') ~= nil
end
function InputDeep.WordCount(text)
    local count = 0
    for _ in string.gmatch(tostring(text or ''), '%S+') do
        count = count + 1
    end
    return count
end
function InputDeep.Counter(text, maxLength)
    if not maxLength then
        return tostring(#tostring(text or ''))
    end
    return #tostring(text or '') .. '/' .. maxLength
end
function InputDeep.Validate(text, rules)
    rules = rules or {}
    if rules.Required and Utils.Trim(text) == '' then
        return false, 'Wajib diisi'
    end
    if rules.MinLength and #text < rules.MinLength then
        return false, 'Terlalu pendek'
    end
    if rules.MaxLength and #text > rules.MaxLength then
        return false, 'Terlalu panjang'
    end
    if rules.Email and not InputDeep.IsEmail(text) then
        return false, 'Email tidak valid'
    end
    if rules.Numeric and tonumber(text) == nil then
        return false, 'Harus angka'
    end
    return true, nil
end
-- Warna dalam ThorHub
local ColorDeep = {}
ThorUI.ColorDeep = ColorDeep
function ColorDeep.Hsv(h, s, v)
    return Color3.fromHSV(h % 1, math.clamp(s, 0, 1), math.clamp(v, 0, 1))
end
function ColorDeep.ToHsv(color)
    local h, s, v = color:ToHSV()
    return { H = h, S = s, V = v }
end
function ColorDeep.ShadeScale(color, count)
    local hsv = ColorDeep.ToHsv(color)
    local out = {}
    for i = 1, count do
        local v = hsv.V * i / count
        table.insert(out, ColorDeep.Hsv(hsv.H, hsv.S, v))
    end
    return out
end
function ColorDeep.TintScale(color, count)
    local out = {}
    for i = 1, count do
        table.insert(out, Colors.Blend(color, Color3.new(1, 1, 1), i / (count + 1)))
    end
    return out
end
function ColorDeep.Complementary(color)
    local hsv = ColorDeep.ToHsv(color)
    return ColorDeep.Hsv(hsv.H + 0.5, hsv.S, hsv.V)
end
function ColorDeep.AnalogousSet(color)
    local hsv = ColorDeep.ToHsv(color)
    return {
        ColorDeep.Hsv(hsv.H - 0.08, hsv.S, hsv.V),
        color,
        ColorDeep.Hsv(hsv.H + 0.08, hsv.S, hsv.V),
    }
end
function ColorDeep.TriadSet(color)
    local hsv = ColorDeep.ToHsv(color)
    return {
        color,
        ColorDeep.Hsv(hsv.H + 1 / 3, hsv.S, hsv.V),
        ColorDeep.Hsv(hsv.H + 2 / 3, hsv.S, hsv.V),
    }
end
function ColorDeep.Rainbow(count)
    local out = {}
    for i = 1, count do
        table.insert(out, ColorDeep.Hsv((i - 1) / count, 0.75, 1))
    end
    return out
end
function ColorDeep.Nearest(color, palette)
    local best, bestDist = nil, math.huge
    for _, candidate in ipairs(palette or {}) do
        local dr = color.R - candidate.R
        local dg = color.G - candidate.G
        local db = color.B - candidate.B
        local dist = dr * dr + dg * dg + db * db
        if dist < bestDist then
            best, bestDist = candidate, dist
        end
    end
    return best
end
function ColorDeep.WithAlpha(color, alpha)
    return Color3.new(color.R, color.G, color.B), math.clamp(alpha or 1, 0, 1)
end
-- Pencarian dalam ThorHub
local SearchDeep = {}
ThorUI.SearchDeep = SearchDeep
function SearchDeep.Normalize(text)
    text = string.lower(tostring(text or ''))
    text = string.gsub(text, '%s+', ' ')
    return Utils.Trim(text)
end
function SearchDeep.Score(query, title)
    query = SearchDeep.Normalize(query)
    title = SearchDeep.Normalize(title)
    if query == '' then
        return 1
    end
    if title == query then
        return 100
    end
    if string.sub(title, 1, #query) == query then
        return 80
    end
    local pos = string.find(title, query, 1, true)
    if pos then
        return 60 - math.min(pos, 30)
    end
    local matched = 0
    local index = 1
    for i = 1, #query do
        local found = string.find(title, string.sub(query, i, i), index, true)
        if found then
            matched = matched + 1
            index = found + 1
        end
    end
    return matched / #query * 30
end
function SearchDeep.Rank(items, query, getTitle)
    local scored = {}
    for _, item in ipairs(items or {}) do
        local title = getTitle and getTitle(item) or item.Title or tostring(item)
        local score = SearchDeep.Score(query, title)
        if score > 0 then
            table.insert(scored, { Item = item, Score = score })
        end
    end
    table.sort(scored, function(a, b)
        return a.Score > b.Score
    end)
    local out = {}
    for _, entry in ipairs(scored) do
        table.insert(out, entry.Item)
    end
    return out
end
function SearchDeep.Highlight(title, query, hex)
    local pos = string.find(string.lower(title), string.lower(query), 1, true)
    if not pos then
        return title
    end
    local before = string.sub(title, 1, pos - 1)
    local match = string.sub(title, pos, pos + #query - 1)
    local after = string.sub(title, pos + #query)
    return before .. '<font color="' .. (hex or '#FFD700') .. '"><b>' .. match .. '</b></font>' .. after
end
function SearchDeep.RecentList(history, limit)
    local out = {}
    local seen = {}
    for i = #history, 1, -1 do
        local item = history[i]
        if not seen[item] then
            seen[item] = true
            table.insert(out, item)
            if #out >= (limit or 8) then
                break
            end
        end
    end
    return out
end
-- Key dalam ThorHub
local KeyDeep = {}
ThorUI.KeyDeep = KeyDeep
function KeyDeep.Normalize(key)
    key = tostring(key or '')
    key = string.gsub(key, '%s+', '')
    return string.upper(key)
end
function KeyDeep.Mask(key, visible)
    key = tostring(key or '')
    visible = visible or 4
    if #key <= visible then
        return string.rep('*', #key)
    end
    return string.rep('*', #key - visible) .. string.sub(key, -visible)
end
function KeyDeep.Format(key, group)
    key = KeyDeep.Normalize(key)
    group = group or 4
    local parts = {}
    for i = 1, #key, group do
        table.insert(parts, string.sub(key, i, i + group - 1))
    end
    return table.concat(parts, '-')
end
function KeyDeep.IsExpired(expiresAt)
    if not expiresAt then
        return false
    end
    return os.time() > expiresAt
end
function KeyDeep.RemainingText(expiresAt)
    if not expiresAt then
        return 'Selamanya'
    end
    local diff = expiresAt - os.time()
    if diff <= 0 then
        return 'Kedaluwarsa'
    end
    if diff < 3600 then
        return math.ceil(diff / 60) .. ' menit'
    end
    if diff < 86400 then
        return math.ceil(diff / 3600) .. ' jam'
    end
    return math.ceil(diff / 86400) .. ' hari'
end
function KeyDeep.CheckList(key, list)
    key = KeyDeep.Normalize(key)
    for _, candidate in ipairs(list or {}) do
        if KeyDeep.Normalize(candidate) == key then
            return true
        end
    end
    return false
end
function KeyDeep.Save(key, name)
    return Storage.Write(name or 'key', { Key = key, SavedAt = os.time() })
end
function KeyDeep.Load(name)
    local data = Storage.Read(name or 'key')
    if data then
        return data.Key
    end
    return nil
end
function KeyDeep.Clear(name)
    Storage.Delete(name or 'key')
end
-- Config dalam ThorHub
local ConfigDeep = {}
ThorUI.ConfigDeep = ConfigDeep
function ConfigDeep.DeepCopy(value)
    if type(value) ~= 'table' then
        return value
    end
    local out = {}
    for k, v in pairs(value) do
        out[k] = ConfigDeep.DeepCopy(v)
    end
    return out
end
function ConfigDeep.Merge(base, override)
    local out = ConfigDeep.DeepCopy(base or {})
    for k, v in pairs(override or {}) do
        if type(v) == 'table' and type(out[k]) == 'table' then
            out[k] = ConfigDeep.Merge(out[k], v)
        else
            out[k] = ConfigDeep.DeepCopy(v)
        end
    end
    return out
end
function ConfigDeep.Diff(a, b, prefix)
    local changes = {}
    prefix = prefix or ''
    local keys = {}
    for k in pairs(a or {}) do
        keys[k] = true
    end
    for k in pairs(b or {}) do
        keys[k] = true
    end
    for k in pairs(keys) do
        local path = prefix == '' and tostring(k) or prefix .. '.' .. tostring(k)
        if type(a[k]) == 'table' and type(b[k]) == 'table' then
            for _, change in ipairs(ConfigDeep.Diff(a[k], b[k], path)) do
                table.insert(changes, change)
            end
        elseif a[k] ~= b[k] then
            table.insert(changes, { Path = path, From = a[k], To = b[k] })
        end
    end
    return changes
end
function ConfigDeep.GetPath(config, path)
    local current = config
    for part in string.gmatch(path, '[^%.]+') do
        if type(current) ~= 'table' then
            return nil
        end
        current = current[part]
    end
    return current
end
function ConfigDeep.SetPath(config, path, value)
    local parts = Utils.Split(path, '.')
    local current = config
    for i = 1, #parts - 1 do
        current[parts[i]] = current[parts[i]] or {}
        current = current[parts[i]]
    end
    current[parts[#parts]] = value
    return config
end
function ConfigDeep.Validate(config, schema)
    local errors = {}
    for key, expected in pairs(schema or {}) do
        if config[key] ~= nil and type(config[key]) ~= expected then
            table.insert(errors, key .. ' harus ' .. expected)
        end
    end
    return #errors == 0, errors
end
function ConfigDeep.Summary(config)
    local count = 0
    for _ in pairs(config or {}) do
        count = count + 1
    end
    return count .. ' pengaturan'
end
-- Notifikasi dalam ThorHub
local NotifyDeep = {}
ThorUI.NotifyDeep = NotifyDeep
function NotifyDeep.IconFor(kind)
    local icons = { Success = 'check', Error = 'x', Warning = 'alert', Info = 'info', Key = 'key' }
    return icons[kind] or 'bell'
end
function NotifyDeep.ColorFor(kind)
    if kind == 'Success' then
        return Theme.Success or Theme.Accent
    end
    if kind == 'Error' then
        return Theme.Danger
    end
    if kind == 'Warning' then
        return Theme.Warning or Theme.Accent
    end
    return Theme.Accent
end
function NotifyDeep.Send(kind, title, content, duration)
    return ThorUI:Notify({
        Title = title,
        Content = content,
        Icon = NotifyDeep.IconFor(kind),
        Duration = duration or 4,
    })
end
function NotifyDeep.Countdown(title, seconds, onDone)
    local remaining = seconds
    local note = NotifyDeep.Send('Info', title, remaining .. ' detik', seconds)
    task.spawn(function()
        while remaining > 0 do
            task.wait(1)
            remaining = remaining - 1
        end
        if onDone then
            onDone()
        end
    end)
    return note
end
local onceSeen = {}
function NotifyDeep.Once(id, title, content)
    if onceSeen[id] then
        return nil
    end
    onceSeen[id] = true
    return NotifyDeep.Send('Info', title, content)
end
function NotifyDeep.ResetOnce(id)
    if id then
        onceSeen[id] = nil
    else
        table.clear(onceSeen)
    end
end
function NotifyDeep.Progress(title, pct)
    local filled = math.floor(math.clamp(pct, 0, 1) * 20)
    local bar = string.rep('#', filled) .. string.rep('-', 20 - filled)
    return NotifyDeep.Send('Info', title, bar .. ' ' .. math.floor(pct * 100) .. '%', 3)
end
-- Dialog dalam ThorHub
local DialogDeep = {}
ThorUI.DialogDeep = DialogDeep
function DialogDeep.Confirm(title, content, onYes)
    return ThorUI:Popup({
        Title = title or 'Konfirmasi',
        Content = content or 'Lanjutkan?',
        Buttons = {
            { Title = 'Ya', Variant = 'Primary', Callback = onYes },
            { Title = 'Batal', Variant = 'Secondary' },
        },
    })
end
function DialogDeep.Alert(title, content)
    return ThorUI:Popup({
        Title = title or 'Info',
        Content = content or '',
        Buttons = { { Title = 'OK', Variant = 'Primary' } },
    })
end
function DialogDeep.Choice(title, content, choices, onPick)
    local buttons = {}
    for _, choice in ipairs(choices or {}) do
        table.insert(buttons, {
            Title = choice,
            Callback = function()
                if onPick then
                    onPick(choice)
                end
            end,
        })
    end
    return ThorUI:Popup({ Title = title, Content = content, Buttons = buttons })
end
function DialogDeep.DeleteConfirm(name, onDelete)
    return DialogDeep.Confirm('Hapus ' .. name .. '?', 'Tindakan ini tidak bisa dibatalkan.', onDelete)
end
function DialogDeep.UpdateAvailable(version, onUpdate)
    return DialogDeep.Confirm('Update tersedia', 'Versi ' .. version .. ' sudah rilis.', onUpdate)
end
function DialogDeep.KeyExpired(onRenew)
    return DialogDeep.Confirm('Key kedaluwarsa', 'Perpanjang key untuk lanjut.', onRenew)
end
function DialogDeep.InputPrompt(title, placeholder, onSubmit)
    return ThorUI:Popup({
        Title = title,
        Content = placeholder or 'Masukkan nilai',
        Buttons = {
            { Title = 'Kirim', Variant = 'Primary', Callback = onSubmit },
            { Title = 'Batal', Variant = 'Secondary' },
        },
    })
end
-- Media dalam ThorHub
local MediaDeep = {}
ThorUI.MediaDeep = MediaDeep
function MediaDeep.ImageCard(parent, image, title, height)
    local card = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, height or 140),
        Parent = parent,
    })
    Creator.Corner(card, 12)
    Creator.Stroke(card, Theme.Stroke, 0.35, 1)
    local img = Creator.New('ImageLabel', {
        BackgroundTransparency = 1,
        Image = image,
        ScaleType = Enum.ScaleType.Crop,
        Size = UDim2.new(1, 0, 1, -34),
        Parent = card,
    })
    Creator.Corner(img, 12)
    local lbl = label(title or '', 14, Theme.Text, true)
    lbl.Position = UDim2.new(0, 12, 1, -30)
    lbl.Size = UDim2.new(1, -24, 0, 24)
    lbl.Parent = card
    return card
end
function MediaDeep.Avatar(parent, userId, size)
    local img = Creator.New('ImageLabel', {
        BackgroundColor3 = Theme.CardHover,
        Image = 'rbxasset://type=AvatarHeadShot&id=' .. userId .. '&w=150&h=150',
        Size = UDim2.new(0, size or 48, 0, size or 48),
        Parent = parent,
    })
    Creator.Corner(img, (size or 48) / 2)
    Creator.Stroke(img, Theme.Accent, 0.25, 1)
    return img
end
function MediaDeep.Thumbnail(parent, assetId, height)
    return MediaDeep.ImageCard(parent, 'rbxassetid://' .. assetId, '', height or 120)
end
function MediaDeep.Gallery(parent, images, columns)
    columns = columns or 2
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.Grid(holder, UDim2.new(1 / columns, -8, 0, 110), 8)
    for _, image in ipairs(images or {}) do
        MediaDeep.ImageCard(holder, image, '', 110)
    end
    return holder
end
function MediaDeep.AspectHeight(width, ratio)
    return math.floor(width / (ratio or 16 / 9))
end
function MediaDeep.FitSize(imageSize, maxSize)
    local scale = math.min(maxSize.X / imageSize.X, maxSize.Y / imageSize.Y, 1)
    return Vector2.new(math.floor(imageSize.X * scale), math.floor(imageSize.Y * scale))
end
-- Creator dalam ThorHub
local CreatorDeep = {}
ThorUI.CreatorDeep = CreatorDeep
function CreatorDeep.Card(parent, height)
    local card = Creator.New('Frame', {
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, height or 56),
        Parent = parent,
    })
    Creator.Corner(card, 12)
    Creator.Stroke(card, Theme.Stroke, 0.35, 1)
    Creator.Padding(card, 12, 12, 10, 10)
    return card
end
function CreatorDeep.PrimaryButton(parent, text, callback)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = Theme.Accent,
        Text = text,
        TextSize = 14,
        Font = FONT_BOLD,
        TextColor3 = Color3.fromRGB(10, 10, 5),
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 38),
        Parent = parent,
    })
    Creator.Corner(btn, 10)
    btn.MouseButton1Click:Connect(function()
        safeCallback(callback)
    end)
    return btn
end
function CreatorDeep.GhostButton(parent, text, callback)
    local btn = CreatorDeep.PrimaryButton(parent, text, callback)
    btn.BackgroundColor3 = Theme.CardHover
    btn.TextColor3 = Theme.Text
    Creator.Stroke(btn, Theme.Stroke, 0.3, 1)
    return btn
end
function CreatorDeep.Divider(parent)
    local line = Creator.New('Frame', {
        BackgroundColor3 = Theme.Stroke,
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 1),
        Parent = parent,
    })
    return line
end
function CreatorDeep.Spacer(parent, height)
    return Creator.New('Frame', {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, height or 8),
        Parent = parent,
    })
end
function CreatorDeep.Badge(parent, text)
    return Components.Tag(parent, text, Theme.Accent)
end
-- Bentuk dalam ThorHub
local ShapeDeep = {}
ThorUI.ShapeDeep = ShapeDeep
function ShapeDeep.HoverScale(frame, amount)
    local scale = frame:FindFirstChildOfClass('UIScale')
    if not scale then
        scale = Creator.New('UIScale', { Scale = 1, Parent = frame })
    end
    frame.MouseEnter:Connect(function()
        Creator.Tween(scale, 0.18, { Scale = amount or 1.03 })
    end)
    frame.MouseLeave:Connect(function()
        Creator.Tween(scale, 0.18, { Scale = 1 })
    end)
    return scale
end
function ShapeDeep.PressScale(frame)
    local scale = frame:FindFirstChildOfClass('UIScale')
    if not scale then
        scale = Creator.New('UIScale', { Scale = 1, Parent = frame })
    end
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            Creator.Tween(scale, 0.1, { Scale = 0.97 })
        end
    end)
    frame.InputEnded:Connect(function()
        Creator.Tween(scale, 0.12, { Scale = 1 })
    end)
    return scale
end
function ShapeDeep.GlowStroke(frame, color)
    local stroke = Creator.Stroke(frame, color or Theme.Accent, 0.35, 1)
    frame.MouseEnter:Connect(function()
        Creator.Tween(stroke, 0.2, { Transparency = 0.05, Thickness = 2 })
    end)
    frame.MouseLeave:Connect(function()
        Creator.Tween(stroke, 0.2, { Transparency = 0.35, Thickness = 1 })
    end)
    return stroke
end
function ShapeDeep.Pulse(frame, duration)
    local scale = frame:FindFirstChildOfClass('UIScale')
    if not scale then
        scale = Creator.New('UIScale', { Scale = 1, Parent = frame })
    end
    local running = true
    task.spawn(function()
        while running and frame.Parent do
            Creator.Tween(scale, duration or 0.6, { Scale = 1.05 })
            task.wait(duration or 0.6)
            Creator.Tween(scale, duration or 0.6, { Scale = 1 })
            task.wait(duration or 0.6)
        end
    end)
    return function()
        running = false
    end
end
function ShapeDeep.Float(frame, distance, duration)
    local base = frame.Position
    local running = true
    task.spawn(function()
        while running and frame.Parent do
            Creator.Tween(frame, duration or 1.2, { Position = base + UDim2.new(0, 0, 0, -(distance or 6)) })
            task.wait(duration or 1.2)
            Creator.Tween(frame, duration or 1.2, { Position = base })
            task.wait(duration or 1.2)
        end
    end)
    return function()
        running = false
    end
end
-- Sorot kode dalam ThorHub
local HighlightDeep = {}
ThorUI.HighlightDeep = HighlightDeep
local luaKeywords = {
    ['function'] = true,
    ['end'] = true,
    ['if'] = true,
    ['then'] = true,
    ['else'] = true,
    ['elseif'] = true,
    ['for'] = true,
    ['while'] = true,
    ['do'] = true,
    ['return'] = true,
    ['break'] = true,
    ['repeat'] = true,
    ['until'] = true,
    ['in'] = true,
    ['and'] = true,
    ['or'] = true,
    ['not'] = true,
    ['nil'] = true,
    ['true'] = true,
    ['false'] = true,
}
function HighlightDeep.IsKeyword(word)
    return luaKeywords[word] == true or word == 'local'
end
function HighlightDeep.Escape(text)
    text = string.gsub(text, '&', '&amp;')
    text = string.gsub(text, '<', '&lt;')
    text = string.gsub(text, '>', '&gt;')
    return text
end
function HighlightDeep.Line(line)
    local comment = string.find(line, '--', 1, true)
    local code = line
    local tail = ''
    if comment then
        code = string.sub(line, 1, comment - 1)
        tail = '<font color="#8A8A7A">' .. HighlightDeep.Escape(string.sub(line, comment)) .. '</font>'
    end
    local out = string.gsub(HighlightDeep.Escape(code), '([%a_][%w_]*)', function(word)
        if HighlightDeep.IsKeyword(word) then
            return '<font color="#FFD700"><b>' .. word .. '</b></font>'
        end
        return word
    end)
    return out .. tail
end
function HighlightDeep.Code(source)
    local lines = {}
    for line in string.gmatch(source .. '\n', '(.-)\n') do
        table.insert(lines, HighlightDeep.Line(line))
    end
    return table.concat(lines, '\n')
end
function HighlightDeep.WithLineNumbers(source)
    local lines = {}
    local number = 1
    for line in string.gmatch(source .. '\n', '(.-)\n') do
        table.insert(lines, '<font color="#777777">' .. number .. '</font>  ' .. HighlightDeep.Line(line))
        number = number + 1
    end
    return table.concat(lines, '\n')
end
function HighlightDeep.CountLines(source)
    local count = 0
    for _ in string.gmatch(source .. '\n', '(.-)\n') do
        count = count + 1
    end
    return count
end
-- Acrylic dalam ThorHub
local AcrylicDeep = {}
ThorUI.AcrylicDeep = AcrylicDeep
function AcrylicDeep.Frosted(frame, transparency)
    frame.BackgroundColor3 = Theme.Panel
    frame.BackgroundTransparency = transparency or 0.18
    Creator.Corner(frame, 14)
    Creator.Stroke(frame, Theme.Stroke, 0.45, 1)
    Layout.Gradient(frame, { Theme.Panel, Theme.Card }, 45)
    return frame
end
function AcrylicDeep.SetBlur(size)
    if ThorUI.Acrylic and ThorUI.Acrylic.Enable then
        ThorUI.Acrylic.Enable(size)
        return true
    end
    return false
end
function AcrylicDeep.Toggle()
    if ThorUI.ToggleAcrylic then
        return ThorUI:ToggleAcrylic()
    end
    return false
end
function AcrylicDeep.ApplyTo(frames, transparency)
    for _, frame in ipairs(frames or {}) do
        AcrylicDeep.Frosted(frame, transparency)
    end
    return frames
end
-- Icon dalam ThorHub
local IconDeep = {}
ThorUI.IconDeep = IconDeep
function IconDeep.Label(parent, name, size, color)
    local lbl = label(resolveIcon(name), size or 18, color or Theme.Accent, true, Enum.TextXAlignment.Center)
    lbl.Size = UDim2.new(0, (size or 18) + 8, 0, (size or 18) + 8)
    lbl.Parent = parent
    return lbl
end
function IconDeep.Button(parent, name, callback)
    local btn = Creator.New('TextButton', {
        BackgroundColor3 = Theme.CardHover,
        Text = resolveIcon(name),
        TextSize = 17,
        Font = FONT_BOLD,
        TextColor3 = Theme.Accent,
        AutoButtonColor = false,
        Size = UDim2.new(0, 36, 0, 36),
        Parent = parent,
    })
    Creator.Corner(btn, 10)
    Creator.Stroke(btn, Theme.Stroke, 0.3, 1)
    btn.MouseButton1Click:Connect(function()
        safeCallback(callback)
    end)
    return btn
end
function IconDeep.WithText(parent, name, text)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Parent = parent,
    })
    Layout.List(holder, 8, Enum.FillDirection.Horizontal)
    IconDeep.Label(holder, name, 16)
    local lbl = label(text, 14, Theme.Text, false)
    lbl.AutomaticSize = Enum.AutomaticSize.XY
    lbl.Parent = holder
    return holder
end
function IconDeep.Names()
    local names = {}
    if ThorUI.Icons then
        for name in pairs(ThorUI.Icons) do
            table.insert(names, name)
        end
    end
    table.sort(names)
    return names
end
-- Tema dalam ThorHub
local ThemeDeep = {}
ThorUI.ThemeDeep = ThemeDeep
function ThemeDeep.List()
    local names = {}
    for name in pairs(ThorUI.Themes or {}) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end
function ThemeDeep.Random()
    local names = ThemeDeep.List()
    if #names == 0 then
        return nil
    end
    return names[math.random(1, #names)]
end
function ThemeDeep.Preview(parent, name)
    local theme = ThorUI.Themes[name]
    if not theme then
        return nil
    end
    local card = CreatorDeep.Card(parent, 64)
    local title = label(name, 15, theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 22)
    title.Parent = card
    local swatches = Creator.New('Frame', {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 28),
        Size = UDim2.new(1, 0, 0, 22),
        Parent = card,
    })
    Layout.List(swatches, 6, Enum.FillDirection.Horizontal)
    for _, key in ipairs({ 'Accent', 'Panel', 'Card', 'Text', 'Danger' }) do
        if theme[key] then
            local dot = Creator.New('Frame', {
                BackgroundColor3 = theme[key],
                Size = UDim2.new(0, 22, 0, 22),
                Parent = swatches,
            })
            Creator.Corner(dot, 11)
        end
    end
    return card
end
function ThemeDeep.AccentGradient(frame)
    return Layout.Gradient(frame, { Theme.Accent, Theme.Accent2 or Theme.Accent }, 30)
end
-- Bahasa dalam ThorHub
local LocaleDeep = {}
ThorUI.LocaleDeep = LocaleDeep
function LocaleDeep.Format(template, values)
    return string.gsub(template, '{(%w+)}', function(key)
        local value = values and values[key]
        return value ~= nil and tostring(value) or '{' .. key .. '}'
    end)
end
function LocaleDeep.Plural(count, singular, plural)
    if count == 1 then
        return count .. ' ' .. singular
    end
    return count .. ' ' .. (plural or singular)
end
function LocaleDeep.RelativeTime(timestamp)
    local diff = os.time() - timestamp
    if diff < 60 then
        return 'baru saja'
    end
    if diff < 3600 then
        return math.floor(diff / 60) .. ' menit lalu'
    end
    if diff < 86400 then
        return math.floor(diff / 3600) .. ' jam lalu'
    end
    return math.floor(diff / 86400) .. ' hari lalu'
end
function LocaleDeep.Currency(amount)
    return 'Rp' .. Utils.FormatNumber(amount)
end
function LocaleDeep.PercentText(value)
    return math.floor(value * 100 + 0.5) .. '%'
end
function LocaleDeep.Duration(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor(seconds % 3600 / 60)
    local secs = math.floor(seconds % 60)
    if hours > 0 then
        return hours .. 'j ' .. minutes .. 'm'
    end
    if minutes > 0 then
        return minutes .. 'm ' .. secs .. 'd'
    end
    return secs .. 'd'
end
-- Service dalam ThorHub
local ServiceDeep = {}
ThorUI.ServiceDeep = ServiceDeep
function ServiceDeep.Get(url)
    local ok, result = pcall(function()
        return game:HttpGet(url)
    end)
    if ok then
        return result
    end
    return nil
end
function ServiceDeep.GetJson(url)
    local raw = ServiceDeep.Get(url)
    if not raw then
        return nil
    end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if ok then
        return data
    end
    return nil
end
function ServiceDeep.CopyLink(url)
    if setclipboard then
        pcall(setclipboard, url)
        return true
    end
    return false
end
function ServiceDeep.Ping(url)
    local started = os.clock()
    local result = ServiceDeep.Get(url)
    return result ~= nil, math.floor((os.clock() - started) * 1000)
end
function ServiceDeep.CheckVersion(url, current)
    local data = ServiceDeep.GetJson(url)
    if not data or not data.Version then
        return false, current
    end
    return data.Version ~= current, data.Version
end
function ServiceDeep.BuildUrl(base, params)
    local parts = {}
    for key, value in pairs(params or {}) do
        table.insert(parts, HttpService:UrlEncode(key) .. '=' .. HttpService:UrlEncode(tostring(value)))
    end
    if #parts == 0 then
        return base
    end
    return base .. '?' .. table.concat(parts, '&')
end
-- Utils dalam ThorHub
local UtilsDeep = {}
ThorUI.UtilsDeep = UtilsDeep
function UtilsDeep.IsEmpty(value)
    if value == nil then
        return true
    end
    if type(value) == 'string' then
        return Utils.Trim(value) == ''
    end
    if type(value) == 'table' then
        return next(value) == nil
    end
    return false
end
function UtilsDeep.Default(value, fallback)
    if UtilsDeep.IsEmpty(value) then
        return fallback
    end
    return value
end
function UtilsDeep.Contains(list, value)
    for _, item in ipairs(list or {}) do
        if item == value then
            return true
        end
    end
    return false
end
function UtilsDeep.Unique(list)
    local seen, out = {}, {}
    for _, item in ipairs(list or {}) do
        if not seen[item] then
            seen[item] = true
            table.insert(out, item)
        end
    end
    return out
end
function UtilsDeep.Map(list, fn)
    local out = {}
    for i, item in ipairs(list or {}) do
        out[i] = fn(item, i)
    end
    return out
end
function UtilsDeep.Filter(list, fn)
    local out = {}
    for i, item in ipairs(list or {}) do
        if fn(item, i) then
            table.insert(out, item)
        end
    end
    return out
end
function UtilsDeep.Sum(list)
    local total = 0
    for _, item in ipairs(list or {}) do
        total = total + item
    end
    return total
end
function UtilsDeep.Average(list)
    if not list or #list == 0 then
        return 0
    end
    return UtilsDeep.Sum(list) / #list
end
function UtilsDeep.Chunk(list, size)
    local out, current = {}, {}
    for _, item in ipairs(list or {}) do
        table.insert(current, item)
        if #current >= size then
            table.insert(out, current)
            current = {}
        end
    end
    if #current > 0 then
        table.insert(out, current)
    end
    return out
end
function UtilsDeep.Shuffle(list)
    local out = {}
    for _, item in ipairs(list or {}) do
        table.insert(out, item)
    end
    for i = #out, 2, -1 do
        local j = math.random(1, i)
        out[i], out[j] = out[j], out[i]
    end
    return out
end
function UtilsDeep.Retry(fn, attempts, waitTime)
    local lastError
    for _ = 1, attempts or 3 do
        local ok, result = pcall(fn)
        if ok then
            return result
        end
        lastError = result
        task.wait(waitTime or 0.5)
    end
    return nil, lastError
end
function UtilsDeep.FormatBytes(bytes)
    local units = { 'B', 'KB', 'MB', 'GB' }
    local unit = 1
    while bytes >= 1024 and unit < #units do
        bytes = bytes / 1024
        unit = unit + 1
    end
    return string.format('%.1f %s', bytes, units[unit])
end
-- Animasi dalam ThorHub
local AnimDeep = {}
ThorUI.AnimDeep = AnimDeep
function AnimDeep.Bounce(frame, height, duration)
    local base = frame.Position
    Creator.Tween(frame, duration or 0.25, { Position = base - UDim2.new(0, 0, 0, height or 12) })
    task.delay(duration or 0.25, function()
        Creator.Tween(frame, duration or 0.25, { Position = base })
    end)
end
function AnimDeep.Shake(frame, strength, duration)
    local base = frame.Position
    local steps = 6
    task.spawn(function()
        for i = 1, steps do
            local offset = (i % 2 == 0 and 1 or -1) * (strength or 6) * (1 - i / steps)
            Creator.Tween(frame, (duration or 0.3) / steps, { Position = base + UDim2.new(0, offset, 0, 0) })
            task.wait((duration or 0.3) / steps)
        end
        frame.Position = base
    end)
end
function AnimDeep.Typewriter(textLabel, text, speed)
    task.spawn(function()
        for i = 1, #text do
            textLabel.Text = string.sub(text, 1, i)
            task.wait(speed or 0.03)
        end
    end)
end
function AnimDeep.CountUp(textLabel, fromValue, toValue, duration, suffix)
    task.spawn(function()
        local started = os.clock()
        while true do
            local t = math.clamp((os.clock() - started) / (duration or 1), 0, 1)
            local value = math.floor(Utils.Lerp(fromValue, toValue, t))
            textLabel.Text = Utils.FormatNumber(value) .. (suffix or '')
            if t >= 1 then
                break
            end
            task.wait()
        end
    end)
end
function AnimDeep.FadeGroup(frames, transparency, duration)
    for _, frame in ipairs(frames or {}) do
        Creator.Tween(frame, duration or 0.25, { BackgroundTransparency = transparency })
    end
end
function AnimDeep.SlideGroup(frames, offset, duration)
    for i, frame in ipairs(frames or {}) do
        task.delay((i - 1) * 0.05, function()
            Animations.SlideIn(frame, offset or 30, duration or 0.3)
        end)
    end
end
function AnimDeep.Spin(frame, duration)
    local running = true
    task.spawn(function()
        while running and frame.Parent do
            Creator.Tween(frame, duration or 1, { Rotation = frame.Rotation + 360 })
            task.wait(duration or 1)
        end
    end)
    return function()
        running = false
    end
end
function AnimDeep.Blink(frame, interval)
    local running = true
    task.spawn(function()
        while running and frame.Parent do
            frame.Visible = not frame.Visible
            task.wait(interval or 0.5)
        end
        frame.Visible = true
    end)
    return function()
        running = false
    end
end
-- Toggle dan keybind dalam ThorHub
local ToggleDeep = {}
ThorUI.ToggleDeep = ToggleDeep
function ToggleDeep.LabelText(value)
    return value and 'ON' or 'OFF'
end
function ToggleDeep.StateColor(value)
    return value and Theme.Accent or Theme.Muted
end
function ToggleDeep.InvertAll(toggles)
    for _, toggle in ipairs(toggles or {}) do
        if toggle.SetValue then
            toggle:SetValue(not toggle.Value)
        end
    end
end
function ToggleDeep.AllOn(toggles)
    for _, toggle in ipairs(toggles or {}) do
        if not toggle.Value then
            return false
        end
    end
    return true
end
function ToggleDeep.CountOn(toggles)
    local count = 0
    for _, toggle in ipairs(toggles or {}) do
        if toggle.Value then
            count = count + 1
        end
    end
    return count
end
local KeybindDeep = {}
ThorUI.KeybindDeep = KeybindDeep
function KeybindDeep.DisplayName(keyCode)
    if not keyCode then
        return 'None'
    end
    return tostring(keyCode):gsub('Enum.KeyCode.', '')
end
function KeybindDeep.IsModifier(keyCode)
    local name = KeybindDeep.DisplayName(keyCode)
    return name == 'LeftShift'
        or name == 'RightShift'
        or name == 'LeftControl'
        or name == 'RightControl'
        or name == 'LeftAlt'
        or name == 'RightAlt'
end
function KeybindDeep.ComboText(keys)
    local parts = {}
    for _, key in ipairs(keys or {}) do
        table.insert(parts, KeybindDeep.DisplayName(key))
    end
    return table.concat(parts, ' + ')
end
function KeybindDeep.FindConflicts(bindings)
    local seen, conflicts = {}, {}
    for name, key in pairs(bindings or {}) do
        local keyName = KeybindDeep.DisplayName(key)
        if seen[keyName] then
            table.insert(conflicts, { Key = keyName, First = seen[keyName], Second = name })
        else
            seen[keyName] = name
        end
    end
    return conflicts
end
-- Jendela dan tata letak dalam ThorHub
local WindowLayout = {}
ThorUI.WindowLayout = WindowLayout
function WindowLayout.ResponsiveSize(viewport, preferred)
    local width = math.min(preferred.X, viewport.X - 24)
    local height = math.min(preferred.Y, viewport.Y - 24)
    if viewport.X < 700 then
        width = viewport.X - 16
    end
    return Vector2.new(math.max(width, 300), math.max(height, 240))
end
function WindowLayout.SidebarVisible(viewport)
    return viewport.X >= 720
end
function WindowLayout.ContentWidth(windowWidth, sidebarWidth, viewport)
    if not WindowLayout.SidebarVisible(viewport) then
        return windowWidth - 24
    end
    return windowWidth - sidebarWidth - 24
end
function WindowLayout.ColumnsForWidth(width, minCard)
    return math.max(math.floor(width / (minCard or 180)), 1)
end
function WindowLayout.GridCell(width, columns, gap)
    gap = gap or 8
    return math.floor((width - gap * (columns - 1)) / columns)
end
function WindowLayout.StackHeight(heights, gap)
    local total = 0
    for _, height in ipairs(heights or {}) do
        total = total + height
    end
    if #heights > 1 then
        total = total + gap * (#heights - 1)
    end
    return total
end
function WindowLayout.ScrollCanvas(contentHeight, viewportHeight)
    return UDim2.new(0, 0, 0, math.max(contentHeight, viewportHeight))
end
function WindowLayout.NeedsScroll(contentHeight, viewportHeight)
    return contentHeight > viewportHeight
end
-- Profil dan status dalam ThorHub
local StatusDeep = {}
ThorUI.StatusDeep = StatusDeep
function StatusDeep.PingText(ping)
    if ping < 60 then
        return ping .. ' ms (bagus)'
    end
    if ping < 150 then
        return ping .. ' ms (cukup)'
    end
    return ping .. ' ms (lambat)'
end
function StatusDeep.FpsText(fps)
    if fps >= 55 then
        return fps .. ' FPS (lancar)'
    end
    if fps >= 30 then
        return fps .. ' FPS (cukup)'
    end
    return fps .. ' FPS (berat)'
end
function StatusDeep.UptimeText(startedAt)
    return LocaleDeep.Duration(os.time() - startedAt)
end
function StatusDeep.SessionInfo()
    return {
        Player = LocalPlayer and LocalPlayer.Name or 'Unknown',
        PlaceId = game.PlaceId,
        JobId = game.JobId,
        Version = ThorUI.Version,
    }
end
function StatusDeep.SummaryLine()
    local info = StatusDeep.SessionInfo()
    return info.Player .. ' | ThorUI ' .. info.Version .. ' | ' .. Clock.Now()
end
-- Bantuan debug ThorHub
local DebugDeep = {}
ThorUI.DebugDeep = DebugDeep
function DebugDeep.Dump(value, depth)
    depth = depth or 0
    if type(value) ~= 'table' then
        return tostring(value)
    end
    if depth > 3 then
        return '{...}'
    end
    local parts = {}
    for k, v in pairs(value) do
        table.insert(parts, tostring(k) .. '=' .. DebugDeep.Dump(v, depth + 1))
    end
    return '{' .. table.concat(parts, ', ') .. '}'
end
function DebugDeep.Log(tag, message)
    print('[ThorUI][' .. tag .. '] ' .. tostring(message))
end
function DebugDeep.Warn(tag, message)
    warn('[ThorUI][' .. tag .. '] ' .. tostring(message))
end
function DebugDeep.TimeIt(name, fn)
    local started = os.clock()
    local result = fn()
    DebugDeep.Log(name, math.floor((os.clock() - started) * 1000) .. ' ms')
    return result
end
function DebugDeep.Assert(condition, message)
    if not condition then
        error('[ThorUI] ' .. (message or 'assert gagal'))
    end
    return true
end
-- Galeri tema dan pintasan ThorHub
local ShortcutDeep = {}
ThorUI.ShortcutDeep = ShortcutDeep
function ShortcutDeep.Register(map, key, action)
    map[key] = action
    return map
end
function ShortcutDeep.Run(map, key)
    local action = map and map[key]
    if action then
        task.spawn(action)
        return true
    end
    return false
end
function ShortcutDeep.List(map)
    local keys = {}
    for key in pairs(map or {}) do
        table.insert(keys, KeybindDeep.DisplayName(key))
    end
    table.sort(keys)
    return keys
end
function ShortcutDeep.Defaults(window)
    return {
        [Enum.KeyCode.RightShift] = function()
            if window.Toggle then
                window:Toggle()
            end
        end,
        [Enum.KeyCode.K] = function()
            if window.OpenSearch then
                window:OpenSearch()
            end
        end,
    }
end
local GalleryDeep = {}
ThorUI.GalleryDeep = GalleryDeep
function GalleryDeep.ThemeGrid(parent, onPick)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.Grid(holder, UDim2.new(0.5, -6, 0, 72), 8)
    for _, name in ipairs(ThemeDeep.List()) do
        local card = ThemeDeep.Preview(holder, name)
        if card then
            local btn = Creator.New('TextButton', {
                BackgroundTransparency = 1,
                Text = '',
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 5,
                Parent = card,
            })
            btn.MouseButton1Click:Connect(function()
                if onPick then
                    onPick(name)
                end
            end)
        end
    end
    return holder
end
function GalleryDeep.IconGrid(parent, onPick)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = parent,
    })
    Layout.Grid(holder, UDim2.new(0, 44, 0, 44), 6)
    for _, name in ipairs(IconDeep.Names()) do
        IconDeep.Button(holder, name, function()
            if onPick then
                onPick(name)
            end
        end)
    end
    return holder
end
function GalleryDeep.ColorRow(parent, colors, onPick)
    local holder = Creator.New('Frame', {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Parent = parent,
    })
    Layout.List(holder, 6, Enum.FillDirection.Horizontal)
    for _, color in ipairs(colors or ColorDeep.Rainbow(8)) do
        local dot = Creator.New('TextButton', {
            BackgroundColor3 = color,
            Text = '',
            AutoButtonColor = false,
            Size = UDim2.new(0, 28, 0, 28),
            Parent = holder,
        })
        Creator.Corner(dot, 14)
        Creator.Stroke(dot, Theme.Stroke, 0.3, 1)
        dot.MouseButton1Click:Connect(function()
            if onPick then
                onPick(color)
            end
        end)
    end
    return holder
end
-- Tabel ThorHub, gaya ThorHub hitam emas
local TableUI = {}
ThorUI.TableUI = TableUI
TableUI.Defaults = { Title = 'Tabel ThorHub', Height = 220, Radius = 14, Padding = 12 }
function TableUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(TableUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function TableUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function TableUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function TableUI.Count(items)
    return #(items or {})
end
function TableUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if TableUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function TableUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(TableUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function TableUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return TableUI.ItemTitle(a) > TableUI.ItemTitle(b)
        end
        return TableUI.ItemTitle(a) < TableUI.ItemTitle(b)
    end)
    return out
end
function TableUI.Summary(items)
    return TableUI.Count(items) .. ' item'
end
function TableUI.Create(parent, opts)
    opts = TableUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorTableUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = TableUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(TableUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function TableUI.ColumnWidth(total, columns, gap)
    local count = math.max(columns or 1, 1)
    return math.floor((total - (gap or 8) * (count - 1)) / count)
end
function TableUI.RowHeight(rows, total, header)
    return math.max(math.floor((total - (header or 36)) / math.max(rows or 1, 1)), 24)
end
function TableUI.SortRows(rows, key, descending)
    local out = Utils.TableCopy(rows or {})
    table.sort(out, function(a, b)
        if descending then
            return tostring(a[key]) > tostring(b[key])
        end
        return tostring(a[key]) < tostring(b[key])
    end)
    return out
end

-- Daftar ThorHub, gaya ThorHub hitam emas
local ListUI = {}
ThorUI.ListUI = ListUI
ListUI.Defaults = { Title = 'Daftar ThorHub', Height = 200, Radius = 14, Padding = 12 }
function ListUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(ListUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function ListUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function ListUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function ListUI.Count(items)
    return #(items or {})
end
function ListUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if ListUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function ListUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(ListUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function ListUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return ListUI.ItemTitle(a) > ListUI.ItemTitle(b)
        end
        return ListUI.ItemTitle(a) < ListUI.ItemTitle(b)
    end)
    return out
end
function ListUI.Summary(items)
    return ListUI.Count(items) .. ' item'
end
function ListUI.Create(parent, opts)
    opts = ListUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorListUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = ListUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(ListUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Kartu ThorHub, gaya ThorHub hitam emas
local CardUI = {}
ThorUI.CardUI = CardUI
CardUI.Defaults = { Title = 'Kartu ThorHub', Height = 160, Radius = 14, Padding = 12 }
function CardUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(CardUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function CardUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function CardUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function CardUI.Count(items)
    return #(items or {})
end
function CardUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if CardUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function CardUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(CardUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function CardUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return CardUI.ItemTitle(a) > CardUI.ItemTitle(b)
        end
        return CardUI.ItemTitle(a) < CardUI.ItemTitle(b)
    end)
    return out
end
function CardUI.Summary(items)
    return CardUI.Count(items) .. ' item'
end
function CardUI.Create(parent, opts)
    opts = CardUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorCardUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = CardUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(CardUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Formulir ThorHub, gaya ThorHub hitam emas
local FormUI = {}
ThorUI.FormUI = FormUI
FormUI.Defaults = { Title = 'Formulir ThorHub', Height = 240, Radius = 14, Padding = 12 }
function FormUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(FormUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function FormUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function FormUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function FormUI.Count(items)
    return #(items or {})
end
function FormUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if FormUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function FormUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(FormUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function FormUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return FormUI.ItemTitle(a) > FormUI.ItemTitle(b)
        end
        return FormUI.ItemTitle(a) < FormUI.ItemTitle(b)
    end)
    return out
end
function FormUI.Summary(items)
    return FormUI.Count(items) .. ' item'
end
function FormUI.Create(parent, opts)
    opts = FormUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorFormUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = FormUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(FormUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function FormUI.ValidateAll(fields, values)
    local errors = {}
    for _, field in ipairs(fields or {}) do
        local value = values and values[field.Name]
        if field.Required and (value == nil or value == '') then
            errors[field.Name] = field.Title .. ' wajib diisi'
        end
    end
    return next(errors) == nil, errors
end

-- Grafik ThorHub, gaya ThorHub hitam emas
local ChartUI = {}
ThorUI.ChartUI = ChartUI
ChartUI.Defaults = { Title = 'Grafik ThorHub', Height = 200, Radius = 14, Padding = 12 }
function ChartUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(ChartUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function ChartUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function ChartUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function ChartUI.Count(items)
    return #(items or {})
end
function ChartUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if ChartUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function ChartUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(ChartUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function ChartUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return ChartUI.ItemTitle(a) > ChartUI.ItemTitle(b)
        end
        return ChartUI.ItemTitle(a) < ChartUI.ItemTitle(b)
    end)
    return out
end
function ChartUI.Summary(items)
    return ChartUI.Count(items) .. ' item'
end
function ChartUI.Create(parent, opts)
    opts = ChartUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorChartUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = ChartUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(ChartUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function ChartUI.MaxValue(values)
    local best = 0
    for _, value in ipairs(values or {}) do
        best = math.max(best, value)
    end
    return best
end
function ChartUI.BarHeight(value, maxValue, height)
    if not maxValue or maxValue <= 0 then
        return 2
    end
    return math.max(math.floor(value / maxValue * height), 2)
end
function ChartUI.Average(values)
    if not values or #values == 0 then
        return 0
    end
    local total = 0
    for _, value in ipairs(values) do
        total = total + value
    end
    return total / #values
end

-- Kalender ThorHub, gaya ThorHub hitam emas
local CalendarUI = {}
ThorUI.CalendarUI = CalendarUI
CalendarUI.Defaults = { Title = 'Kalender ThorHub', Height = 260, Radius = 14, Padding = 12 }
function CalendarUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(CalendarUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function CalendarUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function CalendarUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function CalendarUI.Count(items)
    return #(items or {})
end
function CalendarUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if CalendarUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function CalendarUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(CalendarUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function CalendarUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return CalendarUI.ItemTitle(a) > CalendarUI.ItemTitle(b)
        end
        return CalendarUI.ItemTitle(a) < CalendarUI.ItemTitle(b)
    end)
    return out
end
function CalendarUI.Summary(items)
    return CalendarUI.Count(items) .. ' item'
end
function CalendarUI.Create(parent, opts)
    opts = CalendarUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorCalendarUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = CalendarUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(CalendarUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function CalendarUI.DaysInMonth(month, year)
    local days = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }
    if month == 2 and year % 4 == 0 and (year % 100 ~= 0 or year % 400 == 0) then
        return 29
    end
    return days[month] or 30
end
function CalendarUI.IsToday(day, month, year)
    local now = os.date('*t')
    return now.day == day and now.month == month and now.year == year
end

-- Grup Avatar ThorHub, gaya ThorHub hitam emas
local AvatarGroup = {}
ThorUI.AvatarGroup = AvatarGroup
AvatarGroup.Defaults = { Title = 'Grup Avatar ThorHub', Height = 90, Radius = 14, Padding = 12 }
function AvatarGroup.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(AvatarGroup.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function AvatarGroup.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function AvatarGroup.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function AvatarGroup.Count(items)
    return #(items or {})
end
function AvatarGroup.Find(items, title)
    for index, item in ipairs(items or {}) do
        if AvatarGroup.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function AvatarGroup.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(AvatarGroup.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function AvatarGroup.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return AvatarGroup.ItemTitle(a) > AvatarGroup.ItemTitle(b)
        end
        return AvatarGroup.ItemTitle(a) < AvatarGroup.ItemTitle(b)
    end)
    return out
end
function AvatarGroup.Summary(items)
    return AvatarGroup.Count(items) .. ' item'
end
function AvatarGroup.Create(parent, opts)
    opts = AvatarGroup.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorAvatarGroup',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = AvatarGroup.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(AvatarGroup.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Breadcrumb ThorHub, gaya ThorHub hitam emas
local BreadcrumbUI = {}
ThorUI.BreadcrumbUI = BreadcrumbUI
BreadcrumbUI.Defaults = { Title = 'Breadcrumb ThorHub', Height = 60, Radius = 14, Padding = 12 }
function BreadcrumbUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(BreadcrumbUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function BreadcrumbUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function BreadcrumbUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function BreadcrumbUI.Count(items)
    return #(items or {})
end
function BreadcrumbUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if BreadcrumbUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function BreadcrumbUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(BreadcrumbUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function BreadcrumbUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return BreadcrumbUI.ItemTitle(a) > BreadcrumbUI.ItemTitle(b)
        end
        return BreadcrumbUI.ItemTitle(a) < BreadcrumbUI.ItemTitle(b)
    end)
    return out
end
function BreadcrumbUI.Summary(items)
    return BreadcrumbUI.Count(items) .. ' item'
end
function BreadcrumbUI.Create(parent, opts)
    opts = BreadcrumbUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorBreadcrumbUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = BreadcrumbUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(BreadcrumbUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Halaman ThorHub, gaya ThorHub hitam emas
local Pagination = {}
ThorUI.Pagination = Pagination
Pagination.Defaults = { Title = 'Halaman ThorHub', Height = 60, Radius = 14, Padding = 12 }
function Pagination.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Pagination.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Pagination.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Pagination.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Pagination.Count(items)
    return #(items or {})
end
function Pagination.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Pagination.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Pagination.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Pagination.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Pagination.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Pagination.ItemTitle(a) > Pagination.ItemTitle(b)
        end
        return Pagination.ItemTitle(a) < Pagination.ItemTitle(b)
    end)
    return out
end
function Pagination.Summary(items)
    return Pagination.Count(items) .. ' item'
end
function Pagination.Create(parent, opts)
    opts = Pagination.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorPagination',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Pagination.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Pagination.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Pagination.PageCount(total, perPage)
    return math.max(math.ceil((total or 0) / math.max(perPage or 10, 1)), 1)
end
function Pagination.Slice(items, page, perPage)
    local out = {}
    local first = (page - 1) * perPage + 1
    for i = first, math.min(first + perPage - 1, #items) do
        table.insert(out, items[i])
    end
    return out
end
function Pagination.ClampPage(page, total, perPage)
    return math.clamp(page or 1, 1, Pagination.PageCount(total, perPage))
end

-- Langkah ThorHub, gaya ThorHub hitam emas
local Stepper = {}
ThorUI.Stepper = Stepper
Stepper.Defaults = { Title = 'Langkah ThorHub', Height = 90, Radius = 14, Padding = 12 }
function Stepper.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Stepper.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Stepper.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Stepper.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Stepper.Count(items)
    return #(items or {})
end
function Stepper.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Stepper.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Stepper.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Stepper.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Stepper.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Stepper.ItemTitle(a) > Stepper.ItemTitle(b)
        end
        return Stepper.ItemTitle(a) < Stepper.ItemTitle(b)
    end)
    return out
end
function Stepper.Summary(items)
    return Stepper.Count(items) .. ' item'
end
function Stepper.Create(parent, opts)
    opts = Stepper.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorStepper',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Stepper.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Stepper.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Stepper.Progress(current, total)
    return math.clamp((current or 1) / math.max(total or 1, 1), 0, 1)
end
function Stepper.IsDone(step, current)
    return step < current
end

-- Linimasa ThorHub, gaya ThorHub hitam emas
local Timeline = {}
ThorUI.Timeline = Timeline
Timeline.Defaults = { Title = 'Linimasa ThorHub', Height = 220, Radius = 14, Padding = 12 }
function Timeline.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Timeline.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Timeline.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Timeline.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Timeline.Count(items)
    return #(items or {})
end
function Timeline.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Timeline.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Timeline.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Timeline.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Timeline.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Timeline.ItemTitle(a) > Timeline.ItemTitle(b)
        end
        return Timeline.ItemTitle(a) < Timeline.ItemTitle(b)
    end)
    return out
end
function Timeline.Summary(items)
    return Timeline.Count(items) .. ' item'
end
function Timeline.Create(parent, opts)
    opts = Timeline.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorTimeline',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Timeline.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Timeline.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Akordion ThorHub, gaya ThorHub hitam emas
local Accordion = {}
ThorUI.Accordion = Accordion
Accordion.Defaults = { Title = 'Akordion ThorHub', Height = 200, Radius = 14, Padding = 12 }
function Accordion.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Accordion.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Accordion.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Accordion.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Accordion.Count(items)
    return #(items or {})
end
function Accordion.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Accordion.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Accordion.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Accordion.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Accordion.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Accordion.ItemTitle(a) > Accordion.ItemTitle(b)
        end
        return Accordion.ItemTitle(a) < Accordion.ItemTitle(b)
    end)
    return out
end
function Accordion.Summary(items)
    return Accordion.Count(items) .. ' item'
end
function Accordion.Create(parent, opts)
    opts = Accordion.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorAccordion',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Accordion.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Accordion.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Accordion.ToggleState(state, index, single)
    local out = single and {} or Utils.TableCopy(state or {})
    out[index] = not (state and state[index])
    return out
end

-- Karosel ThorHub, gaya ThorHub hitam emas
local Carousel = {}
ThorUI.Carousel = Carousel
Carousel.Defaults = { Title = 'Karosel ThorHub', Height = 180, Radius = 14, Padding = 12 }
function Carousel.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Carousel.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Carousel.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Carousel.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Carousel.Count(items)
    return #(items or {})
end
function Carousel.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Carousel.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Carousel.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Carousel.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Carousel.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Carousel.ItemTitle(a) > Carousel.ItemTitle(b)
        end
        return Carousel.ItemTitle(a) < Carousel.ItemTitle(b)
    end)
    return out
end
function Carousel.Summary(items)
    return Carousel.Count(items) .. ' item'
end
function Carousel.Create(parent, opts)
    opts = Carousel.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorCarousel',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Carousel.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Carousel.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Carousel.NextIndex(current, total)
    if not total or total < 1 then
        return 1
    end
    return current % total + 1
end
function Carousel.PrevIndex(current, total)
    if not total or total < 1 then
        return 1
    end
    return (current - 2) % total + 1
end

-- Laci ThorHub, gaya ThorHub hitam emas
local Drawer = {}
ThorUI.Drawer = Drawer
Drawer.Defaults = { Title = 'Laci ThorHub', Height = 300, Radius = 14, Padding = 12 }
function Drawer.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Drawer.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Drawer.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Drawer.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Drawer.Count(items)
    return #(items or {})
end
function Drawer.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Drawer.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Drawer.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Drawer.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Drawer.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Drawer.ItemTitle(a) > Drawer.ItemTitle(b)
        end
        return Drawer.ItemTitle(a) < Drawer.ItemTitle(b)
    end)
    return out
end
function Drawer.Summary(items)
    return Drawer.Count(items) .. ' item'
end
function Drawer.Create(parent, opts)
    opts = Drawer.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorDrawer',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Drawer.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Drawer.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Skeleton ThorHub, gaya ThorHub hitam emas
local Skeleton = {}
ThorUI.Skeleton = Skeleton
Skeleton.Defaults = { Title = 'Skeleton ThorHub', Height = 140, Radius = 14, Padding = 12 }
function Skeleton.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Skeleton.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Skeleton.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Skeleton.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Skeleton.Count(items)
    return #(items or {})
end
function Skeleton.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Skeleton.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Skeleton.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Skeleton.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Skeleton.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Skeleton.ItemTitle(a) > Skeleton.ItemTitle(b)
        end
        return Skeleton.ItemTitle(a) < Skeleton.ItemTitle(b)
    end)
    return out
end
function Skeleton.Summary(items)
    return Skeleton.Count(items) .. ' item'
end
function Skeleton.Create(parent, opts)
    opts = Skeleton.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorSkeleton',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Skeleton.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Skeleton.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Cincin Progres ThorHub, gaya ThorHub hitam emas
local ProgressRing = {}
ThorUI.ProgressRing = ProgressRing
ProgressRing.Defaults = { Title = 'Cincin Progres ThorHub', Height = 120, Radius = 14, Padding = 12 }
function ProgressRing.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(ProgressRing.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function ProgressRing.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function ProgressRing.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function ProgressRing.Count(items)
    return #(items or {})
end
function ProgressRing.Find(items, title)
    for index, item in ipairs(items or {}) do
        if ProgressRing.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function ProgressRing.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(ProgressRing.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function ProgressRing.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return ProgressRing.ItemTitle(a) > ProgressRing.ItemTitle(b)
        end
        return ProgressRing.ItemTitle(a) < ProgressRing.ItemTitle(b)
    end)
    return out
end
function ProgressRing.Summary(items)
    return ProgressRing.Count(items) .. ' item'
end
function ProgressRing.Create(parent, opts)
    opts = ProgressRing.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorProgressRing',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = ProgressRing.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(ProgressRing.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function ProgressRing.Percent(value, maxValue)
    return math.clamp((value or 0) / math.max(maxValue or 100, 1), 0, 1)
end
function ProgressRing.Rotation(value, maxValue)
    return ProgressRing.Percent(value, maxValue) * 360 - 90
end

-- Sparkline ThorHub, gaya ThorHub hitam emas
local Sparkline = {}
ThorUI.Sparkline = Sparkline
Sparkline.Defaults = { Title = 'Sparkline ThorHub', Height = 90, Radius = 14, Padding = 12 }
function Sparkline.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Sparkline.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Sparkline.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Sparkline.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Sparkline.Count(items)
    return #(items or {})
end
function Sparkline.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Sparkline.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Sparkline.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Sparkline.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Sparkline.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Sparkline.ItemTitle(a) > Sparkline.ItemTitle(b)
        end
        return Sparkline.ItemTitle(a) < Sparkline.ItemTitle(b)
    end)
    return out
end
function Sparkline.Summary(items)
    return Sparkline.Count(items) .. ' item'
end
function Sparkline.Create(parent, opts)
    opts = Sparkline.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorSparkline',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Sparkline.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Sparkline.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Sparkline.Points(values, width, height)
    local out = {}
    local maxValue = ChartUI.MaxValue(values)
    for i, value in ipairs(values or {}) do
        local x = #values > 1 and (i - 1) / (#values - 1) * width or 0
        local y = height - ChartUI.BarHeight(value, maxValue, height)
        table.insert(out, Vector2.new(x, y))
    end
    return out
end

-- Pohon ThorHub, gaya ThorHub hitam emas
local TreeUI = {}
ThorUI.TreeUI = TreeUI
TreeUI.Defaults = { Title = 'Pohon ThorHub', Height = 240, Radius = 14, Padding = 12 }
function TreeUI.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(TreeUI.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function TreeUI.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function TreeUI.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function TreeUI.Count(items)
    return #(items or {})
end
function TreeUI.Find(items, title)
    for index, item in ipairs(items or {}) do
        if TreeUI.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function TreeUI.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(TreeUI.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function TreeUI.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return TreeUI.ItemTitle(a) > TreeUI.ItemTitle(b)
        end
        return TreeUI.ItemTitle(a) < TreeUI.ItemTitle(b)
    end)
    return out
end
function TreeUI.Summary(items)
    return TreeUI.Count(items) .. ' item'
end
function TreeUI.Create(parent, opts)
    opts = TreeUI.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorTreeUI',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = TreeUI.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(TreeUI.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function TreeUI.Flatten(nodes, depth, out)
    out = out or {}
    for _, node in ipairs(nodes or {}) do
        table.insert(out, { Title = node.Title, Depth = depth or 0, Node = node })
        if node.Children and node.Open ~= false then
            TreeUI.Flatten(node.Children, (depth or 0) + 1, out)
        end
    end
    return out
end

-- Kanban ThorHub, gaya ThorHub hitam emas
local Kanban = {}
ThorUI.Kanban = Kanban
Kanban.Defaults = { Title = 'Kanban ThorHub', Height = 280, Radius = 14, Padding = 12 }
function Kanban.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Kanban.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Kanban.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Kanban.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Kanban.Count(items)
    return #(items or {})
end
function Kanban.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Kanban.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Kanban.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Kanban.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Kanban.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Kanban.ItemTitle(a) > Kanban.ItemTitle(b)
        end
        return Kanban.ItemTitle(a) < Kanban.ItemTitle(b)
    end)
    return out
end
function Kanban.Summary(items)
    return Kanban.Count(items) .. ' item'
end
function Kanban.Create(parent, opts)
    opts = Kanban.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorKanban',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Kanban.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Kanban.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end
function Kanban.MoveCard(columns, fromCol, cardIndex, toCol)
    local card = table.remove(columns[fromCol], cardIndex)
    if card then
        table.insert(columns[toCol], card)
    end
    return card
end
function Kanban.TotalCards(columns)
    local total = 0
    for _, column in ipairs(columns or {}) do
        total = total + #column
    end
    return total
end

-- Popover ThorHub, gaya ThorHub hitam emas
local Popover = {}
ThorUI.Popover = Popover
Popover.Defaults = { Title = 'Popover ThorHub', Height = 160, Radius = 14, Padding = 12 }
function Popover.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(Popover.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function Popover.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function Popover.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function Popover.Count(items)
    return #(items or {})
end
function Popover.Find(items, title)
    for index, item in ipairs(items or {}) do
        if Popover.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function Popover.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(Popover.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function Popover.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return Popover.ItemTitle(a) > Popover.ItemTitle(b)
        end
        return Popover.ItemTitle(a) < Popover.ItemTitle(b)
    end)
    return out
end
function Popover.Summary(items)
    return Popover.Count(items) .. ' item'
end
function Popover.Create(parent, opts)
    opts = Popover.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorPopover',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = Popover.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(Popover.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Menu ThorHub, gaya ThorHub hitam emas
local MenuDeep = {}
ThorUI.MenuDeep = MenuDeep
MenuDeep.Defaults = { Title = 'Menu ThorHub', Height = 200, Radius = 14, Padding = 12 }
function MenuDeep.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(MenuDeep.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function MenuDeep.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function MenuDeep.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function MenuDeep.Count(items)
    return #(items or {})
end
function MenuDeep.Find(items, title)
    for index, item in ipairs(items or {}) do
        if MenuDeep.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function MenuDeep.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(MenuDeep.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function MenuDeep.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return MenuDeep.ItemTitle(a) > MenuDeep.ItemTitle(b)
        end
        return MenuDeep.ItemTitle(a) < MenuDeep.ItemTitle(b)
    end)
    return out
end
function MenuDeep.Summary(items)
    return MenuDeep.Count(items) .. ' item'
end
function MenuDeep.Create(parent, opts)
    opts = MenuDeep.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorMenuDeep',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = MenuDeep.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(MenuDeep.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Grid ThorHub, gaya ThorHub hitam emas
local GridDeep = {}
ThorUI.GridDeep = GridDeep
GridDeep.Defaults = { Title = 'Grid ThorHub', Height = 220, Radius = 14, Padding = 12 }
function GridDeep.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(GridDeep.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function GridDeep.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function GridDeep.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function GridDeep.Count(items)
    return #(items or {})
end
function GridDeep.Find(items, title)
    for index, item in ipairs(items or {}) do
        if GridDeep.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function GridDeep.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(GridDeep.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function GridDeep.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return GridDeep.ItemTitle(a) > GridDeep.ItemTitle(b)
        end
        return GridDeep.ItemTitle(a) < GridDeep.ItemTitle(b)
    end)
    return out
end
function GridDeep.Summary(items)
    return GridDeep.Count(items) .. ' item'
end
function GridDeep.Create(parent, opts)
    opts = GridDeep.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorGridDeep',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = GridDeep.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(GridDeep.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Modal ThorHub, gaya ThorHub hitam emas
local ModalDeep = {}
ThorUI.ModalDeep = ModalDeep
ModalDeep.Defaults = { Title = 'Modal ThorHub', Height = 260, Radius = 14, Padding = 12 }
function ModalDeep.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(ModalDeep.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function ModalDeep.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function ModalDeep.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function ModalDeep.Count(items)
    return #(items or {})
end
function ModalDeep.Find(items, title)
    for index, item in ipairs(items or {}) do
        if ModalDeep.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function ModalDeep.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(ModalDeep.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function ModalDeep.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return ModalDeep.ItemTitle(a) > ModalDeep.ItemTitle(b)
        end
        return ModalDeep.ItemTitle(a) < ModalDeep.ItemTitle(b)
    end)
    return out
end
function ModalDeep.Summary(items)
    return ModalDeep.Count(items) .. ' item'
end
function ModalDeep.Create(parent, opts)
    opts = ModalDeep.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorModalDeep',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = ModalDeep.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(ModalDeep.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- Toast ThorHub, gaya ThorHub hitam emas
local ToastDeep = {}
ThorUI.ToastDeep = ToastDeep
ToastDeep.Defaults = { Title = 'Toast ThorHub', Height = 120, Radius = 14, Padding = 12 }
function ToastDeep.Normalize(opts)
    opts = opts or {}
    local out = {}
    for key, value in pairs(ToastDeep.Defaults) do
        out[key] = value
    end
    for key, value in pairs(opts) do
        out[key] = value
    end
    out.Items = out.Items or {}
    return out
end
function ToastDeep.ItemTitle(item)
    if type(item) == 'table' then
        return tostring(item.Title or item.Name or item[1] or '')
    end
    return tostring(item or '')
end
function ToastDeep.ItemDesc(item)
    if type(item) == 'table' then
        return tostring(item.Desc or item.Description or '')
    end
    return ''
end
function ToastDeep.Count(items)
    return #(items or {})
end
function ToastDeep.Find(items, title)
    for index, item in ipairs(items or {}) do
        if ToastDeep.ItemTitle(item) == title then
            return item, index
        end
    end
    return nil, nil
end
function ToastDeep.Filter(items, query)
    query = string.lower(query or '')
    local out = {}
    for _, item in ipairs(items or {}) do
        local title = string.lower(ToastDeep.ItemTitle(item))
        if query == '' or string.find(title, query, 1, true) then
            table.insert(out, item)
        end
    end
    return out
end
function ToastDeep.Sort(items, descending)
    local out = Utils.TableCopy(items or {})
    table.sort(out, function(a, b)
        if descending then
            return ToastDeep.ItemTitle(a) > ToastDeep.ItemTitle(b)
        end
        return ToastDeep.ItemTitle(a) < ToastDeep.ItemTitle(b)
    end)
    return out
end
function ToastDeep.Summary(items)
    return ToastDeep.Count(items) .. ' item'
end
function ToastDeep.Create(parent, opts)
    opts = ToastDeep.Normalize(opts)
    local frame = Creator.New('Frame', {
        Name = 'ThorToastDeep',
        BackgroundColor3 = Theme.Card,
        Size = UDim2.new(1, 0, 0, opts.Height),
        Parent = parent,
    })
    Creator.Corner(frame, opts.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.35, 1)
    Creator.Padding(frame, opts.Padding, opts.Padding, opts.Padding, opts.Padding)
    local title = label(opts.Title, 16, Theme.Text, true)
    title.Size = UDim2.new(1, 0, 0, 24)
    title.Parent = frame
    local subtitle = label(opts.Subtitle or '', 13, Theme.Muted, false)
    subtitle.Position = UDim2.new(0, 0, 0, 24)
    subtitle.Size = UDim2.new(1, 0, 0, 18)
    subtitle.Parent = frame
    local content = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        Parent = frame,
    })
    Creator.List(content, 8, false)
    local obj = { Frame = frame, TitleLabel = title, SubtitleLabel = subtitle, Content = content }
    obj.Items = opts.Items
    obj.Selected = opts.Selected
    obj.Rows = {}
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        for index, item in ipairs(obj.Items) do
            local itemTitle = ToastDeep.ItemTitle(item)
            local selected = obj.Selected == index
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.Accent or Theme.CardHover,
                Text = '',
                AutoButtonColor = false,
                Size = UDim2.new(1, -6, 0, 44),
                LayoutOrder = index,
                Parent = content,
            })
            Creator.Corner(row, 10)
            Creator.Stroke(row, Theme.Stroke, 0.45, 1)
            local rowTitle = label(itemTitle, 14, selected and Color3.fromRGB(12, 12, 8) or Theme.Text, true)
            rowTitle.Position = UDim2.new(0, 12, 0, 4)
            rowTitle.Size = UDim2.new(1, -24, 0, 20)
            rowTitle.Parent = row
            local rowDesc =
                label(ToastDeep.ItemDesc(item), 12, selected and Color3.fromRGB(40, 36, 10) or Theme.Muted, false)
            rowDesc.Position = UDim2.new(0, 12, 0, 23)
            rowDesc.Size = UDim2.new(1, -24, 0, 16)
            rowDesc.Parent = row
            row.MouseButton1Click:Connect(function()
                obj:Select(index)
            end)
            row.MouseEnter:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.Panel })
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= index then
                    Creator.Tween(row, 0.15, { BackgroundColor3 = Theme.CardHover })
                end
            end)
            table.insert(obj.Rows, row)
        end
        if #obj.Items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada item', 13, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -6, 0, 36)
            empty.Parent = content
            table.insert(obj.Rows, empty)
        end
        return obj
    end
    function obj:Select(index, fire)
        if not obj.Items[index] then
            return nil
        end
        obj.Selected = index
        obj:Refresh()
        if fire ~= false then
            safeCallback(opts.Callback, obj.Items[index], index)
        end
        return obj.Items[index]
    end
    function obj:GetSelected()
        return obj.Selected and obj.Items[obj.Selected] or nil, obj.Selected
    end
    function obj:AddItem(item)
        table.insert(obj.Items, item)
        obj:Refresh()
        return item
    end
    function obj:RemoveItem(index)
        local removed = table.remove(obj.Items, index)
        if obj.Selected and obj.Selected > #obj.Items then
            obj.Selected = #obj.Items
        end
        obj:Refresh()
        return removed
    end
    function obj:SetItems(items)
        obj.Items = items or {}
        obj.Selected = nil
        obj:Refresh()
        return obj
    end
    function obj:Clear()
        return obj:SetItems({})
    end
    function obj:SetTitle(text)
        title.Text = text or ''
        return obj
    end
    function obj:SetSubtitle(text)
        subtitle.Text = text or ''
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Rows)
    end
    obj:Refresh()
    if opts.Selected then
        obj:Select(opts.Selected, false)
    end
    return obj
end

-- LeaderboardUI ThorHub
local LeaderboardUI = {}
ThorUI.LeaderboardUI = LeaderboardUI
LeaderboardUI.Defaults = { Title = 'Leaderboard', Height = 340, RowHeight = 62, Radius = 14 }
function LeaderboardUI.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Leaderboard ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Score or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function LeaderboardUI.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, LeaderboardUI.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or LeaderboardUI.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, LeaderboardUI.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or LeaderboardUI.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or LeaderboardUI.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value =
                label(Utils.FormatNumber(item.Value or 0) .. ' pts', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = LeaderboardUI.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, LeaderboardUI.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or LeaderboardUI.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- ShopUI ThorHub
local ShopUI = {}
ThorUI.ShopUI = ShopUI
ShopUI.Defaults = { Title = 'ThorHub Shop', Height = 340, RowHeight = 62, Radius = 14 }
function ShopUI.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('ThorHub Shop ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Price or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function ShopUI.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, ShopUI.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or ShopUI.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, ShopUI.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or ShopUI.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or ShopUI.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value =
                label(Utils.FormatNumber(item.Value or 0) .. ' koin', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = ShopUI.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, ShopUI.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or ShopUI.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- QuestUI ThorHub
local QuestUI = {}
ThorUI.QuestUI = QuestUI
QuestUI.Defaults = { Title = 'Quest', Height = 340, RowHeight = 62, Radius = 14 }
function QuestUI.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Quest ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Progress or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function QuestUI.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, QuestUI.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or QuestUI.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, QuestUI.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or QuestUI.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or QuestUI.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value = label(
                Utils.FormatNumber(item.Value or 0) .. ' progres',
                13,
                Theme.Accent,
                true,
                Enum.TextXAlignment.Right
            )
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = QuestUI.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, QuestUI.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or QuestUI.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- AchievementUI ThorHub
local AchievementUI = {}
ThorUI.AchievementUI = AchievementUI
AchievementUI.Defaults = { Title = 'Achievement', Height = 340, RowHeight = 62, Radius = 14 }
function AchievementUI.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Achievement ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Points or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function AchievementUI.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, AchievementUI.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or AchievementUI.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, AchievementUI.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or AchievementUI.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or AchievementUI.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value =
                label(Utils.FormatNumber(item.Value or 0) .. ' pts', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = AchievementUI.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, AchievementUI.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or AchievementUI.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- ServerBrowser ThorHub
local ServerBrowser = {}
ThorUI.ServerBrowser = ServerBrowser
ServerBrowser.Defaults = { Title = 'Server Browser', Height = 340, RowHeight = 62, Radius = 14 }
function ServerBrowser.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Server Browser ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Players or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function ServerBrowser.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, ServerBrowser.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or ServerBrowser.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, ServerBrowser.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or ServerBrowser.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or ServerBrowser.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value = label(
                Utils.FormatNumber(item.Value or 0) .. ' pemain',
                13,
                Theme.Accent,
                true,
                Enum.TextXAlignment.Right
            )
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = ServerBrowser.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, ServerBrowser.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or ServerBrowser.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- NotificationCenter ThorHub
local NotificationCenter = {}
ThorUI.NotificationCenter = NotificationCenter
NotificationCenter.Defaults = { Title = 'Notifikasi', Height = 340, RowHeight = 62, Radius = 14 }
function NotificationCenter.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Notifikasi ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Unread or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function NotificationCenter.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, NotificationCenter.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or NotificationCenter.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, NotificationCenter.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or NotificationCenter.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or NotificationCenter.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value =
                label(Utils.FormatNumber(item.Value or 0) .. ' baru', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = NotificationCenter.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, NotificationCenter.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or NotificationCenter.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

-- InventoryUI ThorHub
local InventoryUI = {}
ThorUI.InventoryUI = InventoryUI
InventoryUI.Defaults = { Title = 'Inventory', Height = 340, RowHeight = 62, Radius = 14 }
function InventoryUI.Normalize(item, index)
    item = item or {}
    return {
        Id = item.Id or index,
        Title = item.Title or item.Name or ('Inventory ' .. tostring(index)),
        Desc = item.Desc or item.Subtitle or '',
        Value = item.Count or item.Value or 0,
        Badge = item.Badge or '',
        Disabled = item.Disabled == true,
        Callback = item.Callback,
        Raw = item,
    }
end
function InventoryUI.Create(parent, opts)
    opts = opts or {}
    local obj = { Items = {}, Selected = nil, Query = '' }
    for i, item in ipairs(opts.Items or {}) do
        table.insert(obj.Items, InventoryUI.Normalize(item, i))
    end
    local frame = Creator.New('Frame', {
        BackgroundColor3 = Theme.Panel,
        Size = opts.Size or UDim2.new(1, 0, 0, opts.Height or InventoryUI.Defaults.Height),
        Parent = parent,
    })
    Creator.Corner(frame, InventoryUI.Defaults.Radius)
    Creator.Stroke(frame, Theme.Stroke, 0.3, 1)
    local title = label(opts.Title or InventoryUI.Defaults.Title, 17, Theme.Accent, true)
    title.Position = UDim2.new(0, 16, 0, 12)
    title.Size = UDim2.new(1, -170, 0, 24)
    title.Parent = frame
    local count = label('', 13, Theme.Muted, true, Enum.TextXAlignment.Right)
    count.Position = UDim2.new(1, -154, 0, 12)
    count.Size = UDim2.new(0, 138, 0, 24)
    count.Parent = frame
    local search = Creator.New('TextBox', {
        BackgroundColor3 = Theme.Card,
        Text = '',
        PlaceholderText = opts.Placeholder or 'Cari...',
        PlaceholderColor3 = Theme.Muted,
        TextSize = 14,
        Font = FONT,
        TextColor3 = Theme.Text,
        ClearTextOnFocus = false,
        Visible = opts.Search ~= false,
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 0, 34),
        Parent = frame,
    })
    Creator.Corner(search, 9)
    Creator.Padding(search, 12, 12, 0, 0)
    local listTop = opts.Search ~= false and 88 or 48
    local list = Creator.New('ScrollingFrame', {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, 12, 0, listTop),
        Size = UDim2.new(1, -24, 1, -(listTop + 12)),
        Parent = frame,
    })
    obj.Frame = frame
    obj.TitleLabel = title
    obj.CountLabel = count
    obj.SearchBox = search
    obj.List = list
    obj.Rows = {}
    function obj:Filtered()
        local query = string.lower(obj.Query or '')
        local out = {}
        for _, item in ipairs(obj.Items) do
            local hay = string.lower(item.Title .. ' ' .. item.Desc)
            if query == '' or string.find(hay, query, 1, true) then
                table.insert(out, item)
            end
        end
        if opts.SortByValue then
            table.sort(out, function(a, b)
                return (a.Value or 0) > (b.Value or 0)
            end)
        end
        return out
    end
    function obj:Refresh()
        for _, row in ipairs(obj.Rows) do
            row:Destroy()
        end
        table.clear(obj.Rows)
        local items = obj:Filtered()
        count.Text = tostring(#items) .. ' / ' .. tostring(#obj.Items)
        if #items == 0 then
            local empty = label(opts.EmptyText or 'Belum ada data', 14, Theme.Muted, false, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, -8, 0, 64)
            empty.Parent = list
            table.insert(obj.Rows, empty)
            list.CanvasSize = UDim2.new(0, 0, 0, 64)
            return obj
        end
        local rowHeight = opts.RowHeight or InventoryUI.Defaults.RowHeight
        list.CanvasSize = UDim2.new(0, 0, 0, #items * (rowHeight + 6))
        for i, item in ipairs(items) do
            local selected = obj.Selected == item
            local row = Creator.New('TextButton', {
                BackgroundColor3 = selected and Theme.CardHover or Theme.Card,
                Text = '',
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, (i - 1) * (rowHeight + 6)),
                Size = UDim2.new(1, -8, 0, rowHeight),
                Parent = list,
            })
            Creator.Corner(row, 12)
            Creator.Stroke(row, selected and Theme.Accent or Theme.Stroke, selected and 0 or 0.4, selected and 2 or 1)
            local rank = label('#' .. tostring(i), 13, Theme.Accent, true, Enum.TextXAlignment.Center)
            rank.Position = UDim2.new(0, 6, 0, 0)
            rank.Size = UDim2.new(0, 42, 1, 0)
            rank.Parent = row
            local name = label(item.Title, 14, item.Disabled and Theme.Muted or Theme.Text, true)
            name.Position = UDim2.new(0, 52, 0, 9)
            name.Size = UDim2.new(1, -210, 0, 20)
            name.Parent = row
            local desc = label(item.Desc, 12, Theme.Muted, false)
            desc.Position = UDim2.new(0, 52, 0, 31)
            desc.Size = UDim2.new(1, -210, 0, 18)
            desc.Parent = row
            local value =
                label(Utils.FormatNumber(item.Value or 0) .. ' item', 13, Theme.Accent, true, Enum.TextXAlignment.Right)
            value.Position = UDim2.new(1, -150, 0, 9)
            value.Size = UDim2.new(0, 138, 0, 20)
            value.Parent = row
            if item.Badge ~= '' then
                local badge = label(item.Badge, 11, Color3.fromRGB(12, 12, 8), true, Enum.TextXAlignment.Center)
                badge.BackgroundColor3 = Theme.Accent
                badge.Position = UDim2.new(1, -150, 0, 32)
                badge.Size = UDim2.new(0, 138, 0, 18)
                badge.Parent = row
                Creator.Corner(badge, 9)
            end
            row.MouseEnter:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.CardHover
                end
            end)
            row.MouseLeave:Connect(function()
                if obj.Selected ~= item then
                    row.BackgroundColor3 = Theme.Card
                end
            end)
            row.MouseButton1Click:Connect(function()
                if item.Disabled then
                    return
                end
                obj:Select(item)
            end)
            table.insert(obj.Rows, row)
        end
        return obj
    end
    function obj:Select(item, fire)
        obj.Selected = item
        obj:Refresh()
        if fire ~= false then
            safeCallback(item and item.Callback, item)
            safeCallback(opts.OnSelect, item, obj)
        end
        return obj
    end
    function obj:Add(item)
        local normalized = InventoryUI.Normalize(item, #obj.Items + 1)
        table.insert(obj.Items, normalized)
        obj:Refresh()
        return normalized
    end
    function obj:Remove(id)
        for i, item in ipairs(obj.Items) do
            if item.Id == id then
                table.remove(obj.Items, i)
                break
            end
        end
        return obj:Refresh()
    end
    function obj:SetItems(items)
        obj.Items = {}
        for i, item in ipairs(items or {}) do
            table.insert(obj.Items, InventoryUI.Normalize(item, i))
        end
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:Find(id)
        for _, item in ipairs(obj.Items) do
            if item.Id == id then
                return item
            end
        end
        return nil
    end
    function obj:Count()
        return #obj.Items
    end
    function obj:Clear()
        table.clear(obj.Items)
        obj.Selected = nil
        return obj:Refresh()
    end
    function obj:SetTitle(text)
        title.Text = text or InventoryUI.Defaults.Title
        return obj
    end
    function obj:SetVisible(visible)
        frame.Visible = visible ~= false
        return obj
    end
    function obj:Show()
        return obj:SetVisible(true)
    end
    function obj:Hide()
        return obj:SetVisible(false)
    end
    function obj:Destroy()
        frame:Destroy()
        table.clear(obj.Items)
        table.clear(obj.Rows)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function()
        obj.Query = search.Text
        obj:Refresh()
    end)
    obj:Refresh()
    if opts.Selected then
        local found = obj:Find(opts.Selected)
        if found then
            obj:Select(found, false)
        end
    end
    return obj
end

return ThorUI

end)()

-- ThorUI v3.0.0 example — mendemokan semua fitur setara WindUI, gaya ThorHub


-- Localization (opsional, sebelum CreateWindow)
ThorUI:Localization({
    Enabled = true,
    Prefix = 'loc:',
    DefaultLanguage = 'id',
    Translations = {
        id = { TITLE = 'ThorHub', MAIN = 'Utama', SETTINGS = 'Pengaturan' },
        en = { TITLE = 'ThorHub', MAIN = 'Main', SETTINGS = 'Settings' },
    },
})

-- Contoh custom key service (dipakai kalau KeySystem.API Type = "thorservice")
ThorUI.Services.thorservice = {
    Name = 'Thor Service',
    Icon = 'key',
    Args = { 'ServiceId' },
    New = function(serviceId)
        return {
            Verify = function(key)
                return key == 'THOR-' .. tostring(serviceId), 'Key Thor valid!'
            end,
            Copy = function()
                if setclipboard then
                    setclipboard('https://example.com/get-key')
                end
            end,
        }
    end,
}

local Window = ThorUI:CreateWindow({
    Title = 'loc:TITLE',
    Author = 'Thor Labs  •  Wielder of Mjolnir',
    Icon = 'zap', -- lucide-style name, atau "⚡", atau "rbxassetid://..."
    Folder = 'ThorHub',
    Size = UDim2.fromOffset(620, 460), -- Vector2 juga bisa
    MinSize = Vector2.new(420, 320),
    MaxSize = Vector2.new(900, 640),
    Resizable = true,
    Theme = 'ThorHub', -- ThorHub / Dark / Light / Midnight / Crimson
    Transparent = false,
    -- Acrylic = true,
    -- Background = "rbxassetid://123456", BackgroundImageTransparency = 0.42,
    -- Background = "video:https://example.com/bg.webm",
    SideBarWidth = 170,
    HideSearchBar = false,
    ScrollBarEnabled = true,
    HasOutline = true,
    ToggleKey = Enum.KeyCode.RightShift,
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function()
            print('Profil diklik')
        end,
    },
    OpenButton = { Enabled = true, Draggable = true, Icon = 'zap', CornerRadius = 24 },
    -- KeySystem dimatikan supaya test tidak terkunci. Aktifkan dengan menghapus komentar:
    -- KeySystem = {
    --     Title = "ThorHub Key",
    --     Note = "Key demo: THOR-1234",
    --     Key = { "THOR-1234" },
    --     -- KeyValidator = function(key) return key == "THOR-1234" end,
    --     URL = "https://example.com/get-key",
    --     SaveKey = true,
    --     Thumbnail = { Image = "", Title = "ThorHub" },
    --     API = {
    --         { Type = "platoboost", ServiceId = 1234, Secret = "...", Title = "Platoboost", Desc = "Click to copy" },
    --         { Type = "thorservice", ServiceId = "1234", Title = "Thor Service" },
    --     },
    -- },
})

Window:Tag({ Title = 'v' .. ThorUI.Version, Icon = 'zap', Color = Color3.fromRGB(255, 215, 0), Radius = 10 })
Window:CreateTopbarButton('theme-switcher', 'moon', function()
    ThorUI:SetTheme(ThorUI:GetCurrentTheme() == 'ThorHub' and 'Dark' or 'ThorHub')
end)
Window:OnOpen(function()
    print('[ThorHub] Window dibuka')
end)
Window:OnClose(function()
    print('[ThorHub] Window ditutup')
end)
Window:OnDestroy(function()
    print('[ThorHub] Window dihancurkan')
end)
ThorUI:OnThemeChange(function(theme)
    print('[ThorHub] Theme:', theme)
end)

-- Sidebar tab-sections
local Features = Window:Section({ Title = 'Features', Icon = 'layout-grid', Opened = true })
local Main = Features:Tab({ Title = 'loc:MAIN', Icon = 'zap', Desc = 'Fitur utama' })
local Player = Features:Tab({ Title = 'Player', Icon = 'user', Desc = 'Karakter' })
Window:Divider()
local System = Window:Section({ Title = 'System', Icon = 'settings', Opened = true })
local Settings = System:Tab({ Title = 'loc:SETTINGS', Icon = 'settings', Desc = 'Pengaturan' })
local Empty = System:Tab({
    Title = 'Empty',
    Icon = 'smile',
    CustomEmptyPage = {
        Icon = 'smile',
        Title = 'Tab ini kosong',
        Desc = 'CustomEmptyPage tampil karena belum ada elemen.',
    },
})
local LockedTab = System:Tab({ Title = 'Premium', Icon = 'crown', Locked = true })

-- ===== Main =====
Main:Paragraph({
    Title = 'Selamat datang di ThorHub ⚡',
    Desc = 'ThorUI v3 — semua fitur UI modern, gaya ThorHub. Coba search di sidebar, resize pojok kanan bawah, RightShift untuk hide/show.',
    Color = 'Gold',
    Buttons = {
        {
            Title = 'Popup',
            Icon = 'info',
            Variant = 'Primary',
            Callback = function()
                ThorUI:Popup({
                    Title = 'ThorHub Popup',
                    Icon = 'zap',
                    Content = 'Ini Popup modal ThorUI.',
                    Buttons = {
                        {
                            Title = 'Batal',
                            Variant = 'Tertiary',
                            Callback = function()
                                print('Batal')
                            end,
                        },
                        {
                            Title = 'Lanjut',
                            Icon = 'arrow-right',
                            Variant = 'Primary',
                            Callback = function()
                                print('Lanjut')
                            end,
                        },
                    },
                })
            end,
        },
        {
            Title = 'Dialog',
            Variant = 'Secondary',
            Callback = function()
                local dialog = Window:Dialog({
                    Icon = 'warning',
                    Title = 'Dialog ThorHub',
                    Content = 'Ini Dialog. Klik Confirm atau Cancel.',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Variant = 'Primary',
                            Callback = function()
                                print('Confirmed')
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                print('Cancelled')
                            end,
                        },
                    },
                })
                dialog:Show()
            end,
        },
    },
})

local autoSection = Main:Section({ Title = 'Automation', Icon = 'zap', Box = true, BoxBorder = true, Opened = true })
local autoFarm = autoSection:Toggle({
    Title = 'Auto Farm',
    Desc = 'Toggle biasa',
    Icon = 'flame',
    Value = false,
    Flag = 'AutoFarm',
    Callback = function(v)
        print('[ThorHub] Auto Farm:', v)
    end,
})
autoSection:Toggle({
    Title = 'Checkbox Toggle',
    Type = 'Checkbox',
    Value = true,
    Flag = 'CheckboxDemo',
    Callback = function(v)
        print('[ThorHub] Checkbox:', v)
    end,
})
local farmSpeed = autoSection:Slider({
    Title = 'Farm Speed',
    Step = 1,
    Value = { Min = 1, Max = 100, Default = 50 },
    Suffix = '%',
    Flag = 'FarmSpeed',
    Callback = function(v)
        print('[ThorHub] Farm Speed:', v)
    end,
})
autoSection:Dropdown({
    Title = 'Pilih Mode',
    Values = { 'Normal', 'Fast', 'Safe', 'Extreme' },
    Value = 'Normal',
    AllowNone = true,
    Flag = 'Mode',
    Callback = function(v)
        print('[ThorHub] Mode:', v)
    end,
})
autoSection:Dropdown({
    Title = 'Pilih Item (multi)',
    Values = { 'Sword', 'Shield', 'Potion', 'Gem' },
    Value = { 'Sword' },
    Multi = true,
    Flag = 'Items',
    Callback = function(v)
        print('[ThorHub] Items:', table.concat(v, ', '))
    end,
})
Main:Divider()
Main:Space(4)
local row = Main:HStack()
local leftCol = row:VStack()
local rightCol = row:VStack()
leftCol:Button({
    Title = 'Highlight Toggle',
    Justify = 'Center',
    Icon = 'star',
    Variant = 'Primary',
    Callback = function()
        autoFarm:Highlight()
    end,
})
rightCol:Button({
    Title = 'Lock / Unlock',
    Justify = 'Center',
    Icon = 'lock',
    Variant = 'Secondary',
    Color = Color3.fromRGB(70, 60, 20),
    Callback = function()
        if autoFarm.Locked then
            autoFarm:Unlock()
        else
            autoFarm:Lock()
        end
    end,
})
Main:Button({
    Title = 'Test Notifikasi',
    Desc = 'Notify ThorHub',
    ButtonText = 'Notify',
    Icon = 'bell',
    Callback = function()
        ThorUI:Notify({ Title = 'ThorHub', Content = 'Mjolnir berhasil dipanggil ⚡', Icon = 'zap', Duration = 4 })
    end,
})
local demoPart = Instance.new('Part')
demoPart.Size = Vector3.new(3, 3, 3)
demoPart.Color = Color3.fromRGB(255, 215, 0)
demoPart.Material = Enum.Material.Neon
Main:Viewport({ Title = 'Mjolnir Preview (drag untuk rotate)', Object = demoPart, Interactive = true, Height = 200 })

-- ===== Player =====
Player:Section({ Title = 'Movement' })
Player:Slider({
    Title = 'WalkSpeed',
    Value = { Min = 16, Max = 200, Default = 16 },
    Flag = 'WalkSpeed',
    Callback = function(v)
        local hum = game.Players.LocalPlayer.Character
            and game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
        if hum then
            hum.WalkSpeed = v
        end
    end,
})
Player:Slider({
    Title = 'JumpPower',
    Min = 50,
    Max = 300,
    Default = 50,
    Flag = 'JumpPower',
    Callback = function(v)
        local hum = game.Players.LocalPlayer.Character
            and game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
        if hum then
            hum.JumpPower = v
        end
    end,
})
Player:Keybind({
    Title = 'Fly Keybind',
    Desc = 'Klik lalu tekan tombol baru',
    Value = 'F',
    Flag = 'FlyKey',
    Callback = function(keyCode, keyName)
        print('[ThorHub] Fly key:', keyCode, keyName)
    end,
    OnPressed = function()
        print('[ThorHub] Fly key ditekan!')
    end,
})
Player:Input({
    Title = 'Catatan',
    Type = 'Textarea',
    Placeholder = 'Tulis catatan...',
    Flag = 'Notes',
    Callback = function(v)
        print('[ThorHub] Catatan:', v)
    end,
})

-- ===== Settings =====
Settings:Section({ Title = 'Appearance' })
Settings:Dropdown({
    Title = 'Theme',
    Values = ThorUI:GetThemes(),
    Value = ThorUI:GetCurrentTheme(),
    Flag = 'ThemeName',
    Callback = function(v)
        ThorUI:SetTheme(v)
    end,
})
Settings:Colorpicker({
    Title = 'Warna Aksen',
    Default = Color3.fromRGB(255, 215, 0),
    Transparency = 0,
    Flag = 'AccentColor',
    Callback = function(color, transparency)
        print('[ThorHub] Warna:', color, 'transparansi:', transparency)
    end,
})
Settings:Button({
    Title = 'Edit Open Button',
    Desc = 'Ubah tombol ⚡ melayang jadi teks',
    ButtonText = 'Edit',
    Callback = function()
        Window:EditOpenButton({ Title = 'ThorHub ⚡' })
    end,
})
Settings:Button({
    Title = 'Unlock Tab Premium',
    ButtonText = 'Unlock',
    Callback = function()
        LockedTab:Unlock()
        ThorUI:Notify({ Title = 'ThorHub', Content = 'Tab Premium terbuka.' })
    end,
})

Settings:Section({ Title = 'Configuration' })
local configNameInput = Settings:Input({
    Title = 'Nama Config',
    Placeholder = 'default',
    Value = 'default',
    Flag = 'ConfigName',
    Callback = function(v)
        print('[ThorHub] Config name:', v)
    end,
})
local ConfigManager = Window.ConfigManager
ConfigManager:Init(Window)
local function currentConfig()
    local cfg = ConfigManager:CreateConfig(configNameInput.Value or 'default')
    cfg:Register('AutoFarm', autoFarm)
    cfg:Register('FarmSpeed', farmSpeed)
    cfg:Set('savedAt', os.time())
    return cfg
end
Settings:Button({
    Title = 'Save Config',
    ButtonText = 'Save',
    Icon = 'save',
    Callback = function()
        local ok, err = currentConfig():Save()
        ThorUI:Notify({ Title = 'Config', Content = ok and 'Config tersimpan.' or ('Gagal: ' .. tostring(err)) })
    end,
})
Settings:Button({
    Title = 'Load Config',
    ButtonText = 'Load',
    Icon = 'folder',
    Callback = function()
        local ok, err = currentConfig():Load()
        ThorUI:Notify({ Title = 'Config', Content = ok and 'Config dimuat.' or ('Gagal: ' .. tostring(err)) })
    end,
})
Settings:Button({
    Title = 'List + Delete Config',
    ButtonText = 'List',
    Callback = function()
        local all = ConfigManager:AllConfigs()
        ThorUI:Notify({ Title = 'Configs', Content = #all > 0 and table.concat(all, ', ') or 'Belum ada config.' })
    end,
})
local codeEl = Settings:Code({
    Title = 'Loadstring',
    Code = 'local ThorUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/thor726/thorhub-ui/main/ThorUI.lua"))()',
})
codeEl:OnCopy(function()
    print('[ThorUI] Loadstring tersalin')
end)

-- v3.0.0: elemen hasil audit
local demoGroup = Main:Group({ Title = 'Audit v3.0.0', Icon = 'zap' })
local progress =
    demoGroup:ProgressBar({ Title = 'Progress', Desc = 'SetValue dari tombol', Value = 35, Tooltip = 'Ini tooltip' })
demoGroup:Label({ Title = 'Label elemen baru', Desc = 'SetText bisa dipakai' })
demoGroup:Button({
    Title = 'Naikkan Progress',
    ButtonText = '+15',
    Callback = function()
        progress:SetValue(progress.Value + 15)
    end,
})
Main:Video({ Title = 'Video', Desc = 'Isi Video dengan rbxassetid video kamu', Height = 160, Playing = false })
print('[ThorUI] GUID', ThorUI.GenerateGUID(), 'themes', #ThorUI:GetThemes())

-- v3.0.0 pendalaman
ThorUI:Notify({
    Title = 'ThorUI v3',
    Content = 'Creator, Highlighter, Acrylic, HSV, search.',
    Duration = 6,
    Buttons = { { Title = 'Siap', Variant = 'Primary' } },
})
print('[ThorUI] search hasil', #Window:Search('progress'))

Main:SetBadge('NEW')
print('[ThorUI] services', ThorUI.Services.platoboost.Name, ThorUI.Services.junkiedevelopment.Name)

-- Modul lanjutan ThorHub: leaderboard, shop, quest, achievement, server, notifikasi, inventory
local ModulesTab = Window:Tab({ Title = 'Modul', Icon = 'zap', Desc = 'Modul lanjutan' })
local leaderboard = ThorUI.LeaderboardUI.Create(ModulesTab.Page, {
    Title = 'Leaderboard ThorHub',
    SortByValue = true,
    Items = {
        { Title = 'Thor', Desc = 'Wielder of Mjolnir', Score = 9900, Badge = 'TOP' },
        { Title = 'Player Dua', Desc = 'ThorHub member', Score = 7200 },
        { Title = 'Player Tiga', Desc = 'ThorHub member', Score = 5400 },
    },
    OnSelect = function(item)
        print('[ThorUI] leaderboard', item.Title, item.Value)
    end,
})
local shop = ThorUI.ShopUI.Create(ModulesTab.Page, {
    Title = 'ThorHub Shop',
    Items = {
        { Title = 'VIP ThorHub', Desc = 'Akses premium', Price = 50000, Badge = 'HOT' },
        { Title = 'Boost XP', Desc = 'XP x2 selama 1 jam', Price = 15000 },
    },
    OnSelect = function(item)
        print('[ThorUI] shop', item.Title, item.Value)
    end,
})
local quests = ThorUI.QuestUI.Create(ModulesTab.Page, {
    Items = {
        { Title = 'Login harian', Desc = 'Masuk ke ThorHub', Progress = 1, Badge = 'DONE' },
        { Title = 'Selesaikan 5 quest', Desc = 'Quest mingguan', Progress = 3 },
    },
})
local achievements = ThorUI.AchievementUI.Create(ModulesTab.Page, {
    Items = {
        { Title = 'Langkah pertama', Desc = 'Buka ThorUI', Points = 100, Badge = 'OK' },
        { Title = 'Kolektor', Desc = 'Kumpulkan 10 item', Points = 250 },
    },
})
local servers = ThorUI.ServerBrowser.Create(ModulesTab.Page, {
    Items = {
        { Title = 'Server Thor 1', Desc = 'Ping 24 ms', Players = 8, Badge = 'ONLINE' },
        { Title = 'Server Thor 2', Desc = 'Ping 41 ms', Players = 5 },
    },
    OnSelect = function(item)
        print('[ThorUI] join server', item.Title)
    end,
})
local notifications = ThorUI.NotificationCenter.Create(ModulesTab.Page, {
    Items = {
        { Title = 'Selamat datang', Desc = 'ThorUI siap dipakai', Unread = 1, Badge = 'BARU' },
    },
})
local inventory = ThorUI.InventoryUI.Create(ModulesTab.Page, {
    Items = {
        { Title = 'Mjolnir', Desc = 'Palu Thor', Count = 1, Badge = 'LEGEND' },
        { Title = 'Potion', Desc = 'Pulihkan HP', Count = 12 },
    },
})
print(
    '[ThorUI] modul',
    leaderboard:Count(),
    shop:Count(),
    quests:Count(),
    achievements:Count(),
    servers:Count(),
    notifications:Count(),
    inventory:Count()
)

Main:Select()
