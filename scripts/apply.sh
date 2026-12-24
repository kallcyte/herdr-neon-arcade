#!/usr/bin/env bash
# Detect installed apps and apply the Neon Arcade (dark) theme to each.
# Idempotent. Every file that would change is first copied to <file>.bak-<timestamp>.
# Must stay compatible with bash 3.2 (macOS).
set -uo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
T="$REPO/themes"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
HERDR="${HERDR_APP_HOME:-$CFG/herdr-app}"
OMP_DIR="${PI_CODING_AGENT_DIR:-$HOME/.omp/agent}"
TS="$(date +%Y%m%d-%H%M%S)"
APPS="herdr omp opencode hermes limusic ghostty starship shell tmux btop zed neovim lazygit yazi fastfetch iterm2 wallpaper"

usage() {
  cat <<EOF
Usage: ${0##*/} [options] [app...]

Applies the Neon Arcade theme to every detected app, or only the ones named.
Apps: $APPS

  -l, --list      show which apps are detected, change nothing
  -n, --dry-run   show what would change, change nothing
  -y, --yes       do not ask for confirmation
      --crt       also enable the Ghostty CRT shader
      --force     replace Neon Arcade configs you have customized
  -h, --help
EOF
}

has() { type -P "$1" >/dev/null; }
say() { printf '  %s\n' "$*"; }

detect() {
  case $1 in
    herdr) has herdr-app && [ -d "$HERDR" ] ;;
    shell) has bash || has zsh ;;
    neovim) has nvim ;;
    zed) has zed || has zeditor ;;
    limusic) has limusic || [ -d "$CFG/limusic" ] ;;
    iterm2) [ -d /Applications/iTerm.app ] ;;
    wallpaper) has omarchy || [ "$(uname)" = Darwin ] ;;
    *) has "$1" ;;
  esac
}

backup() {
  [ -e "$1" ] || return 0
  [ -e "$1.bak-$TS" ] || cp -p "$1" "$1.bak-$TS"
}

# same <src> <dst>: equal ignoring CR line endings
same() { [ -f "$2" ] && cmp -s <(tr -d '\r' <"$1") <(tr -d '\r' <"$2"); }

# write <dst>: replace dst with stdin (LF only), backing it up if it differs
write() {
  local dst=$1 tmp
  tmp="$(mktemp)"
  tr -d '\r' >"$tmp"
  if same "$tmp" "$dst"; then
    say "up to date: $dst"
  elif [ "$DRY" = 1 ]; then
    say "would write: $dst"
  else
    mkdir -p "$(dirname "$dst")"
    backup "$dst"
    cat "$tmp" >"$dst" # keeps symlinked dotfiles as symlinks
    say "wrote: $dst"
  fi
  rm -f "$tmp"
}

put() { write "$2" <"$1"; }

# put for files users tweak: keep an existing Neon Arcade variant unless --force
put_config() {
  if [ "$FORCE" = 0 ] && ! same "$1" "$2" && grep -Eqi 'neon[ _-]arcade' "$2" 2>/dev/null; then
    say "kept your customized: $2 (--force to replace)"
  else
    put "$1" "$2"
  fi
}

put_binary() {
  if cmp -s "$1" "$2"; then
    say "up to date: $2"
  elif [ "$DRY" = 1 ]; then
    say "would write: $2"
  else
    mkdir -p "$(dirname "$2")"
    backup "$2"
    cp "$1" "$2"
    say "wrote: $2"
  fi
}

# add_line <file> <ERE that means "already there"> <line>
add_line() {
  if [ -f "$1" ] && grep -Eq -- "$2" "$1"; then
    say "up to date: $1"
    return
  fi
  { [ -f "$1" ] && cat "$1"; printf '\n%s\n' "$3"; } | write "$1"
}

run() {
  if [ "$DRY" = 1 ]; then say "would run: $*"; else say "run: $*"; "$@"; fi
}

# json_set <file> <jq filter>
json_set() {
  local file=$1 filter=$2 out
  if has jq && out="$( { [ -s "$file" ] && cat "$file" || echo '{}'; } | jq "$filter" 2>/dev/null)"; then
    # compare parsed values so a reformat alone never rewrites the file
    if [ -s "$file" ] && [ "$(jq -S . "$file")" = "$(printf '%s' "$out" | jq -S .)" ]; then
      say "up to date: $file"
    else
      printf '%s\n' "$out" | write "$file"
    fi
  else
    say "MANUAL: set $filter in $file (needs jq and a comment-free JSON file)"
  fi
}

apply_herdr() {
  local f
  for f in themes/neon.json themes/neon-light.json layouts/neon-arcade.json layouts/neon-arcade.svg; do
    put "$REPO/$f" "$HERDR/$f"
  done
  while IFS= read -r f; do
    case $f in
      *.ttf | *.webp) put_binary "$REPO/$f" "$HERDR/$f" ;;
      *) put "$REPO/$f" "$HERDR/$f" ;;
    esac
  done < <(cd "$REPO" && find mods/arcade-side fonts -type f)
  run herdr-app do layout.switch '{"name":"neon-arcade"}' ||
    say "MANUAL: start Herdr, then run: herdr-app do layout.switch '{\"name\":\"neon-arcade\"}'"
}

apply_omp() {
  put "$T/omp/neon-arcade.json" "$OMP_DIR/themes/neon-arcade.json"
  local mode
  for mode in dark light; do
    if [ "$(omp config get theme.$mode 2>/dev/null)" = neon-arcade ]; then
      say "up to date: omp theme.$mode"
    else
      [ "$DRY" = 1 ] || backup "$OMP_DIR/config.yml"
      run omp config set theme.$mode neon-arcade
    fi
  done
}

apply_opencode() {
  put "$T/opencode/neon-arcade.json" "$CFG/opencode/themes/neon-arcade.json"
  json_set "$CFG/opencode/cli.json" '.theme = {"name": "neon-arcade", "mode": "dark"}'
}

apply_hermes() {
  put "$T/hermes/neon-arcade.yaml" "$HOME/.hermes/skins/neon-arcade.yaml"
  if grep -Eq '^[[:space:]]+skin:[[:space:]]*neon-arcade[[:space:]]*$' "$HOME/.hermes/config.yaml" 2>/dev/null; then
    say "up to date: hermes skin"
  else
    [ "$DRY" = 1 ] || backup "$HOME/.hermes/config.yaml"
    run hermes skin use neon-arcade
  fi
}

apply_limusic() {
  local dir="$CFG/limusic"
  [ "$(uname)" = Darwin ] && dir="$HOME/Library/Application Support/limusic"
  put_config "$T/limusic/neon-arcade.css" "$dir/matugen.css"
  say "note: turn on Settings > Appearance > Wallpaper palette"
}

apply_ghostty() {
  local dir="$CFG/ghostty" conf
  conf="$dir/config"
  [ ! -e "$conf" ] && [ -e "$dir/config.ghostty" ] && conf="$dir/config.ghostty"
  put "$T/ghostty/neon-arcade" "$dir/themes/neon-arcade"
  put "$T/ghostty/shaders/neon-arcade-crt.glsl" "$dir/shaders/neon-arcade-crt.glsl"
  # config-file, not "theme =": it also overrides colors pulled in by other config-file lines (Omarchy)
  add_line "$conf" '^config-file *=.*themes/neon-arcade"?$' "config-file = $dir/themes/neon-arcade"
  if [ "$CRT" = 1 ]; then
    add_line "$conf" '^custom-shader *=.*neon-arcade-crt\.glsl"?$' "custom-shader = $dir/shaders/neon-arcade-crt.glsl"
  fi
}

apply_starship() {
  put_config "$T/starship/starship.toml" "${STARSHIP_CONFIG:-$CFG/starship.toml}"
}

apply_shell() {
  local dir="$CFG/neon-arcade"
  if has bash; then
    { echo '# Neon Arcade LS_COLORS and fzf colors (from themes/zsh/neon-arcade.zsh)'
      grep -E '^export (CLICOLOR|LS_COLORS|FZF_DEFAULT_OPTS)=' "$T/zsh/neon-arcade.zsh"
    } | write "$dir/shell.bash"
    add_line "$HOME/.bashrc" '^[^#]*neon-arcade/shell\.bash' \
      "[[ -f \"$dir/shell.bash\" ]] && source \"$dir/shell.bash\""
  fi
  if has zsh; then
    put "$T/zsh/neon-arcade.zsh" "$dir/shell.zsh"
    add_line "${ZDOTDIR:-$HOME}/.zshrc" '^[^#]*neon-arcade/shell\.zsh' \
      "[[ -f \"$dir/shell.zsh\" ]] && source \"$dir/shell.zsh\""
  fi
}

apply_tmux() {
  local theme="$CFG/neon-arcade/tmux.conf" conf="$CFG/tmux/tmux.conf"
  [ -e "$conf" ] || conf="$HOME/.tmux.conf"
  # colors only: drop the tpm plugin lines so the user's own config stays in charge
  grep -vE "@plugin|plugins \(tpm\)|^run " "$T/tmux/neon-arcade.conf" | write "$theme"
  add_line "$conf" '^[[:space:]]*source(-file)? .*neon-arcade/tmux\.conf' "source-file \"$theme\""
  say "note: running servers need: tmux source-file $conf"
}

apply_btop() {
  local conf="$CFG/btop/btop.conf"
  put "$T/btop/neon-arcade.theme" "$CFG/btop/themes/neon-arcade.theme"
  { if [ -f "$conf" ] && grep -q '^color_theme' "$conf"; then
      sed 's/^color_theme.*/color_theme = "neon-arcade"/' "$conf"
    else
      [ -f "$conf" ] && cat "$conf"
      echo 'color_theme = "neon-arcade"'
    fi
  } | write "$conf"
}

apply_zed() {
  put "$T/zed/neon-arcade.json" "$CFG/zed/themes/neon-arcade.json"
  json_set "$CFG/zed/settings.json" '.theme = {"mode": "dark", "dark": "Neon Arcade", "light": (.theme.light? // "One Light")}'
}

apply_neovim() {
  local dir="$CFG/nvim"
  put "$T/neovim/neon-arcade.lua" "$dir/colors/neon-arcade.lua"
  put "$T/neovim/lualine-neon-arcade.lua" "$dir/lua/lualine/themes/neon-arcade.lua"
  if grep -qs 'colorscheme = "neon-arcade"' "$dir/lua/plugins/theme.lua"; then
    say "up to date: colorscheme selected by lua/plugins/theme.lua"
  elif [ -L "$dir/lua/plugins/theme.lua" ]; then
    say "MANUAL: Neovim follows your Omarchy theme; run: omarchy theme set neon-arcade"
  elif [ -f "$dir/lazyvim.json" ] || grep -qs LazyVim "$dir/lua/config/lazy.lua"; then
    put "$T/neovim/plugins-neon-arcade.lua" "$dir/lua/plugins/neon-arcade.lua"
  else
    say "MANUAL: add 'colorscheme neon-arcade' to your Neovim config"
  fi
}

apply_lazygit() {
  local conf="$CFG/lazygit/config.yml" src="$T/lazygit/neon-arcade.yml"
  [ "$(uname)" = Darwin ] && conf="$HOME/Library/Application Support/lazygit/config.yml"
  if [ ! -f "$conf" ] || ! grep -q '[^[:space:]]' "$conf"; then
    put "$src" "$conf"
  elif grep -q '^# Neon Arcade for lazygit' "$conf"; then
    say "up to date: $conf"
  elif ! grep -q '^gui:' "$conf"; then
    { cat "$conf"; echo; cat "$src"; } | write "$conf"
  else
    say "MANUAL: merge gui.theme from $src into $conf"
  fi
}

apply_yazi() { put_config "$T/yazi/theme.toml" "$CFG/yazi/theme.toml"; }

apply_fastfetch() { put_config "$T/fastfetch/config.jsonc" "$CFG/fastfetch/config.jsonc"; }

apply_iterm2() {
  put "$T/iterm2/neon-arcade.json" "$HOME/Library/Application Support/iTerm2/DynamicProfiles/neon-arcade.json"
  say "note: select the Neon Arcade profile in Settings > Profiles"
}

apply_wallpaper() {
  local src="$REPO/assets/neon-arcade-pixel-city.jpg" dst="$HOME/Pictures/Neon-Arcade/neon-arcade-pixel-city.jpg"
  if has omarchy; then
    # compare content: the current background may be the same image from the Omarchy theme
    if cmp -s "$src" "$HOME/.local/state/omarchy/current/background"; then
      say "up to date: desktop wallpaper"
    else
      put_binary "$src" "$dst"
      run omarchy theme bg set "$dst"
    fi
  else
    put_binary "$src" "$dst"
    if [ "$(osascript -e 'tell application "Finder" to get POSIX path of (desktop picture as alias)' 2>/dev/null)" = "$dst" ]; then
      say "up to date: desktop wallpaper"
    else
      run osascript -e "tell application \"Finder\" to set desktop picture to POSIX file \"$dst\""
    fi
  fi
}

DRY=0 YES=0 CRT=0 FORCE=0 LIST=0 ONLY=""
for arg in "$@"; do
  case $arg in
    -l | --list) LIST=1 ;;
    -n | --dry-run) DRY=1 ;;
    -y | --yes) YES=1 ;;
    --crt) CRT=1 ;;
    --force) FORCE=1 ;;
    -h | --help) usage; exit 0 ;;
    *)
      case " $APPS " in
        *" $arg "*) ONLY="$ONLY $arg" ;;
        *) echo "unknown argument: $arg" >&2; usage >&2; exit 2 ;;
      esac
      ;;
  esac
done

found="" missing=""
for app in ${ONLY:-$APPS}; do
  if detect "$app"; then found="$found $app"; else missing="$missing $app"; fi
done
echo "Detected:${found:- none}"
echo "Not found:${missing:- none}"
[ "$LIST" = 1 ] && exit 0
[ -n "$found" ] || exit 0

if [ "$DRY" = 0 ] && [ "$YES" = 0 ]; then
  if [ ! -t 0 ]; then
    echo "Not a terminal; pass --yes to apply." >&2
    exit 1
  fi
  read -r -p "Apply Neon Arcade to these apps? [y/N] " answer
  case $answer in [yY]*) ;; *) exit 0 ;; esac
fi

failed=""
for app in $found; do
  echo "== $app"
  # not inside if/&&/||, so set -e still applies within the subshell
  ( set -e; "apply_$app" )
  [ $? -eq 0 ] || failed="$failed $app"
done

if [ -n "$failed" ]; then
  echo "Failed:$failed" >&2
  exit 1
fi
