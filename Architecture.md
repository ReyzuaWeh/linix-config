# Arsitektur Konfigurasi NixOS

Dokumen ini menjelaskan struktur repositori konfigurasi NixOS (flakes + Home Manager)
untuk mesin `linix-os` dengan dualboot (GRUB).

## 1. Prinsip Desain

- **Satu entry point**: semua konfigurasi dirakit dari `flake.nix`.
- **Satu modul = satu tanggung jawab**: tiap file hanya mengurus satu hal.
- **Pisah sistem vs user**: level sistem di `modules/nixos`, level user di `modules/home`.
- **Host hanya perakit**: `hosts/linix-os` berisi hal spesifik mesin dan daftar modul yang aktif.
- **Opt-in lewat opsi**: tiap modul punya `my.nixos.<nama>.enable` / `my.home.<nama>.enable`.

## 2. Struktur Direktori

```
.
├── flake.nix                       # entry point: inputs + outputs
├── flake.lock
├── Architecture.md
├── hosts/
│   └── linix-os/
│       ├── default.nix             # perakit: import modul + set flag enable
│       └── hardware-configuration.nix
├── modules/
│   ├── nixos/                      # modul level sistem
│   │   ├── default.nix             # agregator semua modul nixos
│   │   ├── nix-settings.nix        # flakes, allowUnfree, stateVersion
│   │   ├── boot.nix                # GRUB EFI + os-prober, modul kernel
│   │   ├── networking.nix          # hostname, firewall, NetworkManager
│   │   ├── bluetooth.nix           # Bluetooth + blueman
│   │   ├── hardware.nix            # graphics, upower, TLP/power, fwupd, thermald
│   │   ├── audio.nix               # PipeWire, rtkit
│   │   ├── localization.nix        # timezone, locale
│   │   ├── desktop.nix             # greetd, niri, portal, libinput, session vars
│   │   ├── services.nix            # cron, printing, udisks2, polkit, droidcam
│   │   ├── shell.nix               # bash + direnv
│   │   ├── users.nix               # akun user "raj"
│   │   ├── packages.nix            # paket sistem + fonts
│   │   ├── docker.nix              # virtualisation.docker
│   │   ├── gaming.nix              # steam
│   │   ├── devops.nix              # nomad (opsional, default mati)
│   │   ├── home-manager.nix        # integrasi Home Manager
│   │   └── niri/config.kdl         # konfigurasi niri
│   └── home/                       # modul level user (Home Manager)
│       ├── default.nix
│       ├── shell.nix               # env var user (XDG_CONFIG_HOME)
│       ├── git.nix
│       ├── desktop-apps.nix        # XDG user dirs
│       └── editors/
│           ├── default.nix         # toolchain LSP bersama (ts/vue/astro/nil/...)
│           ├── zed.nix             # Zed + extensions (AKTIF)
│           ├── helix.nix           # Helix (AKTIF)
│           ├── helix-config/       # config.toml (keymap ala VS Code) + languages.toml
│           ├── vscode.nix          # VSCode (opsional, default MATI)
│           ├── neovim.nix          # Neovim (opsional, default MATI)
│           └── nvim/               # config Lua Neovim
├── home/
│   └── raj.nix                     # entry Home Manager user "raj"
├── overlays/
│   └── default.nix                 # overlay nix-vscode-extensions
└── assets/                         # aset statis (tema GRUB, wallpaper, dll)
```

## 3. Alur Evaluasi

```
flake.nix
  └─ nixosConfigurations.linix-os
        ├─ { nixpkgs.overlays = import ./overlays }
        ├─ hosts/linix-os
        │     ├─ hardware-configuration.nix
        │     └─ modules/nixos/*
        └─ home-manager.nixosModules.home-manager
              └─ home/raj.nix
                    └─ modules/home/*
```

Home Manager dipasang sebagai **modul NixOS**, jadi satu perintah mengupdate sistem
dan user sekaligus:

```bash
sudo nixos-rebuild switch --flake .#linix-os
```

## 4. Peran Tiap Bagian

| Bagian | Peran |
|---|---|
| `flake.nix` | Deklarasi inputs (nixpkgs, home-manager, nix-vscode-extensions, tema GRUB) dan merakit `nixosConfigurations` |
| `overlays/` | Overlay paket (mis. `pkgs.vscode-marketplace`) |
| `hosts/linix-os` | Konfigurasi spesifik mesin + daftar modul aktif |
| `modules/nixos` | Modul sistem yang reusable |
| `modules/home` | Modul user (shell, git, editor, XDG) |
| `home/raj.nix` | Menentukan modul Home Manager yang aktif untuk user |
| `assets/` | Berkas statis (tema GRUB, gambar) |

## 5. Dualboot dan GRUB

Ditangani di `modules/nixos/boot.nix`:

- GRUB sebagai bootloader (EFI), `device = "nodev"`.
- `useOSProber = true` agar OS lain terdeteksi.
- Tema GRUB diambil dari input flake `honkai-railway-grub-theme`.
- Modul kernel `v4l2loopback` untuk DroidCam diaktifkan di sini.

## 6. Migrasi Editor

### VS Code → Zed

| VSCode (lama) | Zed (baru) |
|---|---|
| extension `astro-build.astro-vscode` | extension Zed `astro` |
| extension `vue.volar` | extension Zed `vue` |
| extension `jnoortheen.nix-ide` | extension Zed `nix` (memakai `nil`) |
| TypeScript/JavaScript/React | dukungan bawaan Zed (tanpa extension) |
| setting Nix (`nixd`, `nixfmt`) | `languages.Nix` + `extraPackages = [ nil ]` |

Zed dikonfigurasi lewat `programs.zed-editor` (Home Manager) sehingga extension
di-install otomatis saat startup dan `settings.json` dikelola deklaratif.

> Catatan bug lama: profil VSCode merujuk `nixosConfigurations.raj`, sedangkan
> konfigurasi flake bernama `linix-os`. Sudah diperbaiki menjadi `linix-os` di
> `modules/home/editors/vscode.nix` (modul ini default mati).

### Neovim → Helix

Neovim dan config Lua-nya dipindah ke `modules/home/editors/neovim.nix` dan tetap
ada sebagai modul opsional (default mati). Editor utama sekarang Helix dengan
keymap yang meniru default Visual Studio Code.

### Micro (TUI rasa VS Code)

Untuk pengalaman VSCode di terminal, `micro` ditambahkan sebagai modul opsional
(`modules/home/editors/micro.nix`, default aktif). Micro bersifat **non-modal**
sehingga shortcut-nya sudah mirip VSCode (`Ctrl+S` save, `Ctrl+F` find, `Ctrl+Z`
undo, `Ctrl+Y` redo, `Alt+↑/↓` geser baris). Tambahan di `micro/bindings.json`:
`Ctrl+G` go-to-line, `Ctrl+D` select next occurrence.

- Tema: `one-dark` (senada Zed).
- LSP memakai **server yang sama** dengan Helix/Zed (tanpa instal server baru):
  `nil`, `typescript-language-server`, `vue-language-server`, `astro-ls`, `taplo`.
- Filetype ekstra via `micro/syntax/`: `jsx` (include javascript) dan `astro`
  (include html), karena micro belum punya syntax bawaan untuk keduanya.
- Plugin LSP di-vendor di `micro/plug/lsp` (`AndCake/micro-plugin-lsp`).

Keterbatasan plugin LSP micro: hanya hover/definition/completion/format/references,
**tanpa** diagnostics/rename/code-action. Untuk VSCode penuh tetap pakai Zed.
`$EDITOR` tidak diubah.

## 7. Matriks Language Server

| Bahasa | Zed | Helix | Paket |
|---|---|---|---|
| TypeScript / JavaScript / React | bawaan | `typescript-language-server` | `typescript-language-server` |
| Vue | extension `vue` | `vue-language-server` | `vue-language-server` |
| Astro | extension `astro` | `astro-ls` | `astro-language-server` |
| Nix | extension `nix` (`nil`) | `nil` | `nil` + `nixfmt` |
| TOML | extension `toml` | `taplo` | `taplo` |

Micro memakai ulang server yang sama (kolom Helix) lewat plugin LSP.

## 8. Keymap Helix ala VS Code

Helix bersifat modal dan tidak punya file tree / terminal terintegrasi, jadi
sebagian pemetaan memakai substitusi terdekat. Lihat
`modules/home/editors/helix-config/config.toml`.

| VS Code | Helix | Aksi |
|---|---|---|
| `Ctrl+S` | `Ctrl+S` | Save |
| `Ctrl+P` | `Ctrl+P` | Quick Open (file picker) |
| `Ctrl+Shift+P` | `Ctrl+Shift+P` | Command Palette |
| `Ctrl+Shift+F` | `Ctrl+Shift+F` | Search in files (global search) |
| `Ctrl+F` | `Ctrl+F` | Find |
| `Ctrl+B` | `Ctrl+B` | "Sidebar" (file picker) |
| `Ctrl+Shift+E` | `Ctrl+Shift+E` | Explorer (file picker) |
| `Ctrl+T` | `Ctrl+T` | Go to symbol in workspace |
| `Ctrl+Shift+O` | `Ctrl+Shift+O` | Go to symbol in file |
| `Ctrl+G` | `Ctrl+G` | Go to line |
| `Ctrl+C` | `Ctrl+C` | Copy line |
| `Ctrl+X` | `Ctrl+X` | Cut line |
| `Ctrl+V` | `Ctrl+V` | Paste |
| `Ctrl+Z` / `Ctrl+Y` | `Ctrl+Z` / `Ctrl+Y` | Undo / Redo |
| `Ctrl+A` | `Ctrl+A` | Select all |
| `Ctrl+D` | `Ctrl+D` | Add next occurrence |
| `Ctrl+Shift+K` | `Ctrl+Shift+K` | Delete line |
| `Ctrl+/` | `Ctrl+/` | Toggle line comment |
| `Alt+↑` / `Alt+↓` | `Alt+↑` / `Alt+↓` | Move line up/down |
| `F2` | `F2` | Rename symbol |

**Konflik yang disadari** (VS Code menang): `Ctrl+B`/`Ctrl+F` menggantikan
`page-up`/`page-down` Helix (masih bisa via tombol `PageUp`/`PageDown`),
`Ctrl+D` menggantikan half-page-down, dan `Ctrl+A`/`Ctrl+X` menggantikan
increment/decrement. Save dari insert mode dilakukan via `<esc>` lalu `Ctrl+S`.

## 9. Desktop & Perangkat Eksternal (niri)

Konfigurasi niri ada di `modules/nixos/niri/config.kdl`, di-`source` ke
`/etc/nixos/...niri/config.kdl` oleh `modules/nixos/desktop.nix`. Semua shortcut
lama dipertahankan; berikut tambahannya.

**Input & perangkat eksternal**

- `keyboard`: repeat cepat (`repeat-delay 250`, `repeat-rate 40`).
- `touchpad`: `dwt` (mati saat mengetik) + `disabled-on-external-mouse`
  (otomatis mati saat mouse eksternal dicolok).
- `switch-events.lid-close`: lock layar saat lid ditutup.
- `cursor`: sembunyikan kursor saat mengetik & setelah 1 detik idle.

**Tampilan (ringan)**

- `prefer-no-csd` + window-rule sudut membulat (`geometry-corner-radius 10`,
  `clip-to-geometry true`).

**Idle & mata**

- `swayidle`: lock setelah 5 menit, matikan display setelah 10 menit, lock
  sebelum sleep.
- `wlsunset`: night light hangat (`-t 4000 -T 6500`).

**Manajemen perangkat (startup + bind)**

- Tray GUI ringan: `blueman-applet` (Bluetooth) & `nm-applet` (Wi‑Fi).
- TUI Rust: `bluetui` (Bluetooth) & `impala` (Wi‑Fi).
- Bind baru: `Mod+Shift+B` → bluetui, `Mod+Shift+W` → impala, `Mod+E` → yazi.

Paket terkait ditambahkan di `modules/nixos/packages.nix`; autentikasi lock via
`security.pam.services.swaylock` di `desktop.nix`.

## 10. Konvensi

- Nama file huruf kecil dengan tanda hubung (`nix-settings.nix`).
- Tiap modul `modules/*` mengekspor opsi `enable`.
- Jangan taruh paket sistem di `home/` atau sebaliknya.
- Commit `flake.lock`; update dengan `nix flake update` lalu uji sebelum switch.
- Uji dulu dengan `nixos-rebuild build --flake .#linix-os` atau `dry-activate`.

## 11. Alur Kerja Perubahan

1. Edit atau tambah modul di `modules/`.
2. Aktifkan di `hosts/linix-os/default.nix` atau `home/raj.nix`.
3. `nix flake check` lalu `nixos-rebuild build --flake .#linix-os`.
4. `sudo nixos-rebuild switch --flake .#linix-os`.
5. Commit; rollback bila perlu lewat generasi GRUB.

## 12. Status Refactor

- [x] Pecah `configuration.nix`/`home.nix` besar menjadi modul per topik
- [x] Pindahkan hal spesifik mesin ke `hosts/linix-os`
- [x] Buat `default.nix` agregator di tiap folder modul
- [x] Pindahkan overlay ke `overlays/`
- [x] Migrasi VS Code → Zed dan Neovim → Helix (dengan keymap ala VS Code)
- [x] Tambah micro sebagai editor TUI non-modal rasa VS Code (reuse LSP yang ada)
- [x] Upgrade niri: perangkat eksternal, tampilan bersih, idle, night light
- [ ] Pindahkan tema GRUB dan aset lokal ke `assets/` (saat ini tema dari input flake)
