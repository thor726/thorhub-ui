# ThorUI — Roblox UI Library gaya ThorHub

UI library Roblox dengan fitur setara WindUI (API kompatibel sebisa mungkin),
ditulis sendiri berdasarkan dokumentasi/API publik WindUI — bukan salinan
source WindUI. Identitas ThorHub: background `#07070d`, aksen emas `#FFD700`,
logo ⚡, "Thor Labs • Wielder of Mjolnir".

## Loadstring

Tes cepat semua fitur (example lengkap):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/thor726/thorhub-ui/main/example.lua"))()
```

Pakai library-nya di script sendiri:

```lua
local ThorUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/thor726/thorhub-ui/main/ThorUI.lua"))()

local Window = ThorUI:CreateWindow({
    Title = "ThorHub",
    Author = "Thor Labs  •  Wielder of Mjolnir",
    Icon = "zap",
    Folder = "ThorHub",
})

local Main = Window:Tab({ Title = "Main", Icon = "zap" })
Main:Toggle({
    Title = "Auto Farm",
    Value = false,
    Flag = "AutoFarm",
    Callback = function(v) print("Auto Farm:", v) end,
})
```

Alternatif tanpa loadstring: paste `ThorUI-test-paste.lua` langsung ke
executor (library + demo lengkap dalam satu file).

### Kalau versi lama masih muncul

Loadstring mengambil file dari raw GitHub, dan executor bisa menyimpan
cache HttpGet. Kalau badge atau versi lama masih tampil setelah update,
tutup dan buka lagi executor-nya, lalu jalankan loadstring sekali lagi.

## Fitur

### Window
- `CreateWindow`: `Title, Author, Icon` (glyph / nama lucide-style / `rbxassetid://`),
  `IconSize, Folder, Size` (UDim2/Vector2), `MinSize, MaxSize, Resizable`,
  `Theme, Transparent, Acrylic, Background` (image `rbxassetid://` atau
  `"video:URL"`), `BackgroundImageTransparency, SideBarWidth, HideSearchBar,
  ScrollBarEnabled, HasOutline, ToggleKey`
- `User = { Enabled, Anonymous, Callback }` — profil + avatar di sidebar
- `OpenButton = { Enabled, Draggable, Title, Icon, CornerRadius, Color }` +
  `Window:EditOpenButton({...})`
- Draggable, minimize, close, tombol ⚡ melayang, toggle key (default RightShift)
- `Window:Section` (tab-section sidebar collapsible, `Section:Tab`),
  `Window:Divider()`, `Window:Space()`, `Window:Tag({...})`,
  `Window:Dialog({...})` → `:Show()`/`:Close()`, `Window:Popup({...})`,
  `Window:CreateTopbarButton(id, icon, callback)`
- `Window:Open/Close/Toggle/SetOpen/Minimize/Destroy/SetTitle/SetToggleKey`,
  `OnOpen/OnClose/OnDestroy`
- Search elemen di sidebar

### KeySystem
```lua
KeySystem = {
    Title = "ThorHub Key",
    Note = "Masukkan key",
    Key = { "THOR-1234" },              -- atau KeyValidator = function(key) ... end
    URL = "https://.../get-key",        -- tombol copy link
    SaveKey = true,
    Thumbnail = { Image = "rbxassetid://...", Title = "ThorHub" },
    API = {
        { Type = "platoboost", ServiceId = 1234, Secret = "..." },
        { Type = "customku", ServiceId = "abc" },
    },
}
```
Custom service didaftarkan lewat `ThorUI.Services.customku = { Name, Icon,
Args, New = function(...) return { Verify = ..., Copy = ... } end }`.
Service bawaan (platoboost/pandadevelopment/luarmor) **tidak** pura-pura valid:
tanpa validator/API resmi, UI menampilkan pesan bahwa verifikasi belum
terhubung. Sediakan `KeyValidator`, `API[i].Validator`, atau custom service.

### Tab & elemen
- Tab: `Locked`, `CustomEmptyPage`, `:Select/:Lock/:Unlock/:Destroy/:SetTitle`
- `Tab:Section` collapsible (`Box, BoxBorder, Opened, Icon, TextSize, ...`),
  section bisa berisi elemen: `Section:Button/Toggle/Slider/...`
- `Tab:Divider/Space/HStack/VStack` (`HStack:VStack()` untuk kolom)
- `Tab:Viewport({ Object, Interactive })` — ViewportFrame + drag rotate
- `Tab:Paragraph` (`Image, Thumbnail, Color, Buttons`, `SetImage/SetThumbnail/SetContent`)
- `Tab:Button` (`Variant, Color, Justify, Icon`), `Tab:Toggle` (`Type="Checkbox"`),
  `Tab:Slider` (`Value={Min,Max,Default}`, `SetMin/SetMax`),
  `Tab:Dropdown` (single/multi, `AllowNone`, `Select`, `Refresh`),
  `Tab:Input` (`Type="Textarea"`, `SetPlaceholder`),
  `Tab:Keybind` (`Value="F"`), `Tab:Colorpicker` (+ `Transparency` slider),
  `Tab:Code` (`OnCopy`, `SetCode`), `Tab:Image`
- Semua elemen: `SetTitle/SetDesc/Lock/Unlock/Destroy/Highlight/Set`,
  opsi `Locked`, `Icon`, `Flag`. Alias `Value` = `Default` diterima di mana-mana.
- `ThorUI:Notify({ Title, Content, Icon, Duration })`, `ThorUI:Popup({...})`

### Theme, localization, config
- Theme bawaan: `ThorHub` (default), `Dark`, `Light`, `Midnight`, `Crimson`
- `ThorUI:AddTheme({...})`, `SetTheme`, `GetCurrentTheme`, `GetThemes`,
  `OnThemeChange`, `ThorUI:Gradient(stops, { Rotation })`
- `ThorUI:Localization({ Enabled, Prefix="loc:", DefaultLanguage, Translations })`,
  `ThorUI:SetLanguage("en")` — pakai `"loc:KEY"` di Title/Desc
- Icon: nama lucide/geist/craft/solar (`"zap"`, `"lucide:bird"`, ...) dipetakan
  ke glyph; `rbxassetid://` dipakai sebagai gambar
- ConfigManager:
  ```lua
  local ConfigManager = Window.ConfigManager
  ConfigManager:Init(Window)
  local cfg = ConfigManager:CreateConfig("default")
  cfg:Register("AutoFarm", toggleElement)
  cfg:Set("custom", 123)
  cfg:Save()  cfg:Load()  cfg:Delete()
  ConfigManager:AllConfigs()
  ```
  Elemen ber-`Flag` ikut tersimpan otomatis. Butuh `writefile/readfile`
  (executor); di Studio config tidak persisten.

### Modul lanjutan
ThorUI sekarang 16,677 baris satu file (WindUI src 15.755 baris di sekitar
60 file; perbandingan ukuran saja, bukan klaim runtime setara). Modul daftar
dengan pencarian, seleksi, tambah/hapus, dan callback:

- `ThorUI.LeaderboardUI.Create(parent, { Items, SortByValue, OnSelect })`
- `ThorUI.ShopUI.Create(parent, { Items })` — item memakai `Price`
- `ThorUI.QuestUI.Create(parent, { Items })` — item memakai `Progress`
- `ThorUI.AchievementUI.Create(parent, { Items })` — item memakai `Points`
- `ThorUI.ServerBrowser.Create(parent, { Items, OnSelect })` — `Players`
- `ThorUI.NotificationCenter.Create(parent, { Items })` — `Unread`
- `ThorUI.InventoryUI.Create(parent, { Items })` — `Count`

Semua mengembalikan objek dengan `Refresh/Select/Add/Remove/SetItems/Find/
Count/Clear/SetTitle/SetVisible/Show/Hide/Destroy`. Contoh pemakaian ada di
tab "Modul" pada `example.lua`. Parent yang cocok misalnya `Tab.Page`.

## Beda jujur dari WindUI
- Icon lucide/geist/craft/solar bukan aset gambar asli WindUI — dipetakan ke
  glyph Unicode (⚙ ⚡ 🔒 ...). Untuk ikon gambar pakai `rbxassetid://`.
- Acrylic adalah transparansi, bukan blur asli (Roblox GUI tidak menyediakan
  backdrop blur untuk ScreenGui biasa).
- Key service bawaan tidak terhubung ke API platoboost/panda/luarmor —
  butuh validator/custom service (lihat KeySystem di atas).
- Theme switch mewarnai ulang elemen yang sudah dibuat dengan menukar warna
  tema lama → baru; warna custom non-tema tidak berubah.
