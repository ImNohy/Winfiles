7z a "$HOME\Downloads\ayugram-tdata.7z" "$HOME\scoop\persist\ayugram\tdata\*" "-xr!cache" "-xr!media_cache" "-xr!emoji"
7z a "$HOME\Downloads\zen-browser.7z" "$HOME\scoop\persist\zen-browser\profile\*"   "-xr!cache2" "-xr!shader-cache" "-xr!startupCache" "-xr!https+++*" "-xr!*.sqlite-wal" "-xr!*.sqlite-shm"
