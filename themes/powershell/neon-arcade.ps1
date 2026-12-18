# Neon Arcade — warna syntax PSReadLine untuk PowerShell 7+
# Pakai: tambahkan baris ini ke $PROFILE, lalu buka terminal baru:
#   . "$HOME\Documents\PowerShell\neon-arcade.ps1"
#
# Untuk warna window/tab, pasang skema Windows Terminal
# themes/windows-terminal/neon-arcade.json lalu set colorScheme
# profil PowerShell ke "Neon Arcade".

if (Get-Module -ListAvailable -Name PSReadLine) {
    Set-PSReadLineOption -Colors @{
        Default   = '#ece7ff'
        Command   = '#ff5cc8'
        Parameter = '#4bf0e6'
        Operator  = '#8cf7f0'
        Variable  = '#e6a8ff'
        String    = '#5df2a0'
        Number    = '#ffd866'
        Type      = '#61b8ff'
        Member    = '#d57bff'
        Keyword   = '#ff5cc8'
        Comment   = '#8076ab'
        Error     = '#ff6188'
        Selection = '#3d2a78'
    }
}
