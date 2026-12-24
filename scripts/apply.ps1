#requires -Version 7.0
<#
Windows counterpart of apply.sh: detects installed apps and applies the Neon Arcade (dark) theme.
Idempotent. Every file that would change is first copied to <file>.bak-<timestamp>.

  pwsh -ExecutionPolicy Bypass -File scripts\apply.ps1 [-List] [-DryRun] [-Yes] [-Force] [app...]
#>
param(
    [switch]$List,
    [switch]$DryRun,
    [switch]$Yes,
    [switch]$Force, # replace Neon Arcade configs you have customized
    [Parameter(ValueFromRemainingArguments)][string[]]$Apps
)
$ErrorActionPreference = 'Stop'

$Repo = Split-Path $PSScriptRoot
$T = Join-Path $Repo 'themes'
$Cfg = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path $HOME '.config' }
$Herdr = if ($env:HERDR_APP_HOME) { $env:HERDR_APP_HOME } else { Join-Path $Cfg 'herdr-app' }
$OmpDir = if ($env:PI_CODING_AGENT_DIR) { $env:PI_CODING_AGENT_DIR } else { Join-Path $HOME '.omp' 'agent' }
$Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$All = 'herdr', 'omp', 'opencode', 'hermes', 'limusic', 'windowsterminal', 'powershell', 'starship',
    'zed', 'neovim', 'lazygit', 'yazi', 'fastfetch', 'wallpaper'
$WtSettings = @(
    "Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    "Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState\settings.json"
    "Microsoft\Windows Terminal\settings.json"
) | ForEach-Object { if ($env:LOCALAPPDATA) { Join-Path $env:LOCALAPPDATA $_.Replace('\', [IO.Path]::DirectorySeparatorChar) } } |
    Where-Object { Test-Path $_ }

function Say($text) { Write-Host "  $text" }
function Has($name) { [bool](Get-Command $name -CommandType Application -ErrorAction Ignore) }

function Test-App($app) {
    switch ($app) {
        'herdr' { (Has herdr-app) -and (Test-Path $Herdr) }
        'limusic' { (Has limusic) -or ($env:APPDATA -and (Test-Path (Join-Path $env:APPDATA 'limusic'))) }
        'windowsterminal' { [bool]$WtSettings }
        'powershell' { $true }
        'neovim' { Has nvim }
        'zed' { Has zed }
        'wallpaper' { $IsWindows }
        default { Has $app }
    }
}

function Backup($path) {
    if ((Test-Path $path) -and -not (Test-Path "$path.bak-$Stamp")) { Copy-Item $path "$path.bak-$Stamp" }
}

function Read-Text($path) {
    if (Test-Path $path) { ([IO.File]::ReadAllText($path)).Replace("`r", '') } else { $null }
}

# Replace $dst with $text (LF, no BOM), backing it up if it differs
function Write-Text($dst, [string]$text) {
    $text = $text.Replace("`r", '')
    if ((Read-Text $dst) -ceq $text) { Say "up to date: $dst"; return }
    if ($DryRun) { Say "would write: $dst"; return }
    New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
    Backup $dst
    [IO.File]::WriteAllText($dst, $text)
    Say "wrote: $dst"
}

function Put($src, $dst) { Write-Text $dst (Read-Text $src) }

# For files users tweak: keep an existing Neon Arcade variant unless -Force
function Put-Config($src, $dst) {
    $old = Read-Text $dst
    if (-not $Force -and $old -and $old -cne (Read-Text $src) -and $old -match 'neon[ _-]arcade') {
        Say "kept your customized: $dst (-Force to replace)"
    }
    else { Put $src $dst }
}

function Put-Binary($src, $dst) {
    if ((Test-Path $dst) -and (Get-FileHash $src).Hash -eq (Get-FileHash $dst).Hash) { Say "up to date: $dst"; return }
    if ($DryRun) { Say "would write: $dst"; return }
    New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
    Backup $dst
    Copy-Item $src $dst -Force
    Say "wrote: $dst"
}

# Append $line unless the file already matches $pattern
function Add-Line($path, $pattern, $line) {
    $old = Read-Text $path
    if ($old -and $old -match "(?m)$pattern") { Say "up to date: $path"; return }
    Write-Text $path ($(if ($old) { $old.TrimEnd("`n") + "`n`n" }) + "$line`n")
}

function Run([string]$exe, [string[]]$arguments) {
    if ($DryRun) { Say "would run: $exe $arguments"; return }
    Say "run: $exe $arguments"
    & $exe @arguments
    if ($LASTEXITCODE) { throw "$exe exited with $LASTEXITCODE" }
}

# Parse JSON (comments allowed), let $change edit it, write back only if a value changed.
# Rewriting drops comments; the backup keeps them.
function Set-Json($path, [scriptblock]$change) {
    $old = Read-Text $path
    try { $json = if ($old -and $old.Trim()) { $old | ConvertFrom-Json -AsHashtable } else { [ordered]@{} } }
    catch { Say "MANUAL: could not parse $path; apply the Neon Arcade theme there by hand"; return }
    $before = $json | ConvertTo-Json -Depth 100
    & $change $json
    $after = $json | ConvertTo-Json -Depth 100
    if ($old -and $before -ceq $after) { Say "up to date: $path" } else { Write-Text $path "$after`n" }
}

function Apply-herdr {
    foreach ($f in 'themes/neon.json', 'themes/neon-light.json', 'layouts/neon-arcade.json', 'layouts/neon-arcade.svg') {
        Put (Join-Path $Repo $f) (Join-Path $Herdr $f)
    }
    foreach ($file in Get-ChildItem (Join-Path $Repo 'mods' 'arcade-side'), (Join-Path $Repo 'fonts') -Recurse -File) {
        $dst = Join-Path $Herdr ([IO.Path]::GetRelativePath($Repo, $file.FullName))
        if ($file.Extension -in '.ttf', '.webp') { Put-Binary $file.FullName $dst } else { Put $file.FullName $dst }
    }
    try { Run herdr-app 'do', 'layout.switch', '{"name":"neon-arcade"}' }
    catch { Say "MANUAL: start Herdr, then run: herdr-app do layout.switch '{`"name`":`"neon-arcade`"}'" }
}

function Apply-omp {
    Put (Join-Path $T 'omp' 'neon-arcade.json') (Join-Path $OmpDir 'themes' 'neon-arcade.json')
    foreach ($mode in 'dark', 'light') {
        if ((omp config get "theme.$mode") -eq 'neon-arcade') { Say "up to date: omp theme.$mode"; continue }
        if (-not $DryRun) { Backup (Join-Path $OmpDir 'config.yml') }
        Run omp 'config', 'set', "theme.$mode", 'neon-arcade'
    }
}

function Apply-opencode {
    Put (Join-Path $T 'opencode' 'neon-arcade.json') (Join-Path $Cfg 'opencode' 'themes' 'neon-arcade.json')
    Set-Json (Join-Path $Cfg 'opencode' 'cli.json') {
        param($json) $json['theme'] = [ordered]@{ name = 'neon-arcade'; mode = 'dark' }
    }
}

function Apply-hermes {
    $config = "$(hermes config path)".Trim()
    $homeDir = Split-Path $config
    Put (Join-Path $T 'hermes' 'neon-arcade.yaml') (Join-Path $homeDir 'skins' 'neon-arcade.yaml')
    if ((Read-Text $config) -match '(?m)^\s+skin:\s*neon-arcade\s*$') { Say 'up to date: hermes skin'; return }
    if (-not $DryRun) { Backup $config }
    Run hermes 'skin', 'use', 'neon-arcade'
}

function Apply-limusic {
    Put-Config (Join-Path $T 'limusic' 'neon-arcade.css') (Join-Path $env:APPDATA 'limusic' 'matugen.css')
    Say 'note: turn on Settings > Appearance > Wallpaper palette'
}

function Apply-windowsterminal {
    $scheme = Get-Content -Raw (Join-Path $T 'windows-terminal' 'neon-arcade.json') | ConvertFrom-Json -AsHashtable
    foreach ($path in $WtSettings) {
        Set-Json $path {
            param($json)
            $schemes = @($json['schemes'])
            $found = $false
            $schemes = @(foreach ($s in $schemes) {
                    if ($null -eq $s) { continue }
                    if ($s['name'] -eq $scheme['name']) { $found = $true; $scheme } else { $s }
                })
            if (-not $found) { $schemes += $scheme }
            $json['schemes'] = $schemes

            # profiles is {defaults, list} today and a bare array in old settings files
            if ($json['profiles'] -is [System.Collections.IDictionary]) {
                if ($null -eq $json['profiles']['defaults']) { $json['profiles']['defaults'] = [ordered]@{} }
                $json['profiles']['defaults']['colorScheme'] = $scheme['name']
                foreach ($p in $json['profiles']['list']) { if ($p.Contains('colorScheme')) { $p['colorScheme'] = $scheme['name'] } }
            }
            else {
                foreach ($p in $json['profiles']) { $p['colorScheme'] = $scheme['name'] }
            }
        }
    }
}

function Apply-powershell {
    $script = Join-Path (Split-Path $PROFILE) 'neon-arcade.ps1'
    Put (Join-Path $T 'powershell' 'neon-arcade.ps1') $script
    Add-Line $PROFILE '^\s*\.\s.*neon-arcade\.ps1' ". `"$script`""
}

function Apply-starship {
    $dst = if ($env:STARSHIP_CONFIG) { $env:STARSHIP_CONFIG } else { Join-Path $Cfg 'starship.toml' }
    Put-Config (Join-Path $T 'starship' 'starship.toml') $dst
    if ((Read-Text $PROFILE) -notmatch 'starship init') {
        Add-Line $PROFILE 'starship init' 'Invoke-Expression (&starship init powershell)'
    }
}

function Apply-zed {
    $dir = Join-Path $env:APPDATA 'Zed'
    Put (Join-Path $T 'zed' 'neon-arcade.json') (Join-Path $dir 'themes' 'neon-arcade.json')
    Set-Json (Join-Path $dir 'settings.json') {
        param($json)
        $light = if ($json['theme'] -is [System.Collections.IDictionary] -and $json['theme']['light']) { $json['theme']['light'] } else { 'One Light' }
        $json['theme'] = [ordered]@{ mode = 'dark'; dark = 'Neon Arcade'; light = $light }
    }
}

function Apply-neovim {
    $dir = Join-Path $env:LOCALAPPDATA 'nvim'
    Put (Join-Path $T 'neovim' 'neon-arcade.lua') (Join-Path $dir 'colors' 'neon-arcade.lua')
    Put (Join-Path $T 'neovim' 'lualine-neon-arcade.lua') (Join-Path $dir 'lua' 'lualine' 'themes' 'neon-arcade.lua')
    if ((Test-Path (Join-Path $dir 'lazyvim.json')) -or (Read-Text (Join-Path $dir 'lua' 'config' 'lazy.lua')) -match 'LazyVim') {
        Put (Join-Path $T 'neovim' 'plugins-neon-arcade.lua') (Join-Path $dir 'lua' 'plugins' 'neon-arcade.lua')
    }
    else { Say "MANUAL: add 'colorscheme neon-arcade' to your Neovim config" }
}

function Apply-lazygit {
    $conf = Join-Path "$(lazygit --print-config-dir)".Trim() 'config.yml'
    $src = Join-Path $T 'lazygit' 'neon-arcade.yml'
    $old = Read-Text $conf
    if (-not $old -or -not $old.Trim()) { Put $src $conf }
    elseif ($old -match '(?m)^# Neon Arcade for lazygit') { Say "up to date: $conf" }
    elseif ($old -notmatch '(?m)^gui:') { Write-Text $conf ($old + "`n" + (Read-Text $src)) }
    else { Say "MANUAL: merge gui.theme from $src into $conf" }
}

function Apply-yazi { Put-Config (Join-Path $T 'yazi' 'theme.toml') (Join-Path $env:APPDATA 'yazi' 'config' 'theme.toml') }

function Apply-fastfetch { Put-Config (Join-Path $T 'fastfetch' 'config.jsonc') (Join-Path $Cfg 'fastfetch' 'config.jsonc') }

function Apply-wallpaper {
    $dst = Join-Path ([Environment]::GetFolderPath('MyPictures')) 'Neon-Arcade' 'neon-arcade-pixel-city.jpg'
    Put-Binary (Join-Path $Repo 'assets' 'neon-arcade-pixel-city.jpg') $dst
    $current = (Get-ItemProperty 'HKCU:\Control Panel\Desktop').WallPaper
    if ($current -eq $dst) { Say 'up to date: desktop wallpaper'; return }
    if ($DryRun) { Say "would set desktop wallpaper: $dst"; return }
    Add-Type -Namespace NeonArcade -Name Desktop -MemberDefinition @'
[DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
public static extern bool SystemParametersInfo(uint action, uint param, string path, uint flags);
'@
    # SPI_SETDESKWALLPAPER, persisted and broadcast to running apps
    if (-not [NeonArcade.Desktop]::SystemParametersInfo(20, 0, $dst, 3)) { throw 'could not set the wallpaper' }
    Say "set desktop wallpaper (previous: $current)"
}

$unknown = $Apps | Where-Object { $_ -notin $All }
if ($unknown) {
    Write-Host "unknown app: $unknown`nApps: $All"
    exit 2
}
$found, $missing = @(), @()
foreach ($app in $(if ($Apps) { $Apps } else { $All })) {
    if (Test-App $app) { $found += $app } else { $missing += $app }
}
Write-Host "Detected: $found"
Write-Host "Not found: $missing"
if ($List -or -not $found) { exit 0 }

if (-not $DryRun -and -not $Yes) {
    if ([Console]::IsInputRedirected) { Write-Host 'Not a terminal; pass -Yes to apply.'; exit 1 }
    if ((Read-Host 'Apply Neon Arcade to these apps? [y/N]') -notmatch '^[yY]') { exit 0 }
}

$failed = @()
foreach ($app in $found) {
    Write-Host "== $app"
    try { & "Apply-$app" }
    catch { Say "error: $_"; $failed += $app }
}
if ($failed) { Write-Host "Failed: $failed"; exit 1 }
