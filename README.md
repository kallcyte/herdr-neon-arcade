# Neon Arcade — dark & light neon theme for Herdr

![Neon Arcade — dark and light neon Herdr layout with 24 animated pixel-art sprites](preview.png)

A **dark yet fun** theme, now with a **light mode**, for the [Herdr](https://herdr.dev) desktop app (tested on v0.1.21): deep violet (dark) or soft grey-white (light) with pink, cyan, mint, and yellow accents; **OpenMono Nerd** for both terminal and UI fonts; and **24 animated 8×8 pixel-art sprites** in both the expanded sidebar and collapsed rail.

Each sprite has its own idle animation (ghost floats & blinks, heart beats, pacman chomps, fire flickers, torii lantern glows, and more):

![24 animated pixel-art sprites](assets/sprites.webp)

## What's in this repo

| Path | Description |
| --- | --- |
| `themes/neon.json` | Herdr `neon` theme: canvas `#0b0718`, chrome `#150e2b`, surface `#1b1236`, accent `#ff5cc8`, ring `#4bf0e6`, plus 16 ANSI colors. |
| `themes/neon-light.json` | Herdr `neon-light` theme ("Neon Arcade Light"): canvas `#e6e6e6`, chrome `#e6e6e6`, surface `#ffffff`, background `#f2f2f2`, accent `#d91b9b`, ring `#00a6a0`, text `#160e2b`, plus 16 ANSI colors. |
| `themes/opencode/neon-arcade.json` | OpenCode V2 custom theme (full `base` + `dark` hue ramps) using the Neon Arcade palette. |
| `themes/opencode/neon-arcade-light.json` | OpenCode V2 light custom theme (full `base` + `light` hue ramps) using the Neon Arcade Light palette. |
| `themes/omp/neon-arcade.json` | omp / oh-my-pi custom theme (all color tokens, 16 ANSI colors, `nerd` symbol preset). |
| `themes/hermes/neon-arcade.yaml` | Hermes skin for CLI, TUI, and desktop (44 color tokens, spinner, branding, neon banner). |
| `themes/ghostty/neon-arcade` | Ghostty theme: background `#100a20`, pink cursor, purple selection, 16 ANSI colors. |
| `themes/ghostty/neon-arcade-light` | Ghostty light theme: background `#f2f2f2`, foreground `#160e2b`, pink cursor `#d91b9b`, selection `#e2d9f2`, 16 ANSI colors. |
| `themes/windows-terminal/neon-arcade.json` | Windows Terminal color scheme (PowerShell on Windows): background, cursor, selection, 16 ANSI colors. |
| `themes/powershell/neon-arcade.ps1` | PSReadLine syntax colors for PowerShell 7+. |
| `themes/ghostty/shaders/neon-arcade-crt.glsl` | Ghostty CRT shader: phosphor scanlines, RGB aperture grille, bloom, vignette, subtle flicker when focused. |
| `themes/starship/starship.toml` | Neon Arcade Starship prompt: two-line `╭─`/`╰─❯`, `neon_arcade` palette, git/language/time modules. |
| `themes/starship/starship-light.toml` | Neon Arcade Light Starship prompt: same layout using the `neon_arcade_light` palette. |
| `themes/zsh/neon-arcade.zsh` | `LS_COLORS`, zsh completion menu colors, and `FZF_DEFAULT_OPTS` (sourced from `~/.zshrc`). |
| `themes/tmux/neon-arcade.conf` | tmux theme: status bar, pink session chip, cyan active window, cyan borders, purple mode. |
| `themes/btop/neon-arcade.theme` | btop theme: purple box borders, neon gradient graphs & meters. |
| `themes/zed/neon-arcade.json` | Zed "Neon Arcade" theme: 140 UI + syntax tokens, Neon Arcade ANSI terminal. |
| `themes/neovim/neon-arcade.lua` + `plugins-neon-arcade.lua` + `lualine-neon-arcade.lua` | Neovim colorscheme (LazyVim), activation spec, and lualine theme. |
| `themes/lazygit/neon-arcade.yml` | lazygit `gui.theme` block (borders, selection, diff, commits). |
| `themes/yazi/theme.toml` | Partial Yazi theme override. |
| `themes/fastfetch/config.jsonc` | fastfetch config: small neon-colored macOS logo, neon key/title/output. |
| `themes/iterm2/neon-arcade.json` + `.itermcolors` | iTerm2 Dynamic Profile and importable color preset. |
| `themes/limusic/neon-arcade.css` | Limusic Matugen/wallpaper palette stylesheet: Neon Arcade (dark) + Neon Arcade Light (light). |
| `assets/neon-arcade-wallpaper.png` + `.svg` | 5K desktop wallpaper (5120×2880) with the repo's pixel-art sprites and neon arcade grid. |
| `assets/neon-arcade-pixel-city.jpg` | Pixel-art neon city wallpaper (1920×1080), set by the apply scripts. |
| `layouts/neon-arcade.json` + `.svg` | `neon-arcade` layout (clone of `main` v0.1.21) with four sidebar blocks pointing to the `arcade-side` mod. |
| `mods/arcade-side/` | Clone of `sheet-side` v0.1.21: Spaces + Agents lists, right-click menus, and a 6×4 **Sprite picker**. Code: `main.js`, `spaces.js`, `menus.js`, `agents.js`, `sidebar.js`. |
| `mods/arcade-side/pixels/` | 24 sprites: 52 SVGs (base + animation frames), 48 animated WebPs (16 px for sidebar, 18 px for rail), and `build.mjs` to rebuild. |
| `fonts/` | OpenMono Nerd v1.002 (Regular, Bold, Italic, BoldItalic) — SIL OFL 1.1; Nerd Fonts icon licenses live in `fonts/licenses/`. |
| `assets/sprites.webp` | Animated 24-sprite showcase for the README. |
| `preview.png` | Preview banner (dark and light). |
| `scripts/build-showcase.mjs` | Generator for `assets/sprites.webp`. |
| `RECIPE.md` | Technical brief for rebuilding the layout and mod from scratch. |

## Apply to every installed app

`scripts/apply.sh` (Linux, macOS) detects which supported apps you have and applies the dark Neon Arcade theme to each:

```sh
scripts/apply.sh --list        # what was detected
scripts/apply.sh --dry-run     # what would change
scripts/apply.sh               # apply, after one confirmation
scripts/apply.sh ghostty tmux  # only these
scripts/apply.sh --crt         # also enable the Ghostty CRT shader
```

On Windows, use `scripts/apply.ps1` (needs PowerShell 7+). Install the prerequisites, open a new window and clone the repo:

```powershell
winget install Git.Git Microsoft.PowerShell
git clone https://github.com/kallcyte/neon-arcade.git
cd neon-arcade
```

Then run it:

```powershell
pwsh -ExecutionPolicy Bypass -File scripts\apply.ps1 -List
pwsh -ExecutionPolicy Bypass -File scripts\apply.ps1 -DryRun
pwsh -ExecutionPolicy Bypass -File scripts\apply.ps1
pwsh -ExecutionPolicy Bypass -File scripts\apply.ps1 windowsterminal powershell wallpaper
```

Every file they change is first copied to `<file>.bak-<timestamp>`, and running them again changes nothing. Starship, Yazi, fastfetch and Limusic configs that are already Neon Arcade variants are kept unless you pass `--force` (`-Force`). Lines marked `MANUAL` need a hand edit.

| Script | Covers |
| --- | --- |
| `apply.sh` | Herdr, omp, OpenCode, Hermes, Limusic, Ghostty, Starship, bash/zsh, tmux, btop, Zed, Neovim, lazygit, Yazi, fastfetch, iTerm2, wallpaper (Omarchy, macOS) |
| `apply.ps1` | Herdr, omp, OpenCode, Hermes, Limusic, Windows Terminal, PowerShell, Starship, Zed, Neovim, lazygit, Yazi, fastfetch, wallpaper |

Both set `assets/neon-arcade-pixel-city.jpg` (1920×1080) as the wallpaper. Windows Terminal's `settings.json` is rewritten without its comments; the backup keeps them.

## Install via AI agent (copy-paste prompt)

Copy the prompt below into an AI agent that can run shell commands (Claude Code, OpenCode, Codex, etc.):

```text
Install the "Neon Arcade" theme for the Herdr desktop app on my computer from this GitHub repo:
https://github.com/kallcyte/neon-arcade

Steps:
1. Clone the repo to a temporary folder:
   git clone --depth 1 https://github.com/kallcyte/neon-arcade.git /tmp/neon-arcade
2. Find the Herdr home: ${HERDR_APP_HOME:-$HOME/.config/herdr-app}. If it does not exist, stop and ask me to open Herdr first.
3. Copy these into the Herdr home without touching other files:
   - themes/neon.json, themes/neon-light.json          -> themes/  (dark + light)
   - layouts/neon-arcade.json, layouts/neon-arcade.svg -> layouts/
   - mods/arcade-side/                                 -> mods/arcade-side/  (skip .git)
   - fonts/                                            -> fonts/
   If themes/neon.json, themes/neon-light.json, layouts/neon-arcade.json, or mods/arcade-side/ already exist, back them up to the same name with a .bak suffix first. Do not touch other layouts or mods (main.json, sheet-side, sheet-tabs, files, changes), settings.json, or shared.json.
4. Verify with the herdr-app CLI (usually on PATH, at ~/.local/bin/herdr-app, or in ~/Applications/Herdr.app):
   - herdr-app check <home>/mods/arcade-side   (must print "check passed")
   - herdr-app do layout.switch '{"name":"neon-arcade"}'
   - herdr-app status                          (layout must be "neon-arcade", errors empty)
5. If anything errors or the font is not picked up, report it or suggest restarting Herdr; do not edit mod code without explaining why.

When done, tell me that the light theme is available as "neon-light" in Settings → Theme, that ctrl+shift+l switches back to my previous layout and that right-clicking a space -> Sprite picks a sprite.
```

## Manual install

```sh
git clone --depth 1 https://github.com/kallcyte/neon-arcade.git /tmp/neon-arcade
H="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"

mkdir -p "$H/themes" "$H/layouts" "$H/mods" "$H/fonts"
cp /tmp/neon-arcade/themes/neon.json /tmp/neon-arcade/themes/neon-light.json "$H/themes/"
cp /tmp/neon-arcade/layouts/neon-arcade.json /tmp/neon-arcade/layouts/neon-arcade.svg "$H/layouts/"
cp -R /tmp/neon-arcade/mods/arcade-side "$H/mods/"
cp -R /tmp/neon-arcade/fonts/. "$H/fonts/"

herdr-app check "$H/mods/arcade-side"
herdr-app do layout.switch '{"name":"neon-arcade"}'
herdr-app status
```

> The `cp` commands above overwrite files with the same name. If `themes/neon.json`, `themes/neon-light.json`, `layouts/neon-arcade.json`, or `mods/arcade-side/` already exist, back them up first.

Herdr live-reloads mod changes in ~1 second; the layout switches immediately after `layout.switch`. To switch back, press `ctrl+shift+l` or run `herdr-app do layout.switch '{"name":"main"}'`. To uninstall, remove the copied files.

## Matching themes for OpenCode, omp, Hermes, Limusic, and terminals

The same Neon Arcade palette is also available for OpenCode, omp (oh-my-pi), Hermes, Limusic, Ghostty, and PowerShell/Windows Terminal inside this repo's `themes/` folder:

| App | File | Format |
| --- | --- | --- |
| OpenCode (tested v2.4.4) | `themes/opencode/neon-arcade.json` | V2 custom theme: full `base` + `dark.hue` (8 hue ramps × 9 steps + `accent`, `interactive`, `neutral` aliases) |
| OpenCode Light (tested v2.4.4) | `themes/opencode/neon-arcade-light.json` | V2 light custom theme: full `base` + `light.hue` using the Neon Arcade Light palette |
| omp / oh-my-pi (tested v19.7.1) | `themes/omp/neon-arcade.json` | Custom JSON theme: all required + optional color tokens, 16-color `terminal.ansi`, `symbols.preset: nerd` |
| Hermes | `themes/hermes/neon-arcade.yaml` | YAML skin for CLI/TUI/desktop: 44 color tokens, spinner, branding, `banner_logo` + `banner_hero` |
| Limusic (tested v1.5.0) | `themes/limusic/neon-arcade.css` | Matugen/wallpaper palette stylesheet (dark Neon Arcade + light Neon Arcade Light) for `<config>/limusic/matugen.css` |
| Ghostty (tested v1.4.0) | `themes/ghostty/neon-arcade` | Ghostty theme: background `#100a20`, cursor `#ff5cc8`, selection `#3d2a78`, 16 ANSI colors |
| Ghostty Light (tested v1.4.0) | `themes/ghostty/neon-arcade-light` | Ghostty light theme: background `#f2f2f2`, foreground `#160e2b`, cursor `#d91b9b`, selection `#e2d9f2`, 16 ANSI colors |
| Windows Terminal (PowerShell on Windows) | `themes/windows-terminal/neon-arcade.json` | Windows Terminal color scheme: background, cursor, selection, 16 ANSI colors |
| PowerShell 7+ | `themes/powershell/neon-arcade.ps1` | PSReadLine syntax colors (command, string, number, comment, error, selection) |
| Ghostty CRT shader (v1.4.0) | `themes/ghostty/shaders/neon-arcade-crt.glsl` | Shadertoy-style shader: scanlines, aperture grille, bloom, vignette, subtle chromatic fringe, focus-only flicker |
| Starship (v1.24.0) | `themes/starship/starship.toml` | Two-line `╭─`/`╰─❯` prompt with `neon_arcade` palette; keeps all original module symbols |
| Starship Light (v1.24.0) | `themes/starship/starship-light.toml` | Same prompt using the light `neon_arcade_light` palette |
| zsh + fzf (fzf 0.74.5) | `themes/zsh/neon-arcade.zsh` | `LS_COLORS`, zsh completion menu colors, `FZF_DEFAULT_OPTS` |
| tmux (v3.8) | `themes/tmux/neon-arcade.conf` | Status bar, pink session chip, cyan active window, cyan borders, purple mode; keeps `tpm` + `tmux-sensible` |
| btop (v1.4.8) | `themes/btop/neon-arcade.theme` | 40-key btop theme with neon gradients |
| Zed (v1.29.3) | `themes/zed/neon-arcade.json` | "Neon Arcade" theme family (dark): 140 UI keys + 46 syntax keys + 16 ANSI |
| Neovim (v0.12.6, LazyVim 13) | `themes/neovim/neon-arcade.lua`, `plugins-neon-arcade.lua`, `lualine-neon-arcade.lua` | Full colorscheme (UI, syntax, Treesitter, LSP, diagnostics, LazyVim plugins) + lualine theme |
| lazygit (v0.66.2) | `themes/lazygit/neon-arcade.yml` | `gui.theme` block for `~/Library/Application Support/lazygit/config.yml` |
| Yazi (v26.9.1) | `themes/yazi/theme.toml` | Partial `theme.toml` override (mgr, tabs, mode, status, which, confirm, spot, notify, pick, input, cmp, tasks, help) |
| fastfetch (v2.70.0) | `themes/fastfetch/config.jsonc` | Config with a small neon macOS logo and neon key/title/output/separator colors |
| iTerm2 | `themes/iterm2/neon-arcade.json`, `themes/iterm2/neon-arcade.itermcolors` | Dynamic profile and `.itermcolors` preset (`#100a20` background, Neon Arcade ANSI) |
| Desktop wallpaper | `assets/neon-arcade-wallpaper.png` (5K) / `.svg` | Dark backdrop with clean icon space and 24 pixel-art sprites |

Same colors as Herdr: canvas `#0b0718`, terminal background `#100a20`, chrome `#150e2b`, surface `#1b1236`, popover `#1f1540`, border `#2e2159`, text `#ece7ff`, accent pink `#ff5cc8`, cyan `#4bf0e6`, mint `#5df2a0`, yellow `#ffd866`, purple `#d57bff`, blue `#61b8ff`, red `#ff6188`.

### Manual install

Clone the repo once:

```sh
git clone --depth 1 https://github.com/kallcyte/neon-arcade.git /tmp/neon-arcade
```

Each tool below is independent — install only the ones you use, and back up any file you edit or replace. Light-mode variants are covered under [Neon Arcade Light](#neon-arcade-light).

**OpenCode**

```sh
# 1. Copy the theme
mkdir -p ~/.config/opencode/themes
cp /tmp/neon-arcade/themes/opencode/neon-arcade.json ~/.config/opencode/themes/
# 2. Set it in ~/.config/opencode/cli.json (keep other keys):
#      "theme": { "name": "neon-arcade", "mode": "dark" }
#    or pick neon-arcade via Ctrl+P → Open settings → Theme
# 3. Fully quit and reopen the OpenCode TUI so it scans the new theme
#    (custom themes are only scanned at startup; opencode reload alone isn't enough)
```

**omp (oh-my-pi)**

```sh
# 1. Copy the theme
mkdir -p ~/.omp/agent/themes
cp /tmp/neon-arcade/themes/omp/neon-arcade.json ~/.omp/agent/themes/
# 2. Select it for dark and light mode
omp config set theme.dark neon-arcade
omp config set theme.light neon-arcade
# 3. Verify
omp config get theme.dark      # should print "neon-arcade"
```

**Hermes**

```sh
# 1. Copy the skin
mkdir -p ~/.hermes/skins
cp /tmp/neon-arcade/themes/hermes/neon-arcade.yaml ~/.hermes/skins/
# 2. Activate it (applies live to CLI/TUI/desktop)
hermes skin use neon-arcade
# 3. Verify
hermes skin list               # should mark * neon-arcade
```

**Limusic**

```sh
# 1. Copy the stylesheet to Limusic's Matugen CSS path:
#      Linux:   ~/.config/limusic/matugen.css
#      macOS:   ~/Library/Application Support/limusic/matugen.css
#      Windows: %APPDATA%\limusic\matugen.css
mkdir -p ~/.config/limusic
cp /tmp/neon-arcade/themes/limusic/neon-arcade.css ~/.config/limusic/matugen.css
# 2. In Limusic, turn on Settings → Appearance → Wallpaper palette
#    (Limusic only reads the file while this is on, then reloads it live)
```

**Ghostty**

```sh
# 1. Copy the theme
mkdir -p ~/.config/ghostty/themes
cp /tmp/neon-arcade/themes/ghostty/neon-arcade ~/.config/ghostty/themes/
# 2. Set in ~/.config/ghostty/config (keep other lines):
#      theme = neon-arcade
# 3. Validate (Ghostty reloads config live)
ghostty +validate-config
```

**Ghostty CRT shader (optional)**

```sh
# 1. Copy the shader
mkdir -p ~/.config/ghostty/shaders
cp /tmp/neon-arcade/themes/ghostty/shaders/neon-arcade-crt.glsl ~/.config/ghostty/shaders/
# 2. Add to ~/.config/ghostty/config:
#      custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl
# 3. Reload Ghostty's config (cmd+shift+, on macOS)
```

**Starship + zsh**

```sh
# 1. Copy the prompt (back up any existing ~/.config/starship.toml first)
cp /tmp/neon-arcade/themes/starship/starship.toml ~/.config/starship.toml
# 2. Copy the zsh colors (LS_COLORS, completion, fzf)
mkdir -p ~/.config/neon-arcade
cp /tmp/neon-arcade/themes/zsh/neon-arcade.zsh ~/.config/neon-arcade/shell.zsh
# 3. Add to ~/.zshrc:
#      [[ -f "$HOME/.config/neon-arcade/shell.zsh" ]] && source "$HOME/.config/neon-arcade/shell.zsh"
# 4. Activate
exec zsh
```

**tmux**

```sh
# 1. Back up ~/.tmux.conf if it exists, then replace it
cp /tmp/neon-arcade/themes/tmux/neon-arcade.conf ~/.tmux.conf
# 2. Reload
tmux source-file ~/.tmux.conf
```

**btop**

```sh
# 1. Copy the theme
mkdir -p ~/.config/btop/themes
cp /tmp/neon-arcade/themes/btop/neon-arcade.theme ~/.config/btop/themes/
# 2. Set in ~/.config/btop/btop.conf (keep other keys):
#      color_theme = "neon-arcade"
# 3. Restart btop
```

**Zed**

```sh
# 1. Copy the theme
mkdir -p ~/.config/zed/themes
cp /tmp/neon-arcade/themes/zed/neon-arcade.json ~/.config/zed/themes/
# 2. In ~/.config/zed/settings.json set (keep other keys):
#      "theme": { "mode": "dark", "dark": "Neon Arcade" }
# 3. Restart Zed if "Neon Arcade" isn't in the theme picker yet
```

**Neovim (LazyVim)**

```sh
# 1. Copy the colorscheme, plugin spec, and lualine theme
mkdir -p ~/.config/nvim/colors ~/.config/nvim/lua/plugins ~/.config/nvim/lua/lualine/themes
cp /tmp/neon-arcade/themes/neovim/neon-arcade.lua ~/.config/nvim/colors/
cp /tmp/neon-arcade/themes/neovim/plugins-neon-arcade.lua ~/.config/nvim/lua/plugins/neon-arcade.lua
cp /tmp/neon-arcade/themes/neovim/lualine-neon-arcade.lua ~/.config/nvim/lua/lualine/themes/neon-arcade.lua
# 2. Restart Neovim; the plugin spec sets LazyVim colorscheme = "neon-arcade"
```

**lazygit**

```sh
# 1. Copy (or merge the gui.theme block into your existing config):
#      macOS:   ~/Library/Application Support/lazygit/config.yml
#      Linux:   ~/.config/lazygit/config.yml
#      Windows: %APPDATA%\lazygit\config.yml
cp /tmp/neon-arcade/themes/lazygit/neon-arcade.yml "$HOME/Library/Application Support/lazygit/config.yml"
# 2. Open lazygit; the new colors apply immediately
```

**Yazi**

```sh
# 1. Copy the partial theme override (back up any existing file first)
mkdir -p ~/.config/yazi
cp /tmp/neon-arcade/themes/yazi/theme.toml ~/.config/yazi/theme.toml
# 2. Restart Yazi
```

**fastfetch**

```sh
# 1. Copy the config (back up any existing file first)
mkdir -p ~/.config/fastfetch
cp /tmp/neon-arcade/themes/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
# 2. Run it
fastfetch
```

**iTerm2 (macOS, optional)**

```sh
# 1. Copy the Dynamic Profile
mkdir -p "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
cp /tmp/neon-arcade/themes/iterm2/neon-arcade.json "$HOME/Library/Application Support/iTerm2/DynamicProfiles/"
# 2. Select the Neon Arcade profile in Settings → Profiles
#    or import themes/iterm2/neon-arcade.itermcolors via Settings → Profiles → Colors → Color Presets → Import
```

**Windows Terminal + PowerShell 7+ (Windows)**

```sh
# 1. Add the scheme object from themes/windows-terminal/neon-arcade.json to the "schemes" array
#    in Windows Terminal's settings.json (Settings → Open JSON file)
# 2. Set "colorScheme": "Neon Arcade" for your PowerShell profile in Windows Terminal's settings.json
# 3. Copy themes/powershell/neon-arcade.ps1 to $HOME\Documents\PowerShell\neon-arcade.ps1
#    and add to $PROFILE:
#      . "$HOME\Documents\PowerShell\neon-arcade.ps1"
# 4. Open a new PowerShell tab
```

**Desktop wallpaper (macOS)**

```sh
# 1. Copy the 5K wallpaper
mkdir -p ~/Pictures/Neon-Arcade
cp /tmp/neon-arcade/assets/neon-arcade-wallpaper.png ~/Pictures/Neon-Arcade/
# 2. Set it as the desktop picture (the .svg beside it is for resizing)
osascript -e 'tell application "Finder" to set desktop picture to POSIX file (POSIX path of (path to home folder) & "Pictures/Neon-Arcade/neon-arcade-wallpaper.png")'
```

Or use an AI agent prompt:

```text
Install the "Neon Arcade" companion themes from https://github.com/kallcyte/neon-arcade on my computer. Go through the steps below; skip any tool that is not installed (tell me which ones you skipped). Back up every config file you edit or replace to the same name with .bak-<timestamp> first, merge config edits instead of removing unrelated keys, and do not touch unrelated themes or settings.

1. Clone the repo to a temporary folder:
   git clone --depth 1 https://github.com/kallcyte/neon-arcade.git /tmp/neon-arcade

2. OpenCode:
   - Copy themes/opencode/neon-arcade.json to ~/.config/opencode/themes/neon-arcade.json.
   - Set "theme": { "name": "neon-arcade", "mode": "dark" } in ~/.config/opencode/cli.json, keeping other keys.
   - Fully quit and reopen the OpenCode TUI (custom themes in themes/ are only scanned at TUI startup; opencode reload alone is not enough). Tell me if I need to restart anything.
   - Verify: opencode debug config must not error.

3. omp (oh-my-pi):
   - Copy themes/omp/neon-arcade.json to ~/.omp/agent/themes/neon-arcade.json.
   - Run: omp config set theme.dark neon-arcade && omp config set theme.light neon-arcade
   - Verify: omp config get theme.dark prints "neon-arcade".

4. Hermes:
   - Copy themes/hermes/neon-arcade.yaml to ~/.hermes/skins/neon-arcade.yaml.
   - Run: hermes skin use neon-arcade
   - Verify: hermes skin list marks * neon-arcade.

5. Limusic:
   - Copy themes/limusic/neon-arcade.css to Limusic's matugen.css path: Windows %APPDATA%\limusic\matugen.css, Linux ~/.config/limusic/matugen.css, macOS ~/Library/Application Support/limusic/matugen.css.
   - Do not edit Limusic's settings or localStorage. Confirm the file exists and tell me to turn on Settings → Appearance → Wallpaper palette (it is opt-in, and Limusic only reads the file while it is on).

6. Ghostty:
   - Copy themes/ghostty/neon-arcade to ~/.config/ghostty/themes/neon-arcade.
   - Set theme = neon-arcade in ~/.config/ghostty/config, keeping other lines.
   - Verify: ghostty +validate-config

7. Ghostty CRT shader (optional — ask me before enabling):
   - Copy themes/ghostty/shaders/neon-arcade-crt.glsl to ~/.config/ghostty/shaders/neon-arcade-crt.glsl.
   - Add custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl to ~/.config/ghostty/config.
   - Verify: ghostty +validate-config; tell me to reload Ghostty's config (cmd+shift+, on macOS).

8. Starship + zsh:
   - Copy themes/starship/starship.toml to ~/.config/starship.toml (back it up first).
   - Copy themes/zsh/neon-arcade.zsh to ~/.config/neon-arcade/shell.zsh.
   - Add this line to ~/.zshrc, keeping other lines: [[ -f "$HOME/.config/neon-arcade/shell.zsh" ]] && source "$HOME/.config/neon-arcade/shell.zsh"
   - Tell me to open a new shell tab or run: source ~/.zshrc

9. tmux:
   - Back up ~/.tmux.conf, then copy themes/tmux/neon-arcade.conf to ~/.tmux.conf.
   - Run: tmux source-file ~/.tmux.conf

10. btop:
    - Copy themes/btop/neon-arcade.theme to ~/.config/btop/themes/neon-arcade.theme.
    - Set color_theme = "neon-arcade" in ~/.config/btop/btop.conf, keeping other keys; restart btop.

11. Zed:
    - Copy themes/zed/neon-arcade.json to ~/.config/zed/themes/neon-arcade.json.
    - Set "theme": { "mode": "dark", "dark": "Neon Arcade" } in ~/.config/zed/settings.json, keeping other keys; restart Zed if the theme does not appear.

12. Neovim (LazyVim):
    - Copy themes/neovim/neon-arcade.lua to ~/.config/nvim/colors/neon-arcade.lua.
    - Copy themes/neovim/plugins-neon-arcade.lua to ~/.config/nvim/lua/plugins/neon-arcade.lua.
    - Copy themes/neovim/lualine-neon-arcade.lua to ~/.config/nvim/lua/lualine/themes/neon-arcade.lua.
    - Restart Neovim; the plugin spec sets LazyVim colorscheme = "neon-arcade".

13. lazygit:
    - Copy themes/lazygit/neon-arcade.yml to lazygit's config.yml (macOS ~/Library/Application Support/lazygit/config.yml; Linux ~/.config/lazygit/config.yml; Windows %APPDATA%\lazygit\config.yml). If config.yml already exists, merge only the gui.theme block instead of overwriting it.

14. Yazi:
    - Copy themes/yazi/theme.toml to ~/.config/yazi/theme.toml (partial override; back up or merge any existing file), then restart Yazi.

15. fastfetch:
    - Copy themes/fastfetch/config.jsonc to ~/.config/fastfetch/config.jsonc (back up or merge any existing file) and run: fastfetch

16. iTerm2 (macOS only):
    - Copy themes/iterm2/neon-arcade.json to ~/Library/Application Support/iTerm2/DynamicProfiles/neon-arcade.json.
    - Tell me to select the Neon Arcade profile in Settings → Profiles, or to import themes/iterm2/neon-arcade.itermcolors via Settings → Profiles → Colors → Color Presets → Import.

17. Windows Terminal + PowerShell 7+ (Windows only):
    - Add the scheme object from themes/windows-terminal/neon-arcade.json to the "schemes" array in Windows Terminal's settings.json.
    - Set "colorScheme": "Neon Arcade" for my PowerShell profile in Windows Terminal's settings.json.
    - Copy themes/powershell/neon-arcade.ps1 to $HOME\Documents\PowerShell\neon-arcade.ps1 and add this line to $PROFILE: . "$HOME\Documents\PowerShell\neon-arcade.ps1"
    - Tell me to open a new PowerShell tab.

18. Desktop wallpaper (macOS only — ask me before changing it):
    - Copy assets/neon-arcade-wallpaper.png to ~/Pictures/Neon-Arcade/ and set it as the desktop picture with:
      osascript -e 'tell application "Finder" to set desktop picture to POSIX file (POSIX path of (path to home folder) & "Pictures/Neon-Arcade/neon-arcade-wallpaper.png")'

Light variants exist for Herdr, OpenCode, Ghostty, Starship, and Limusic — see the "Neon Arcade Light" section of the README; do not switch to them unless I ask.

When done, report what was installed, what was skipped, the manual follow-up steps I need to do (such as turning on Limusic's Wallpaper palette or reloading a TUI), and any errors.
```

Notes:

- Back up any config files you touch so it's easy to revert.
- **OpenCode**: the main theme is dark (`"mode": "dark"`); the light variant is covered under [Neon Arcade Light](#neon-arcade-light). The main background uses `#100a20` (Herdr's terminal background) so it blends into surrounding panes, with `#1f1540`/`#2a1d52` panels and `#2e2159` borders. After updating `cli.json`, run `opencode reload` or restart the TUI. **Important:** custom themes in `themes/` are only scanned when the OpenCode TUI starts — if you add or modify a theme file while the TUI is running, fully quit and reopen the TUI (sessions are preserved; `opencode reload` alone isn't enough). Otherwise the TUI falls back to the built-in `opencode` theme (`#080808`/`#141414`/`#202020`).
- **omp**: both `theme.dark` and `theme.light` are pointed at `neon-arcade` for consistency; set them back to `titanium` / `light` to revert. Files in `~/.omp/agent/themes/` are watched and hot-reloaded on change.
- **Hermes**: `hermes skin use neon-arcade` updates `display.skin` in `~/.hermes/config.yaml`; the gateway applies it live (~1 second) to CLI/TUI/desktop. To revert: `hermes skin use default`. The logo banner, hero, and arcade spinner are active in CLI/TUI; desktop uses the same dark palette.
- **Limusic**: copy `themes/limusic/neon-arcade.css` to Limusic's config path — Windows `%APPDATA%\limusic\matugen.css`, Linux `~/.config/limusic/matugen.css`, macOS `~/Library/Application Support/limusic/matugen.css` — then turn on **Settings → Appearance → Wallpaper palette**. Limusic only reads the file while that switch is on, and reloads it live when the file changes. The stylesheet uses Limusic's Matugen hooks, so it needs no app edits: it ships Neon Arcade in the `html.matugen-theme.dark` block and Neon Arcade Light in the `html.matugen-theme` block, covers all Limusic color tokens plus selection colors, and sets the bundled Oxanium font and an 8 px radius. It overrides the preset's colors, so any base theme works (Default is the cleanest; Material You keeps its own layout tweaks). Manual custom overrides left in the Customize panel (accent, roundness, fonts) still sit on top — click **Reset** there if you want the stylesheet's Oxanium font/radius to show. To revert: turn **Wallpaper palette** off (restores your previous theme and accent) and optionally delete `matugen.css`. No Limusic app files are modified.
- **Ghostty**: the theme lives in `~/.config/ghostty/themes/neon-arcade` and is enabled with `theme = neon-arcade` in your Ghostty config. A matching light theme is in `themes/ghostty/neon-arcade-light` (e.g., `theme = dark:neon-arcade,light:neon-arcade-light`). Ghostty reloads config live; to revert, restore the previous `theme` line (e.g., `dark:Ethereal,light:Ethereal`). Validate with `ghostty +validate-config`.
- **PowerShell/Windows Terminal**: the Windows Terminal scheme and PSReadLine colors do not modify your profiles automatically — follow the steps above. PowerShell on macOS inherits Ghostty's terminal colors; the PSReadLine file can still be used for syntax highlighting in PowerShell 7+.
- **Ghostty CRT shader**: adding `custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl` to `~/.config/ghostty/config` enables the CRT effect (scanlines, aperture grille, bloom, vignette, with no geometric warp so text stays sharp). Ghostty reloads config live (`cmd+shift+,` on macOS). Flicker only runs on the focused pane. To disable, comment out the `custom-shader` line; if a shader edit turns the window black, comment it out and reload.
- **Starship + zsh**: `starship.toml` switches the prompt to `╭─ …` / `╰─❯` with the `neon_arcade` palette while keeping all original module symbols. `~/.config/neon-arcade/shell.zsh` is sourced from `~/.zshrc` and only sets `LS_COLORS`, zsh completion `list-colors`, and `FZF_DEFAULT_OPTS` — it doesn't touch `PATH`, aliases, or tool init. Open a new shell tab (or run `source ~/.zshrc`) to activate. Revert: restore `~/.config/starship.toml` and remove the `neon-arcade/shell.zsh` source line from `~/.zshrc`.
- **tmux**: replaces `~/.tmux.conf` with the Neon Arcade version (keeps `tpm` + `tmux-sensible` declared). Reload with `tmux source-file ~/.tmux.conf` or open a new session. Revert: `cp ~/.tmux.conf.bak-<timestamp> ~/.tmux.conf`.
- **btop**: `color_theme = "neon-arcade"` in `~/.config/btop/btop.conf`; theme file lives in `~/.config/btop/themes/neon-arcade.theme`. Revert to `Default`.
- **Zed**: `~/.config/zed/themes/neon-arcade.json` + `"theme": { "mode": "dark", "dark": "Neon Arcade" }` in `~/.config/zed/settings.json`. Restart Zed if the theme doesn't appear yet. The light theme is untouched (stays Tokyo Night Light if you switch back to `mode: "system"`).
- **Neovim**: three new files (no existing configs modified): `colors/neon-arcade.lua`, `lua/plugins/neon-arcade.lua`, `lua/lualine/themes/neon-arcade.lua`. The plugin spec sets `LazyVim/LazyVim` `opts.colorscheme = "neon-arcade"`; lualine (`theme = "auto"`) picks up the neon lualine theme automatically. Revert: delete those three files (returns to tokyonight).
- **lazygit**: lazygit's `config.yml` (macOS `~/Library/Application Support/lazygit/config.yml`, Linux `~/.config/lazygit/config.yml`, Windows `%APPDATA%\lazygit\config.yml`) gets the `gui.theme` block; if you already have other settings, merge just the `gui.theme` block instead of overwriting the file. Revert: restore the `.bak-<timestamp>` file.
- **Yazi**: `~/.config/yazi/theme.toml` is a partial override; omitted colors fall back to Yazi's preset, making it safe when Yazi adds new keys.
- **fastfetch**: `~/.config/fastfetch/config.jsonc` uses the small `macOS` logo in neon colors. `neofetch` isn't touched because its output already follows the terminal ANSI palette (Ghostty/Herdr).
- **iTerm2**: if iTerm2 isn't installed yet, copy the Dynamic Profile to `~/Library/Application Support/iTerm2/DynamicProfiles/neon-arcade.json`; once installed, select the **Neon Arcade** profile in Settings → Profiles, or import `themes/iterm2/neon-arcade.itermcolors`.
- **Desktop wallpaper**: `assets/neon-arcade-wallpaper.png` is 5120×2880, copied to `~/Pictures/Neon-Arcade/` and set as the primary desktop wallpaper. A standalone SVG version is also included for resizing.
- **PowerShell**: the PSReadLine script and Windows Terminal scheme live in `themes/powershell/` and `themes/windows-terminal/`. On Windows, copy the script to `$HOME\Documents\PowerShell\neon-arcade.ps1`, dot-source it from `$PROFILE`, add the JSON scheme to Windows Terminal's `schemes` array, and choose `Neon Arcade` on your PowerShell profile.
- These companion themes are not copied by the Herdr install prompt above; use the per-tool manual steps or the companion AI agent prompt above.

## Neon Arcade Light

A light-mode variant of the same palette is included for bright rooms and light-themed desktops. The original dark-mode files are unchanged.

| File | Description |
| --- | --- |
| `themes/neon-light.json` | Herdr `neon-light` theme with the same schema as `themes/neon.json` (top-level `background`, `foreground`, `selection`, `cursor`, `ansi`, and the full `colors` object). |
| `themes/ghostty/neon-arcade-light` | Matching Ghostty light theme. |
| `themes/opencode/neon-arcade-light.json` | OpenCode V2 light theme (`base` + `light.hue`); select as `neon-arcade-light` with `"mode": "light"`. |
| `themes/starship/starship-light.toml` | Starship prompt wired to the `neon_arcade_light` palette. |
| `themes/limusic/neon-arcade.css` | Limusic Matugen/wallpaper palette stylesheet: Neon Arcade in dark mode, Neon Arcade Light in light mode. |

Limusic follows its own light/dark mode setting automatically — the same `matugen.css` from the dark install above switches between the Neon Arcade and Neon Arcade Light blocks.

Light palette summary: background `#f2f2f2`, surface/popover `#ffffff`, accent `#d91b9b`, ring/working `#00a6a0`, text/foreground `#160e2b`, selection `#e2d9f2`, border `#cfcfcf`.

Herdr install:

```sh
H="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
cp themes/neon-light.json "$H/themes/neon-light.json"
# then pick "neon-light" in Herdr's theme picker (Settings → Theme)
```

Ghostty install:

```sh
mkdir -p ~/.config/ghostty/themes
cp themes/ghostty/neon-arcade-light ~/.config/ghostty/themes/neon-arcade-light
# use it as your light theme in ~/.config/ghostty/config:
#   theme = light:neon-arcade-light
# or use it for both modes:
#   theme = neon-arcade-light
```

OpenCode install (quit and reopen the OpenCode TUI after adding a custom theme file):

```sh
mkdir -p ~/.config/opencode/themes
cp themes/opencode/neon-arcade-light.json ~/.config/opencode/themes/
# in ~/.config/opencode/cli.json:
# "theme": { "name": "neon-arcade-light", "mode": "light" }
# or pick it with Ctrl+P → Open settings → Theme / run /themes
```

Starship install:

```sh
cp themes/starship/starship-light.toml ~/.config/starship.toml
# reload the shell or run: exec zsh
```

> The other companion themes in `themes/` (omp, Hermes, Windows Terminal, iTerm2, Zed, Neovim, tmux, btop, etc.) remain dark-only. To add light variants for them, swap in the palette above manually (background `#f2f2f2`, surface `#ffffff`, text `#160e2b`, accent `#d91b9b`, ring `#00a6a0`, ANSI colors from `themes/neon-light.json`).

## What you get

- **`neon` theme** — `themes/neon.json`. Terminals use `#100a20` with matching ANSI colors; panels and the sidebar use deep violet shades (`#0b0718` canvas, `#150e2b` chrome, `#1b1236` surface, `#33246a` selected). Main accents: pink `#ff5cc8`, cyan `#4bf0e6`, mint `#5df2a0`, yellow `#ffd866`, red `#ff6188`.
- **`neon-light` theme** — `themes/neon-light.json`. Light counterpart: terminals use `#f2f2f2` with `#160e2b` text; panels use `#e6e6e6` canvas/chrome and `#ffffff` surface/popover. Main accents: magenta `#d91b9b`, teal `#00a6a0`, red `#d62865`, green `#159c57`, amber `#c48500`.
- **OpenMono Nerd font** — `fonts/` (Regular, Bold, Italic, BoldItalic) is automatically loaded by Herdr from its home `fonts/` folder and used for both terminal (`font`) and UI (`ui_font`). Restart Herdr if the font isn't picked up.
- **`arcade-side` sidebar** —
  - Top bar: **Search or run** button (opens the command palette) and sidebar collapse button.
  - **Spaces**: each space shows a sprite in an 18 px slot (16 px in the expanded sidebar, 18 px in the rail). Names are followed by git info only when noteworthy (repo/branch other than `main`/`master`, `↑ahead`, `↓behind`). Worktrees appear under their repo, can be dragged to reorder, and right-clicking opens a menu.
  - **Rail** (sidebar < 160 px, 76 px on macOS): 32 px cells holding an 18 px sprite and a status glyph `●` (blocked/done) or `·`.
  - **Agents**: same agent list as built-in `sheet-side`, tinted by the theme (red blocked, cyan working spinner, mint done dot, dim idle ring).
  - Footer: machine switcher and Settings button (accent dot when an update is available).
- **Sprite picker** — right-click a space → **Sprite** to open a 6×4 grid of 24 sprites. Click to select, or use left/right arrow keys and Enter; Esc closes the submenu. Picks are saved in `shared.json` (`space.sprites`, by space id) and take precedence over keywords. The same menu also has Rename, New/Open/Remove worktree, and Close.
- **Idle animations** — in the sidebar and rail, sprites play as native animated WebPs (looping, no timers/redraws, auto-pauses when the Herdr window isn't visible). Menus and the picker use the static first-frame SVGs.

### 24 sprites & animations

| Sprite | Animation | Space name keywords |
| --- | --- | --- |
| `ghost` | float + blink | `vibe`, `kall` |
| `invader` | arm wave | `invader`, `space` |
| `cat` | blink + ear flick | `cat`, `kitten`, `meow` |
| `sushi` | bob | `sushi`, `maki` |
| `footprints` | stride | `foot` |
| `house` | door light glow | `~`, `home`, `rumah` |
| `note` | sway | `voca`, `phonic`, `note`, `music`, `audio`, `sound` |
| `robot` | antenna blink | `robot`, `bot` |
| `star` | glint | `star` |
| `heart` | double-beat | `heart`, `love` |
| `slime` | squish | `slime`, `blob` |
| `smile` | blink | `smile`, `grin`, `happy`, `joy` |
| `fire` | flames flicker | `fire`, `flame`, `hot`, `burn` |
| `rocket` | exhaust flash | `rocket`, `launch`, `deploy` |
| `flower` | bloom | `flower`, `bloom`, `garden` |
| `penguin` | blink | `penguin`, `tux`, `linux` |
| `mushroom` | bob | `mushroom`, `shroom`, `fungi`, `mario` |
| `pacman` | chomp | `pacman`, `arcade`, `retro`, `game` |
| `pokeball` | button glow | `pokeball`, `poké`, `monster` |
| `creeper` | squint | `creeper`, `minecraft` |
| `eiffel` | glint | `eiffel`, `paris`, `france` |
| `torii` | lantern glow | `torii`, `japan`, `tokyo`, `kyoto` |
| `pyramid` | glint | `pyramid`, `egypt`, `giza`, `cairo` |
| `monas` | flame flicker | `monas`, `jakarta`, `indonesia`, `nusantara` |

If no keyword matches and no manual pick is saved, the sprite is chosen from a stable hash of the space id — so it stays consistent across sessions.

## Customization

- **Colors**: edit `themes/neon.json`; Herdr live-reloads themes. The theme picker in Settings can also override the theme per layout.
- **Sprite list**: in `mods/arcade-side/spaces.js` — `SPRITES`, `SPRITE_LABELS`, `KEYWORD_SPRITES`, `SPRITE_ROWS` (6), and `ANIMATED`. The menu popup height is in `SpaceList.menu` (~372 px for 24 sprites; add ~33 px for each extra row of 6).
- **Animations**: frames are 8×8 SVGs (`<name>.svg` = frame 0, `<name>-2.svg`, `<name>-3.svg`, etc.; each pixel is a 1 px `<rect>` with a hex color from the palette). Loop timings live in `LOOPS` inside `mods/arcade-side/pixels/build.mjs`. After editing frames or timings, rebuild the WebPs:
  ```sh
  node ~/.config/herdr-app/mods/arcade-side/pixels/build.mjs   # requires img2webp: brew install webp
  node scripts/build-showcase.mjs                              # optional: refresh assets/sprites.webp
  ```
  `build.mjs` writes `<name>.webp` (128×128, for 16 px rows) and `<name>-r.webp` (144×144, for the 18 px rail).
- **Layout**: edit `layouts/neon-arcade.json` — options include `pane_gaps` (off/4/8/12), `sidebar_button` (rail/hide), `helpers` (show/folded), node sizes, terminal padding, and fonts. The Settings preview lives in `layouts/neon-arcade.svg`.

## Notes

- Built for **Herdr v0.1.21** (macOS). Requires the `herdr-app` CLI on `PATH` (typically `~/.local/bin/herdr-app`).
- `mods/arcade-side/gpui-kit.d.ts` is intentionally excluded from this repo — it is generated by gpui-shell to match the installed app version.
- `shared.json` and `settings.json` are not modified by install; sprite picks are stored separately in `shared.json` when you choose one from the menu.
- Credits: [OpenMono / OpenMono Nerd](https://github.com/anomalyco/openmono) by Anomaly (SIL OFL 1.1, bundled in `fonts/`); the 24 pixel-art sprites were created for this theme; sidebar code is adapted from Herdr's built-in `sheet-side` mod.
- This repo follows the Herdr sharing format (`RECIPE.md` + `preview.png`), so it can appear on [herdr.dev/layouts](https://herdr.dev/layouts) with the `herdr-layout` repo topic.
