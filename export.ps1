foreach ($File in Get-ChildItem -Path "$PSScriptRoot\export" -Recurse -File) {
    & $File.FullName "$PSScriptRoot\dist"
}
