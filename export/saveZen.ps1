param(
    [string]$OutDir = $PSScriptRoot
)

7z a "$OutDir\zen-browser.7z" "$HOME\scoop\persist\zen-browser\profile\*"   "-xr!cache2" "-xr!shader-cache" "-xr!startupCache" "-xr!https+++*" "-xr!*.sqlite-wal" "-xr!*.sqlite-shm"
