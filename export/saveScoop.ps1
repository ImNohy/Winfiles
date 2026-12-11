param(
    [string]$OutDir = $PSScriptRoot
)

scoop export > "$OutDir\scoopfile.json"
