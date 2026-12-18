# Neon Arcade — shell appearance extras (zsh)
# Palette from themes/neon.json (Herdr Neon Arcade)
# Source from ~/.zshrc:
#   [[ -f ~/.config/neon-arcade/shell.zsh ]] && source ~/.config/neon-arcade/shell.zsh
# Appearance only: no PATH, aliases, or tool init here.

# --- zsh completion / ls colours ---------------------------------------------
export CLICOLOR=1
export LS_COLORS='rs=0:no=00:fi=00:di=01;38;2;75;240;230:ln=01;38;2;213;123;255:mh=00:pi=38;2;255;216;102:so=01;38;2;255;92;200:do=01;38;2;255;92;200:bd=01;38;2;213;123;255:cd=01;38;2;213;123;255:or=01;38;2;255;97;136:mi=00:su=37;41:sg=30;43:ca=30;41:tw=01;38;2;255;216;102:ow=01;38;2;75;240;230:st=01;38;2;255;97;136:ex=01;38;2;93;242;160:*.tar=38;2;255;216;102:*.tgz=38;2;255;216;102:*.zip=38;2;255;216;102:*.gz=38;2;255;216;102:*.bz2=38;2;255;216;102:*.xz=38;2;255;216;102:*.7z=38;2;255;216;102:*.rar=38;2;255;216;102:*.zst=38;2;255;216;102:*.jpg=01;38;2;213;123;255:*.jpeg=01;38;2;213;123;255:*.png=01;38;2;213;123;255:*.gif=01;38;2;213;123;255:*.svg=01;38;2;213;123;255:*.webp=01;38;2;213;123;255:*.mp3=01;38;2;255;92;200:*.wav=01;38;2;255;92;200:*.flac=01;38;2;255;92;200:*.mp4=01;38;2;255;92;200:*.mkv=01;38;2;255;92;200:*.mov=01;38;2;255;92;200:*.webm=01;38;2;255;92;200:*.pdf=01;38;2;255;97;136:*.md=38;2;236;231;255:*.json=38;2;255;216;102:*.toml=38;2;255;216;102:*.yaml=38;2;255;216;102:*.yml=38;2;255;216;102'

# Make zsh's own completion menu use the same colours
zstyle ':completion:*:default' list-colors "${(s.:.)LS_COLORS}"

# --- fzf (used by fzf, zoxide, fzf-tab, etc.) --------------------------------
export FZF_DEFAULT_OPTS='--color=bg:#100a20,bg+:#2a1d52,fg:#ece7ff,fg+:#f7f4ff,hl:#ff5cc8,hl+:#4bf0e6,info:#b3a8dd,prompt:#ff5cc8,pointer:#4bf0e6,marker:#ffd866,spinner:#5df2a0,header:#d57bff,border:#2e2159,label:#d57bff,query:#ece7ff,disabled:#8076ab,preview-bg:#0b0718,preview-border:#2e2159,list-border:#2e2159,header-border:#2e2159,input-border:#2e2159,separator:#2e2159,scrollbar:#33246a'
