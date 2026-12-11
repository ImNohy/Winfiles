# Disable Windows Script Host
New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows Script Host\Settings" -Force | Out-Null
New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows Script Host\Settings" -Name "Enabled" -Value 0 -PropertyType DWord -Force




# full mapping from Computer\HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\
# {0ddd015d-b06c-45d5-8c4c-f59713854639} local pictures -> pictures
# {18989B1D-99B5-455B-841C-AB7C74E4DDFC} my video -> videos
# {1AC14E77-02E7-4E5D-B744-2EB1AE5198B7} system
# {2112AB0A-C86A-4ffe-A368-0DE96E47012E} music library -> music.library-ms
# {2400183A-6185-49FB-A2D8-4A392A602BA3} common videos -> videos
# {24D89E24-2F19-4534-9DDE-6A6671FBB8FE} onedrivedocumets -> Documents
# {2B20DF75-1EDA-4039-8097-38798227D5B7} camerarolllibrary -> Cameraroll.library-ms
# {3214FAB5-9757-4298-BB61-92A9DEAA44FF} commonmusic -> music
# {339719B5-8C47-4894-94C2-D8F77ADD44A6} onedrivepictures -> pictures
# {33E28130-4E1E-4676-835A-98395C3BC3BB} mu pictures -> pictures
# {35286a68-3c57-41a1-bbb1-0eae73d76c95} local videos -> videos
# {374DE290-123F-4565-9164-39C4925E467B} Downloads -> Downloads
# {491E922F-5643-4af4-A7EB-4E7A138D8174} videoslibrary - videos.library-ms
# {4BD8D571-6D19-48D3-BE97-422220080E43} my music -> music
# {52528A6B-B9E3-4add-B60D-588C2DBA842D} homegrouperfolder
# {56784854-C6CB-462B-8169-88E350ACB882} contacts -> contacts
# {767E6811-49CB-4273-87C2-20F355E1085B} OneDrivecameraroll -> camera roll
# {905e63b6-c1bf-494e-b29c-65b732d3d21a} program files
# {9B74B6A3-0DFD-4f11-9E78-5F7800F2E772} homegroupercurrentuserfolder
# {a0c69a99-21c8-4671-8703-7934162fcf1d} local music -> music
# {A302545D-DEFF-464b-ABE8-61C8648D939B} userlibrariesfolder
# {A990AE9F-A03B-4e80-94BC-9912D7504104} pictureslibrary -> pictures.library-ms
# {B4BFCC3A-DB2C-424C-B029-7FE99A87C641} desktop -> desktop
# {B6EBFB86-6907-413C-9AF7-4FC2ABF07CC5} commonpictures -> pictures
# {C3F2459E-80D6-45DC-BFEF-1F769F2BE730} onedrivemusic -> music
# {D65231B0-B2F1-4857-A4CE-A8E7C6EA7D27} systemX86
# {DE92C1C7-837F-4F69-A3BB-86E631204A23} playlists -> playlists
# {E25B5812-BE88-4bd9-94B0-29233477B6C3} savedpictureslibrary -> savedpictures.library-ms
# {ED4824AF-DCE4-45A8-81E2-FC7965083634} commondocuments -> Documents
# {F38BF404-1D43-42F2-9305-67DE0B28FC23} windows
# {f3ce0f7c-4901-4acc-8648-d5d44b04ef8f} userfilesfolder
# {f42ee2d3-909f-4907-8871-4c22fc0bf756} localdocuments -> Documents
# {FD228CB7-AE11-4AE3-864C-16F3910AB8FE} fonts
# {FDD39AD0-238F-46AF-ADB4-6C85480369C7} Personal -> Documents


# # Remove "Special Directories"
# $DirectoriesToRemove = @(
#     "{0DB7E03F-FC29-4DC6-9020-FF41B59E513A}",  # 3D Objects
#     "{f86fa3ab-70d2-4fc7-9c99-fcbf05467f3a}",  # Videos
#     "{56784854-C6CB-462b-8169-88E350ACB882}",  # Contacts
#     "{7d1d3a04-debb-4115-95cf-2f29da2920da}",  # Searches
#     "{4C5C32FF-BB9D-43b0-B5B4-2D72E54EAAA4}",  # Saved Games
#     "{bfb9d5e0-c6a9-404c-b2b2-ae6db6af4968}",  # Links
#     "{1777F761-68AD-4D8A-87BD-30B759FA33DD}",  # Favorites
#     "{018D5C66-4533-4307-9B53-224DE2ED1FE6}",  # OneDrive (Personal)
#     "{04271989-C4D2-6CBE-3D5B-2F4DC4505F87}",  # OneDrive (Business)
#     "{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}",  # Network
#     # ------------------------------------- #
#     # "{B4BFCC3A-DB2C-424C-B029-7FE99A87C641}",  # Desktop
#     # "{d3162b92-9365-467a-956b-92703aca08af}",  # Documents
#     # "{088e3905-0323-4b02-9826-5d99428e115f}",  # Downloads
#     # "{3dfdf296-dbec-4fb4-81d1-6a3438bcf4de}",  # Music
#     # "{24ad3ad4-a569-4530-98e1-ab02f9417aa8}",  # Pictures
#     # "{679f85cb-0220-4080-b29b-5540cc05aab6}",  # Quick Access
#     # "{031E4825-7B94-4dc3-B131-E946B44C8DD5}",  # Libraries
# )

# foreach ($UUID in $DirectoriesToRemove) {
#     New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FolderDescriptions\${UUID}" -Name "Hide" -Value 1 -PropertyType DWord -Force
# }
