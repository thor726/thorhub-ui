# Audit ThorUI vs WindUI

Tanggal 12 Desember 2026. Referensi github.com/Footagesus/WindUI, commit d2c9bac.
WindUI src 15.755 baris di sekitar 60 file. ThorUI sekarang 16,677 baris
satu file, ditulis sendiri dengan gaya ThorHub, bukan menyalin source WindUI.
Ukuran ThorUI sudah melewati WindUI src, tetapi itu perbandingan jumlah baris
saja dan bukan bukti perilaku runtime setara.

## Sudah ada di ThorUI

- Window, tab, sidebar section, search, open button, user profile, acrylic, background
- Toggle, slider, dropdown, input, keybind, colorpicker, code, paragraph, button
- Section, divider, space, HStack, VStack, viewport, image, progress bar, group,
  video, label, tooltip
- KeySystem, ConfigManager, dialog, popup, notify, tag, topbar button
- 17 tema termasuk ThorHub, localization, Creator, DynamicShape, Highlighter,
  Acrylic blur, icon registry, animasi, drag/resize, layout, storage, device
- Modul lanjutan: LeaderboardUI, ShopUI, QuestUI, AchievementUI,
  ServerBrowser, NotificationCenter, InventoryUI (pencarian, seleksi,
  tambah/hapus, badge, callback, contoh di tab Modul example.lua)
- SetFont, SetParent, SetNotificationLower, ToggleAcrylic, GetTransparency,
  GetWindowSize, GenerateGUID, ToggleTransparency

## Tetap berbeda, jujur

- Runtime di Roblox/executor belum diuji; yang lolos adalah syntax check
- Icon lucide dan kawan jadi glyph Unicode, bukan aset gambar
- Key service bawaan butuh VerifyUrl/validator resmi dari pengguna
- Colorpicker belum color wheel penuh
- Dropdown belum virtualized scroll
- Search belum panel penuh sekelas WindUI
- Loadstring permanen menunggu izin publish repo thor726/thorhub-ui
- Theme switch menukar warna tema lama ke baru; warna custom non-tema tidak berubah
