-- ThorUI v3.0.0 example — mendemokan semua fitur setara WindUI, gaya ThorHub
local ThorUI = loadstring(game:HttpGet('https://raw.githubusercontent.com/thor726/thorhub-ui/main/ThorUI.lua'))()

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
