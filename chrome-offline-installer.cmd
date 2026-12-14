@echo off
setlocal
COLOR 0a
cls
echo Google Chrome Browser Downloader ...
echo This script doesn't need admin rights.
pause
echo.
echo Please wait, until the downloads are finished...
echo.

if exist ChromeStandaloneSetup64.exe del /f /q ChromeStandaloneSetup64.exe
if exist ChromeStandaloneSetup.exe del /f /q ChromeStandaloneSetup.exe
if exist GoogleChrome.dmg del /f /q GoogleChrome.dmg

powershell -noprofile "try { Start-BitsTransfer -DisplayName ChromeStandaloneSetup64.exe -Source https://dl.google.com/tag/s/appguid%%3D%%7B8A69D345-D564-463C-AFF1-A69D9E530F96%%7D%%26iid%%3D%%7BCEC27557-0338-A6BE-F10F-A625517C44BB%%7D%%26lang%%3Den%%26browser%%3D3%%26usagestats%%3D0%%26appname%%3DGoogle%%2520Chrome%%26needsadmin%%3Dtrue%%26ap%%3Dx64-stable%%26installdataindex%%3Ddefaultbrowser/update2/installers/ChromeStandaloneSetup64.exe -Destination ChromeStandaloneSetup64.exe -ErrorAction Stop; Write-Host '[OK] Chrome 64-bit downloaded.' } catch { Write-Host '[FAILED] Chrome 64-bit -' $_.Exception.Message }"

powershell -noprofile "try { Start-BitsTransfer -DisplayName ChromeStandaloneSetup.exe -Source https://dl.google.com/tag/s/appguid%%3D%%7B8A69D345-D564-463C-AFF1-A69D9E530F96%%7D%%26iid%%3D%%7BCEC27557-0338-A6BE-F10F-A625517C44BB%%7D%%26lang%%3Den%%26browser%%3D3%%26usagestats%%3D0%%26appname%%3DGoogle%%2520Chrome%%26needsadmin%%3Dtrue/update2/installers/ChromeStandaloneSetup.exe -Destination ChromeStandaloneSetup.exe -ErrorAction Stop; Write-Host '[OK] Chrome 32-bit downloaded.' } catch { Write-Host '[FAILED] Chrome 32-bit -' $_.Exception.Message }"

powershell -noprofile "try { Start-BitsTransfer -DisplayName GoogleChrome.dmg -Source https://dl.google.com/chrome/mac/stable/GGRO/googlechrome.dmg -Destination GoogleChrome.dmg -ErrorAction Stop; Write-Host '[OK] Chrome (macOS DMG) downloaded.' } catch { Write-Host '[FAILED] Chrome macOS DMG -' $_.Exception.Message }"

echo.
echo Done. Check the messages above - anything marked [FAILED] did not download.
pause
exit
