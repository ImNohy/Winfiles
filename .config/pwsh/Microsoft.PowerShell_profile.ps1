[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Set-PSReadLineKeyHandler -Chord Ctrl+p -Function PreviousHistory
Set-PSReadLineKeyHandler -Chord Ctrl+n -Function NextHistory

oh-my-posh init pwsh --config ~\.config\ohmyposh\config.toml | Invoke-Expression
