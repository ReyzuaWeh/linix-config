# Fresh — Cheat Sheet

Editor TUI non-modal (Rust). Terpasang lewat `modules/home/editors/fresh.nix`
(`pkgs.fresh-editor`). Keymap default: `default`. Keymap `vscode` opsional
(diatur via `active_keybinding_map` di `~/.config/fresh/config.json`).

## Area / Panel (fokus tanpa mouse)

| Area | Aksi | Shortcut |
|------|------|----------|
| Header (tab bar) | Tab berikutnya / sebelumnya | `Ctrl+PgDn` / `Ctrl+PgUp` |
| Header (tab bar) | Geser tab bar kiri / kanan | `Alt+PgDn` / `Alt+PgUp` |
| Header (tab bar) | Daftar & lompat ke tab | `Ctrl+;` atau `Ctrl+P` → `#` |
| Header (tab bar) | Tutup tab | `Alt+W` |
| Footer (menu bar) | Buka/aktifkan menu | `F10` |
| Footer (menu bar) | Langsung ke menu | `Alt+F` `Alt+E` `Alt+V` `Alt+S` `Alt+G` `Alt+H` `Alt+X` |
| Sidebar / Explorer | Fokus ke explorer | `Ctrl+E` |
| Sidebar / Explorer | Kembali ke editor | `Ctrl+E` (saat di explorer) |
| Sidebar / Explorer | Toggle explorer | `Ctrl+B` |
| Sidebar | Section berikutnya / sebelumnya | `Alt+Shift+N` / `Alt+Shift+P` |
| Dock / Terminal | Buka terminal di dock | `` Alt+` `` |
| Dock / Terminal | Toggle utility dock | `Alt+J` |
| Dock / Terminal | Pindah fokus dock ↔ editor | `Alt+O` |
| Split | Split berikutnya / sebelumnya | `Alt+]` / `Alt+[` |

Di dalam menu (`F10`): `←/→` pindah menu, `↑/↓` pilih item, `Enter` eksekusi,
`Esc` tutup.

## Editing umum

| Aksi | Shortcut |
|------|----------|
| Command palette | `Ctrl+P` |
| Quick open file | `Ctrl+P` → ketik nama |
| Goto line | `Ctrl+G` (keymap vscode) |
| Multi-cursor (next match) | `Ctrl+D` (keymap vscode) |
| Toggle comment | `Ctrl+/` (keymap vscode) |
| Hapus baris | `Ctrl+Shift+K` (keymap vscode) |
| Simpan | `Ctrl+S` |
| Find / Replace | `Ctrl+F` / `Ctrl+R` |
| Undo / Redo | `Ctrl+Z` / `Ctrl+Y` |

## Menampilkan semua binding

`Ctrl+P` → **Show Keyboard Shortcuts**. Untuk debug tombol yang tidak terbaca:
**Help → Debug Keyboard Events**.

## Explorer (saat fokus di sidebar)

`Enter` buka, `←`/`→` collapse/expand, `Ctrl+N` file baru,
`Ctrl+Shift+N` folder baru, `F2` rename, `Delete` hapus, `Ctrl+R` refresh.