# Neon Arcade — tema gelap neon untuk Herdr

![Neon Arcade — layout Herdr bertema gelap neon dengan 24 sprite pixel-art](preview.png)

Tema **dark tapi fun** untuk aplikasi desktop [Herdr](https://herdr.dev) (diuji di v0.1.21): ungu gelap dengan aksen pink, cyan, mint, dan kuning; font terminal & UI **OpenMono Nerd**; dan **24 sprite pixel-art 8×8 yang beranimasi** di sidebar penuh maupun rail yang dilipat.

Semua sprite bergerak dengan animasi idle masing-masing (ghost melayang & kedip, heart berdetak, pacman chomp, fire berkedip, torii lenteranya menyala, dan seterusnya):

![24 sprite pixel-art beranimasi](assets/sprites.webp)

## Isi repo

| Path | Isi |
| --- | --- |
| `themes/neon.json` | Theme `neon` untuk Herdr: canvas `#0b0718`, chrome `#150e2b`, surface `#1b1236`, accent `#ff5cc8`, ring `#4bf0e6`, plus 16 warna ANSI. |
| `themes/opencode/neon-arcade.json` | Tema custom OpenCode V2 (`base` lengkap + hue ramp `dark`) dengan palet Neon Arcade. |
| `themes/omp/neon-arcade.json` | Tema custom omp / oh-my-pi (semua token warna, ANSI 16, symbol preset `nerd`). |
| `themes/hermes/neon-arcade.yaml` | Skin Hermes untuk CLI, TUI, dan desktop (44 token warna, spinner, branding, banner neon). |
| `themes/ghostty/neon-arcade` | Tema Ghostty: background `#100a20`, cursor pink, selection ungu, 16 warna ANSI. |
| `themes/windows-terminal/neon-arcade.json` | Skema warna Windows Terminal (PowerShell di Windows): background, cursor, selection, 16 ANSI. |
| `themes/powershell/neon-arcade.ps1` | Warna syntax PSReadLine untuk PowerShell 7+. |
| `themes/ghostty/shaders/neon-arcade-crt.glsl` | Shader CRT Ghostty: scanline fosfor, aperture grille RGB, bloom, vignette, flicker halus saat fokus. |
| `themes/starship/starship.toml` | Prompt Starship Neon Arcade: dua baris `╭─`/`╰─❯`, palette `neon_arcade`, modul git/bahasa/waktu. |
| `themes/zsh/neon-arcade.zsh` | Warna `LS_COLORS`, menu completion zsh, dan `FZF_DEFAULT_OPTS` (di-source dari `~/.zshrc`). |
| `themes/tmux/neon-arcade.conf` | Tema tmux: status bar, chip sesi pink, window aktif cyan, border cyan, mode ungu. |
| `themes/btop/neon-arcade.theme` | Tema btop: box border ungu, grafik & meter gradasi neon. |
| `themes/zed/neon-arcade.json` | Tema Zed "Neon Arcade": 140 token UI + syntax, terminal ANSI Neon Arcade. |
| `themes/neovim/neon-arcade.lua` + `plugins-neon-arcade.lua` + `lualine-neon-arcade.lua` | Colorscheme Neovim (LazyVim), spec aktivasi, dan tema lualine. |
| `themes/lazygit/neon-arcade.yml` | Blok `gui.theme` lazygit (border, selection, diff, commit). |
| `themes/yazi/theme.toml` | Override parsial tema Yazi. |
| `themes/fastfetch/config.jsonc` | Config fastfetch: logo macOS kecil berwarna neon, key/title/output neon. |
| `themes/iterm2/neon-arcade.json` + `.itermcolors` | Dynamic profile iTerm2 dan preset warna yang bisa diimpor. |
| `assets/neon-arcade-wallpaper.png` + `.svg` | Wallpaper desktop 5K (5120×2880) dengan sprite pixel-art repo dan grid arcade neon. |
| `layouts/neon-arcade.json` + `.svg` | Layout `neon-arcade` (clone dari layout `main` v0.1.21) dengan empat blok sidebar memakai mod `arcade-side`. |
| `mods/arcade-side/` | Clone dari `sheet-side` v0.1.21: daftar Spaces + Agents, menu klik kanan, dan **Sprite picker** 6×4. Kode: `main.js`, `spaces.js`, `menus.js`, `agents.js`, `sidebar.js`. |
| `mods/arcade-side/pixels/` | 24 sprite: 52 SVG (base + frame animasi), 48 animated WebP (16 px untuk sidebar, 18 px untuk rail), dan `build.mjs` untuk rebuild. |
| `fonts/` | OpenMono Nerd v1.002 (Regular, Bold, Italic, BoldItalic) — SIL OFL 1.1; lisensi ikon Nerd Fonts ada di `fonts/licenses/`. |
| `assets/sprites.webp` | Showcase animasi 24 sprite untuk README. |
| `preview.png` | Banner preview. |
| `scripts/build-showcase.mjs` | Pembuat `assets/sprites.webp`. |
| `RECIPE.md` | Brief teknis (bahasa Inggris) untuk membangun ulang layout + mod dari nol. |

## Install lewat AI agent (copy-paste prompt)

Salin prompt di bawah ke AI agent yang bisa menjalankan perintah shell (Claude Code, OpenCode, Codex, dll.):

```text
Pasang tema "Neon Arcade" untuk aplikasi desktop Herdr di komputermu dari repo GitHub ini:
https://github.com/kallcyte/herdr-neon-arcade

Langkah:
1. Clone repo ke folder sementara:
   git clone --depth 1 https://github.com/kallcyte/herdr-neon-arcade.git /tmp/herdr-neon-arcade
2. Tentukan home Herdr: ${HERDR_APP_HOME:-$HOME/.config/herdr-app}. Kalau foldernya belum ada, berhenti dan minta saya membuka Herdr dulu.
3. Salin ke home tersebut tanpa menimpa file lain:
   - themes/neon.json                                -> themes/neon.json
   - layouts/neon-arcade.json, layouts/neon-arcade.svg -> layouts/
   - mods/arcade-side/                               -> mods/arcade-side/  (kecuali folder .git)
   - fonts/                                          -> fonts/
   Kalau themes/neon.json, layouts/neon-arcade.json, atau mods/arcade-side/ sudah ada, backup dulu ke nama yang sama + akhiran .bak. Jangan menyentuh layout atau mod lain (main.json, sheet-side, sheet-tabs, files, changes), settings.json, maupun shared.json.
4. Jalankan verifikasi dengan CLI herdr-app (biasanya di PATH, ~/.local/bin/herdr-app, atau ~/Applications/Herdr.app):
   - herdr-app check <home>/mods/arcade-side   (harus "check passed")
   - herdr-app do layout.switch '{"name":"neon-arcade"}'
   - herdr-app status                          (layout harus "neon-arcade", errors harus kosong)
5. Kalau ada error atau font belum terbaca, laporkan atau sarankan restart Herdr; jangan ubah kode mod tanpa menjelaskannya.

Setelah selesai, beri tahu saya: layout lama bisa dikembalikan dengan ctrl+shift+l, dan klik kanan sebuah space -> Sprite untuk memilih sprite.
```

English version:

```text
Install the "Neon Arcade" theme for the Herdr desktop app on my computer from this GitHub repo:
https://github.com/kallcyte/herdr-neon-arcade

Steps:
1. Clone the repo to a temporary folder:
   git clone --depth 1 https://github.com/kallcyte/herdr-neon-arcade.git /tmp/herdr-neon-arcade
2. Find the Herdr home: ${HERDR_APP_HOME:-$HOME/.config/herdr-app}. If it does not exist, stop and ask me to open Herdr first.
3. Copy these into the Herdr home without touching other files:
   - themes/neon.json                                  -> themes/neon.json
   - layouts/neon-arcade.json, layouts/neon-arcade.svg -> layouts/
   - mods/arcade-side/                                 -> mods/arcade-side/  (skip .git)
   - fonts/                                            -> fonts/
   If themes/neon.json, layouts/neon-arcade.json, or mods/arcade-side/ already exist, back them up to the same name with a .bak suffix first. Do not touch other layouts or mods (main.json, sheet-side, sheet-tabs, files, changes), settings.json, or shared.json.
4. Verify with the herdr-app CLI (usually on PATH, at ~/.local/bin/herdr-app, or in ~/Applications/Herdr.app):
   - herdr-app check <home>/mods/arcade-side   (must print "check passed")
   - herdr-app do layout.switch '{"name":"neon-arcade"}'
   - herdr-app status                          (layout must be "neon-arcade", errors empty)
5. If anything errors or the font is not picked up, report it or suggest restarting Herdr; do not edit mod code without explaining why.

When done, tell me that ctrl+shift+l switches back to my previous layout and that right-clicking a space -> Sprite picks a sprite.
```

## Install manual

```sh
git clone --depth 1 https://github.com/kallcyte/herdr-neon-arcade.git /tmp/herdr-neon-arcade
H="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"

mkdir -p "$H/themes" "$H/layouts" "$H/mods" "$H/fonts"
cp /tmp/herdr-neon-arcade/themes/neon.json "$H/themes/"
cp /tmp/herdr-neon-arcade/layouts/neon-arcade.json /tmp/herdr-neon-arcade/layouts/neon-arcade.svg "$H/layouts/"
cp -R /tmp/herdr-neon-arcade/mods/arcade-side "$H/mods/"
cp -R /tmp/herdr-neon-arcade/fonts/. "$H/fonts/"

herdr-app check "$H/mods/arcade-side"
herdr-app do layout.switch '{"name":"neon-arcade"}'
herdr-app status
```

> Perintah `cp` di atas menimpa file dengan nama yang sama. Kalau `themes/neon.json`, `layouts/neon-arcade.json`, atau `mods/arcade-side/` sudah ada, backup dulu.

Herdr memuat perubahan mod secara live dalam ~1 detik; layout langsung aktif setelah `layout.switch`. Untuk kembali, tekan `ctrl+shift+l` atau jalankan `herdr-app do layout.switch '{"name":"main"}'`. Untuk uninstall, hapus file yang disalin.

## Tema senada untuk OpenCode, omp, Hermes, dan terminal

Palet Neon Arcade yang sama juga tersedia untuk OpenCode, omp (oh-my-pi), Hermes, Ghostty, dan PowerShell/Windows Terminal di folder `themes/` repo ini:

| Aplikasi | File | Format |
| --- | --- | --- |
| OpenCode (diuji v2.4.4) | `themes/opencode/neon-arcade.json` | Tema custom V2: `base` lengkap + `dark.hue` (8 hue ramp × 9 langkah + alias `accent`, `interactive`, `neutral`) |
| omp / oh-my-pi (diuji v19.7.1) | `themes/omp/neon-arcade.json` | Tema custom JSON: semua token warna wajib + opsional, `terminal.ansi` 16 warna, `symbols.preset: nerd` |
| Hermes | `themes/hermes/neon-arcade.yaml` | Skin YAML untuk CLI/TUI/desktop: 44 token warna, spinner, branding, `banner_logo` + `banner_hero` |
| Ghostty (diuji v1.4.0) | `themes/ghostty/neon-arcade` | Tema Ghostty: background `#100a20`, cursor `#ff5cc8`, selection `#3d2a78`, 16 warna ANSI |
| Windows Terminal (PowerShell di Windows) | `themes/windows-terminal/neon-arcade.json` | Skema warna Windows Terminal: background, cursor, selection, 16 warna ANSI |
| PowerShell 7+ | `themes/powershell/neon-arcade.ps1` | Warna syntax PSReadLine (command, string, number, comment, error, selection) |
| Ghostty CRT shader (v1.4.0) | `themes/ghostty/shaders/neon-arcade-crt.glsl` | Shader Shadertoy-style: scanline, aperture grille, bloom, vignette, chromatic fringe tipis, flicker saat fokus |
| Starship (v1.24.0) | `themes/starship/starship.toml` | Prompt dua baris `╭─`/`╰─❯` dengan palette `neon_arcade`; semua simbol modul asli dipertahankan |
| zsh + fzf (fzf 0.74.5) | `themes/zsh/neon-arcade.zsh` | `LS_COLORS`, warna menu completion zsh, `FZF_DEFAULT_OPTS` |
| tmux (v3.8) | `themes/tmux/neon-arcade.conf` | Status bar, chip sesi pink, window aktif cyan, border cyan, mode ungu; plugin tpm + tmux-sensible tetap |
| btop (v1.4.8) | `themes/btop/neon-arcade.theme` | Tema btop 40 kunci warna dengan gradasi neon |
| Zed (v1.29.3) | `themes/zed/neon-arcade.json` | Tema family "Neon Arcade" (dark): 140 kunci UI + 46 kunci syntax + 16 ANSI |
| Neovim (v0.12.6, LazyVim 13) | `themes/neovim/neon-arcade.lua`, `plugins-neon-arcade.lua`, `lualine-neon-arcade.lua` | Colorscheme lengkap (UI, syntax, Treesitter, LSP, diagnostics, plugin LazyVim) + tema lualine |
| lazygit (v0.66.2) | `themes/lazygit/neon-arcade.yml` | Blok `gui.theme` untuk `~/Library/Application Support/lazygit/config.yml` |
| Yazi (v26.9.1) | `themes/yazi/theme.toml` | Override parsial `theme.toml` (mgr, tabs, mode, status, which, confirm, spot, notify, pick, input, cmp, tasks, help) |
| fastfetch (v2.70.0) | `themes/fastfetch/config.jsonc` | Config dengan logo macOS kecil berwarna neon dan warna key/title/output/separator |
| iTerm2 | `themes/iterm2/neon-arcade.json`, `themes/iterm2/neon-arcade.itermcolors` | Dynamic profile dan preset `.itermcolors` (background `#100a20`, ANSI Neon Arcade) |
| Wallpaper desktop | `assets/neon-arcade-wallpaper.png` (5K) / `.svg` | Latar gelap dengan area ikon yang lapang dan 24 sprite pixel-art |

Warnanya sama dengan Herdr: canvas `#0b0718`, background terminal `#100a20`, chrome `#150e2b`, surface `#1b1236`, popover `#1f1540`, border `#2e2159`, teks `#ece7ff`, accent pink `#ff5cc8`, cyan `#4bf0e6`, mint `#5df2a0`, kuning `#ffd866`, ungu `#d57bff`, biru `#61b8ff`, merah `#ff6188`.

### Install manual

```sh
git clone --depth 1 https://github.com/kallcyte/herdr-neon-arcade.git /tmp/herdr-neon-arcade

# OpenCode: salin tema, lalu set "theme": { "name": "neon-arcade", "mode": "dark" } di ~/.config/opencode/cli.json
# (atau pilih neon-arcade lewat Ctrl+P → Open settings → Theme)
mkdir -p ~/.config/opencode/themes
cp /tmp/herdr-neon-arcade/themes/opencode/neon-arcade.json ~/.config/opencode/themes/

# omp (oh-my-pi)
mkdir -p ~/.omp/agent/themes
cp /tmp/herdr-neon-arcade/themes/omp/neon-arcade.json ~/.omp/agent/themes/
omp config set theme.dark neon-arcade
omp config set theme.light neon-arcade

# Hermes (CLI, TUI, desktop)
mkdir -p ~/.hermes/skins
cp /tmp/herdr-neon-arcade/themes/hermes/neon-arcade.yaml ~/.hermes/skins/
hermes skin use neon-arcade

# Ghostty
mkdir -p ~/.config/ghostty/themes
cp /tmp/herdr-neon-arcade/themes/ghostty/neon-arcade ~/.config/ghostty/themes/
# lalu set "theme = neon-arcade" di ~/.config/ghostty/config

# Windows Terminal + PowerShell (Windows)
# 1. Tambahkan themes/windows-terminal/neon-arcade.json ke array "schemes" di settings.json Windows Terminal.
# 2. Set "colorScheme": "Neon Arcade" di profil PowerShell.
# 3. Tambahkan baris ini ke $PROFILE PowerShell:
#    . "C:\path\ke\herdr-neon-arcade\themes\powershell\neon-arcade.ps1"

# ── Terminal, shell, editor (1–8) ────────────────────────────────────────────
# 1. Ghostty CRT shader
mkdir -p ~/.config/ghostty/shaders
cp /tmp/herdr-neon-arcade/themes/ghostty/shaders/neon-arcade-crt.glsl ~/.config/ghostty/shaders/
#    tambahkan ke ~/.config/ghostty/config:
#    custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl

# 2. Starship prompt + warna zsh (LS_COLORS, completion, fzf)
cp /tmp/herdr-neon-arcade/themes/starship/starship.toml ~/.config/starship.toml
mkdir -p ~/.config/neon-arcade
cp /tmp/herdr-neon-arcade/themes/zsh/neon-arcade.zsh ~/.config/neon-arcade/shell.zsh
#    tambahkan ke ~/.zshrc:
#    [[ -f "$HOME/.config/neon-arcade/shell.zsh" ]] && source "$HOME/.config/neon-arcade/shell.zsh"

# 3. tmux
cp /tmp/herdr-neon-arcade/themes/tmux/neon-arcade.conf ~/.tmux.conf
tmux source-file ~/.tmux.conf

# 4. btop
mkdir -p ~/.config/btop/themes
cp /tmp/herdr-neon-arcade/themes/btop/neon-arcade.theme ~/.config/btop/themes/
#    set color_theme = "neon-arcade" di ~/.config/btop/btop.conf

# 5. Zed + Neovim
mkdir -p ~/.config/zed/themes
cp /tmp/herdr-neon-arcade/themes/zed/neon-arcade.json ~/.config/zed/themes/
#    set "theme": { "mode": "dark", "dark": "Neon Arcade" } di ~/.config/zed/settings.json
mkdir -p ~/.config/nvim/colors ~/.config/nvim/lua/plugins ~/.config/nvim/lua/lualine/themes
cp /tmp/herdr-neon-arcade/themes/neovim/neon-arcade.lua ~/.config/nvim/colors/
cp /tmp/herdr-neon-arcade/themes/neovim/plugins-neon-arcade.lua ~/.config/nvim/lua/plugins/neon-arcade.lua
cp /tmp/herdr-neon-arcade/themes/neovim/lualine-neon-arcade.lua ~/.config/nvim/lua/lualine/themes/neon-arcade.lua

# 6. lazygit (macOS)
cp /tmp/herdr-neon-arcade/themes/lazygit/neon-arcade.yml "$HOME/Library/Application Support/lazygit/config.yml"

# 7. yazi + fastfetch
mkdir -p ~/.config/yazi ~/.config/fastfetch
cp /tmp/herdr-neon-arcade/themes/yazi/theme.toml ~/.config/yazi/theme.toml
cp /tmp/herdr-neon-arcade/themes/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc

# 8. iTerm2 (opsional — app belum terpasang di mesin ini)
mkdir -p "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
cp /tmp/herdr-neon-arcade/themes/iterm2/neon-arcade.json "$HOME/Library/Application Support/iTerm2/DynamicProfiles/"
#    atau impor themes/iterm2/neon-arcade.itermcolors lewat Settings → Profiles → Colors → Color Presets → Import

# 9. Wallpaper desktop macOS
mkdir -p ~/Pictures/Neon-Arcade
cp /tmp/herdr-neon-arcade/assets/neon-arcade-wallpaper.png ~/Pictures/Neon-Arcade/
osascript -e 'tell application "Finder" to set desktop picture to POSIX file (POSIX path of (path to home folder) & "Pictures/Neon-Arcade/neon-arcade-wallpaper.png")'

# 10. PowerShell 7+ (jalankan di Windows PowerShell, bukan zsh)
#    Salin themes/powershell/neon-arcade.ps1 ke $HOME\Documents\PowerShell\
#    lalu tambahkan ke $PROFILE:
#    . "$HOME\Documents\PowerShell\neon-arcade.ps1"
#    Tambahkan themes/windows-terminal/neon-arcade.json ke schemes Windows Terminal
#    dan pilih colorScheme "Neon Arcade" pada profil PowerShell.
```

Atau pakai prompt AI agent:

```text
Pasang tema "Neon Arcade" untuk OpenCode, omp, dan Hermes di komputermu dari repo https://github.com/kallcyte/herdr-neon-arcade:
1. Clone repo ke folder sementara: git clone --depth 1 https://github.com/kallcyte/herdr-neon-arcade.git /tmp/herdr-neon-arcade
2. Backup dulu ~/.config/opencode/cli.json, ~/.omp/agent/config.yml, dan ~/.hermes/config.yaml ke nama yang sama + .bak-<timestamp>.
3. Salin tema tanpa menyentuh file lain:
   - themes/opencode/neon-arcade.json -> ~/.config/opencode/themes/neon-arcade.json
   - themes/omp/neon-arcade.json      -> ~/.omp/agent/themes/neon-arcade.json
   - themes/hermes/neon-arcade.yaml   -> ~/.hermes/skins/neon-arcade.yaml
4. OpenCode: ubah key "theme" di ~/.config/opencode/cli.json menjadi {"name":"neon-arcade","mode":"dark"} tanpa menghapus key lain, lalu jalankan: opencode reload
5. omp: jalankan: omp config set theme.dark neon-arcade && omp config set theme.light neon-arcade
6. Hermes: jalankan: hermes skin use neon-arcade
7. Verifikasi: omp config get theme.dark harus "neon-arcade"; hermes skin list harus menandai * neon-arcade; opencode debug config tidak error. Jangan ubah tema atau config lain; laporkan kalau ada error.
```

Catatan:

- Backup dulu config yang disentuh kalau mau mudah kembali.
- **OpenCode**: tema ini hanya punya mode gelap, jadi `"mode": "dark"` membuatnya selalu dipakai. Background utama memakai `#100a20` (background terminal Herdr) supaya menyatu dengan pane di sekitarnya, dengan panel `#1f1540`/`#2a1d52` dan border `#2e2159`. Setelah mengubah `cli.json`, jalankan `opencode reload` atau buka ulang TUI. **Penting:** daftar tema custom di `themes/` hanya dipindai saat TUI OpenCode start — kalau kamu menambah/mengubah file tema saat TUI sudah jalan, tutup penuh lalu buka lagi TUI-nya (sesi tetap tersimpan; `opencode reload` saja tidak cukup). Kalau tidak, TUI akan tetap memakai tema bawaan `opencode` (abu-abu `#080808`/`#141414`/`#202020`).
- **omp**: `theme.dark` dan `theme.light` sama-sama diarahkan ke `neon-arcade` supaya konsisten; kembalikan ke `titanium` / `light` untuk revert. File di `~/.omp/agent/themes/` dipantau dan dimuat ulang saat berubah.
- **Hermes**: `hermes skin use neon-arcade` mengubah `display.skin` di `~/.hermes/config.yaml`; gateway menerapkannya live (~1 detik) ke CLI/TUI/desktop. Untuk revert: `hermes skin use default`. Banner logo, hero, dan spinner arcade aktif di CLI/TUI; desktop memakai palet gelap yang sama.
- **Ghostty**: tema ada di `~/.config/ghostty/themes/neon-arcade`, diaktifkan dengan `theme = neon-arcade` di config Ghostty. Ghostty memuat ulang config secara live; untuk revert, kembalikan baris `theme` ke tema sebelumnya (misalnya `dark:Ethereal,light:Ethereal`). Cek dengan `ghostty +validate-config`.
- **PowerShell/Windows Terminal**: skema Windows Terminal dan warna PSReadLine tidak mengubah profil secara otomatis — salin sesuai langkah di atas. PowerShell di macOS memakai warna terminal Ghostty; file PSReadLine tetap bisa dipakai untuk syntax highlighting di PowerShell 7+.
- **Ghostty CRT shader**: baris `custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl` di `~/.config/ghostty/config` mengaktifkan efek CRT (scanline, aperture grille, bloom, vignette, tanpa warp geometris supaya teks tetap tajam). Ghostty memuat ulang config secara live (`cmd+shift+,` di macOS). Flicker hanya berjalan di pane yang fokus. Untuk mematikan, komentari baris `custom-shader`; kalau edit shader membuat jendela hitam, komentari baris itu lalu reload.
- **Starship + zsh**: `starship.toml` mengganti prompt menjadi `╭─ …` / `╰─❯` dengan palette `neon_arcade`; semua simbol modul dari config lama dipertahankan. `~/.config/neon-arcade/shell.zsh` di-source dari `~/.zshrc` dan hanya mengatur `LS_COLORS`, `list-colors` completion zsh, serta `FZF_DEFAULT_OPTS` — tidak menyentuh PATH, alias, atau tool init. Buka tab shell baru (atau `source ~/.zshrc`) supaya aktif. Revert: kembalikan `~/.config/starship.toml` dan hapus dua baris `neon-arcade/shell.zsh` dari `~/.zshrc`.
- **tmux**: seluruh isi `~/.tmux.conf` diganti versi Neon Arcade (plugin `tpm` + `tmux-sensible` tetap dideklarasikan). Reload dengan `tmux source-file ~/.tmux.conf` atau buka sesi baru. Revert: `cp ~/.tmux.conf.bak-<timestamp> ~/.tmux.conf`.
- **btop**: `color_theme = "neon-arcade"` di `~/.config/btop/btop.conf`; file tema di `~/.config/btop/themes/neon-arcade.theme`. Revert ke `Default`.
- **Zed**: `~/.config/zed/themes/neon-arcade.json` + `"theme": { "mode": "dark", "dark": "Neon Arcade" }` di `~/.config/zed/settings.json`. Restart Zed kalau tema belum muncul. Tema light tidak diubah (tetap Tokyo Night Light kalau kamu kembali ke `mode: "system"`).
- **Neovim**: tiga file baru (tidak ada config lama yang diubah): `colors/neon-arcade.lua`, `lua/plugins/neon-arcade.lua`, `lua/lualine/themes/neon-arcade.lua`. Spec plugin mengarahkan `LazyVim/LazyVim` `opts.colorscheme = "neon-arcade"`; lualine (`theme = "auto"`) otomatis memakai file lualine neon. Revert: hapus tiga file itu (kembali ke tokyonight).
- **lazygit**: `~/Library/Application Support/lazygit/config.yml` (sebelumnya kosong) diisi blok `gui.theme`; kalau kamu punya setting lain, gabungkan blok `gui.theme` saja, jangan timpa seluruh file. Revert: kembalikan file `.bak-<timestamp>`.
- **Yazi**: `~/.config/yazi/theme.toml` parsial; warna yang tidak disebut memakai preset Yazi, jadi aman jika Yazi menambah kunci baru.
- **fastfetch**: `~/.config/fastfetch/config.jsonc` memakai logo `macOS` kecil dengan warna neon. `neofetch` tidak diubah karena output-nya sudah mengikuti palet ANSI terminal (Ghostty/Herdr).
- **iTerm2**: aplikasi iTerm2 belum terpasang di mesin ini, jadi profil belum bisa diaktifkan. File Dynamic Profile sudah disalin ke `~/Library/Application Support/iTerm2/DynamicProfiles/neon-arcade.json`; setelah iTerm2 terpasang, pilih profil **Neon Arcade** di Settings → Profiles, atau impor `themes/iterm2/neon-arcade.itermcolors`.
- **Wallpaper desktop**: `assets/neon-arcade-wallpaper.png` berukuran 5120×2880, disalin ke `~/Pictures/Neon-Arcade/` dan dipasang sebagai wallpaper desktop utama. Versi SVG mandiri juga tersedia untuk diubah ukurannya.
- **PowerShell**: file PSReadLine dan skema Windows Terminal sudah tersedia di `themes/powershell/` dan `themes/windows-terminal/`. PowerShell/Windows Terminal tidak dipasang di Mac ini, jadi belum dapat diterapkan atau diuji di mesin lokal. Di Windows, salin skrip ke `$HOME\Documents\PowerShell\neon-arcade.ps1`, dot-source dari `$PROFILE`, lalu tambahkan skema JSON ke array `schemes` Windows Terminal dan pilih `Neon Arcade` pada profil PowerShell.
- Tema companion ini tidak ikut disalin oleh prompt install Herdr di atas.

## Yang kamu dapatkan

- **Theme `neon`** — `themes/neon.json`. Terminal memakai background `#100a20` dengan ANSI color yang senada; panel dan sidebar memakai turunan ungu gelap (`#0b0718` canvas, `#150e2b` chrome, `#1b1236` surface, `#33246a` selected). Aksen utama pink `#ff5cc8`, cyan `#4bf0e6`, mint `#5df2a0`, kuning `#ffd866`, merah `#ff6188`.
- **Font OpenMono Nerd** — `fonts/` (Regular, Bold, Italic, BoldItalic) otomatis dimuat Herdr dari home `fonts/`, dipakai untuk terminal (`font`) dan UI (`ui_font`). Kalau font belum terbaca, restart Herdr.
- **Sidebar `arcade-side`** —
  - Bar atas: tombol **Search or run** (membuka command palette) dan tombol lipat sidebar.
  - **Spaces**: tiap space memakai sprite di slot 18 px (16 px di sidebar penuh, 18 px di rail). Nama diikuti info git hanya kalau tidak biasa (repo/branch selain `main`/`master`, `↑ahead`, `↓behind`). Worktree muncul di bawah repo-nya, bisa di-drag untuk reorder, dan klik kanan membuka menu.
  - **Rail** (sidebar < 160 px, 76 px di macOS): sel 32 px berisi sprite 18 px dan status glyph `●` (blocked/done) atau `·`.
  - **Agents**: daftar agent sama seperti bawaan `sheet-side`, diwarnai oleh theme (blocked merah, working spinner cyan, done titik mint, idle cincin redup).
  - Footer: pemilih machine dan tombol Settings (titik aksen kalau ada update).
- **Sprite picker** — klik kanan space → **Sprite** membuka grid 6×4 berisi 24 sprite. Klik untuk memilih, atau navigasi dengan panah kiri/kanan lalu Enter; Esc menutup submenu. Pilihan disimpan di `shared.json` (`space.sprites`, per id space) dan menang atas keyword. Menu yang sama juga berisi Rename, New/Open/Remove worktree, dan Close.
- **Animasi idle** — di sidebar dan rail sprite diputar sebagai animated WebP native (loop, tanpa timer/redraw, otomatis pause saat jendela Herdr tidak tampil). Menu dan picker memakai SVG statis frame pertama.

### 24 sprite & gerakannya

| Sprite | Animasi | Keyword nama space |
| --- | --- | --- |
| `ghost` | melayang + kedip | `vibe`, `kall` |
| `invader` | ayun tangan | `invader`, `space` |
| `cat` | kedip + kuping bergerak | `cat`, `kitten`, `meow` |
| `sushi` | goyang | `sushi`, `maki` |
| `footprints` | melangkah | `foot` |
| `house` | lampu pintu menyala | `~`, `home`, `rumah` |
| `note` | bergoyang | `voca`, `phonic`, `note`, `music`, `audio`, `sound` |
| `robot` | antena berkedip | `robot`, `bot` |
| `star` | kilau | `star` |
| `heart` | berdetak | `heart`, `love` |
| `slime` | squish | `slime`, `blob` |
| `smile` | kedip | `smile`, `grin`, `happy`, `joy` |
| `fire` | api berkedip | `fire`, `flame`, `hot`, `burn` |
| `rocket` | api roket menyala | `rocket`, `launch`, `deploy` |
| `flower` | mekar | `flower`, `bloom`, `garden` |
| `penguin` | kedip | `penguin`, `tux`, `linux` |
| `mushroom` | bob | `mushroom`, `shroom`, `fungi`, `mario` |
| `pacman` | chomp | `pacman`, `arcade`, `retro`, `game` |
| `pokeball` | tombol menyala | `pokeball`, `poké`, `monster` |
| `creeper` | menyipit | `creeper`, `minecraft` |
| `eiffel` | kilau | `eiffel`, `paris`, `france` |
| `torii` | lentera menyala | `torii`, `japan`, `tokyo`, `kyoto` |
| `pyramid` | kilau | `pyramid`, `egypt`, `giza`, `cairo` |
| `monas` | api berkobar | `monas`, `jakarta`, `indonesia`, `nusantara` |

Kalau tidak ada keyword yang cocok dan belum ada pilihan manual, sprite dipilih dari hash id space yang stabil — jadi tidak berubah antar sesi.

## Kustomisasi

- **Warna**: edit `themes/neon.json`; Herdr memuat ulang tema secara live. Theme picker di Settings juga bisa menimpa tema per layout.
- **Daftar sprite**: di `mods/arcade-side/spaces.js` — `SPRITES`, `SPRITE_LABELS`, `KEYWORD_SPRITES`, `SPRITE_ROWS` (6), dan `ANIMATED`. Tinggi popup menu ada di `SpaceList.menu` (~372 px untuk 24 sprite; tambah ~33 px tiap baris 6 sprite baru).
- **Animasi**: frame berupa SVG 8×8 (`<nama>.svg` = frame 0, `<nama>-2.svg`, `<nama>-3.svg`, dst.; tiap piksel = satu `<rect>` 1 px dengan warna hex dari palet). Timing loop ada di `LOOPS` dalam `mods/arcade-side/pixels/build.mjs`. Setelah mengubah frame/timing, rebuild WebP:
  ```sh
  node ~/.config/herdr-app/mods/arcade-side/pixels/build.mjs   # butuh img2webp: brew install webp
  node scripts/build-showcase.mjs                              # opsional: perbarui assets/sprites.webp
  ```
  `build.mjs` menulis `<nama>.webp` (128×128, untuk baris 16 px) dan `<nama>-r.webp` (144×144, untuk rail 18 px).
- **Layout**: edit `layouts/neon-arcade.json` — opsi `pane_gaps` (off/4/8/12), `sidebar_button` (rail/hide), `helpers` (show/folded), ukuran node, padding terminal, dan font. Preview untuk Settings ada di `layouts/neon-arcade.svg`.

## Catatan

- Dibuat untuk **Herdr v0.1.21** (macOS). Butuh CLI `herdr-app` di PATH (di mesin ini: `~/.local/bin/herdr-app`).
- `mods/arcade-side/gpui-kit.d.ts` sengaja tidak ikut di repo — file itu dibuat otomatis oleh gpui-shell sesuai versi aplikasi.
- `shared.json` dan `settings.json` tidak disentuh; pilihan sprite tersimpan terpisah di `shared.json` saat kamu memilih lewat menu.
- Kredit: [OpenMono / OpenMono Nerd](https://github.com/anomalyco/openmono) oleh Anomaly (SIL OFL 1.1, disertakan di `fonts/`); 24 sprite pixel art dibuat khusus untuk tema ini; kode sidebar diadaptasi dari mod `sheet-side` bawaan Herdr.
- Repo mengikuti format berbagi Herdr: ada `RECIPE.md` + `preview.png`, jadi bisa ikut muncul di [herdr.dev/layouts](https://herdr.dev/layouts) dengan topik repo `herdr-layout`.
