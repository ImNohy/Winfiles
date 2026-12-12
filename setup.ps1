$Repo = "$PSScriptRoot\.config"
$Config = "$HOME\.config"
$ScoopPersist = "$HOME\scoop\persist"

function Link-Item ($LinkPath, $TargetPath) {
    if (-not (Test-Path $TargetPath)) {
        Write-Warning "Target missing, skipping: $TargetPath"
        return
    }

    if (Get-Item $LinkPath -Force -ErrorAction SilentlyContinue) {
        Remove-Item $LinkPath -Force -Recurse
    }

    New-Item -ItemType SymbolicLink -Path $LinkPath -Target $TargetPath | Out-Null
    Write-Host "Linked: $LinkPath -> $TargetPath"
}

Write-Host "Linking files from: $Repo"

New-Item -ItemType Directory -Force -Path "$Config" | Out-Null

# whkd
Link-Item "$Config\whkdrc" "$Repo\whkdrc"

# komorebi
New-Item -ItemType Directory -Force -Path "$Config\komorebi" | Out-Null
Link-Item "$Config\komorebi\applications.json" "$Repo\komorebi\applications.json"
Link-Item "$Config\komorebi\komorebi.json" "$Repo\komorebi\komorebi.json"

# yasb + CSS subfolders
New-Item -ItemType Directory -Force -Path "$Config\yasb" | Out-Null
Link-Item "$Config\yasb\config.yaml" "$Repo\yasb\config.yaml"
Link-Item "$Config\yasb\styles.css" "$Repo\yasb\styles.css"
Link-Item "$Config\yasb\general" "$Repo\yasb\general"
Link-Item "$Config\yasb\modules" "$Repo\yasb\modules"

# Alacritty
New-Item -ItemType Directory -Force -Path "$Config\alacritty" | Out-Null
Link-Item "$env:APPDATA\alacritty\alacritty.toml" "$Repo\alacritty\alacritty.toml"
Link-Item "$env:APPDATA\alacritty\rose-pine.toml" "$Repo\alacritty\rose-pine.toml"

# Fastfetch
New-Item -ItemType Directory -Force -Path "$Config\fastfetch" | Out-Null
Link-Item "$Config\fastfetch\config.jsonc" "$Repo\fastfetch\config.jsonc"

# Oh My Posh
New-Item -ItemType Directory -Force -Path "$Config\ohmyposh" | Out-Null
Link-Item "$Config\ohmyposh\config.toml" "$Repo\ohmyposh\config.toml"

# Git
New-Item -ItemType Directory -Force -Path "$Config\git" | Out-Null
Link-Item "$Config\git\config" "$Repo\git\config"

# Scoop
New-Item -ItemType Directory -Force -Path "$Config\scoop" | Out-Null
Link-Item "$Config\scoop" "$Repo\scoop"

# PowerShell 7
$PwshPersist = "$ScoopPersist\pwsh"
New-Item -ItemType Directory -Force -Path $PwshPersist | Out-Null
Link-Item "$PwshPersist\Microsoft.PowerShell_profile.ps1" "$Repo\pwsh\Microsoft.PowerShell_profile.ps1"

# VSCode Profile
New-Item -ItemType Directory -Force -Path "$Config\vscode" | Out-Null
Link-Item "$Config\vscode\Default.code-profile" "$Repo\vscode\Default.code-profile"
