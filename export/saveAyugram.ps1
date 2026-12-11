param(
    [string]$OutDir = $PSScriptRoot
)

7z a "$OutDir\ayugram-tdata.7z" "$HOME\scoop\persist\ayugram\tdata\*" "-xr!cache" "-xr!media_cache" "-xr!emoji"
