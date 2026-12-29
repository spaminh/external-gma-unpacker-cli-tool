cd %1
for /f %%F  in ('dir /b ^| findstr /i "\.gma$"') do ..\..\Gmad extract -file %%F
for /f %%F in ('dir /b /a:d') do move %%F "C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\addons"
cd ..\