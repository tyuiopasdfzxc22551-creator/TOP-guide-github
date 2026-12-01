@echo off
setlocal
REM Put the 5 WAV files in videos\audio\ named: daily-trip.wav vehicle-status.wav near-target.wav parking-engine-off.wav parking-engine-on.wav
REM Needs ffmpeg: either installed (in PATH) or ffmpeg.exe placed next to this file.
cd /d "%~dp0videos"

set "FF=ffmpeg"
where ffmpeg >nul 2>nul
if errorlevel 1 (
  if exist "%~dp0ffmpeg.exe" (
    set "FF=%~dp0ffmpeg.exe"
  ) else (
    echo.
    echo ERROR: ffmpeg was not found.
    echo Install it:  winget install Gyan.FFmpeg   ^(then close and reopen this window^)
    echo or copy ffmpeg.exe into the same folder as add-voice.bat
    echo.
    pause
    exit /b 1
  )
)

if not exist voiced mkdir voiced
for %%n in (daily-trip vehicle-status near-target parking-engine-off parking-engine-on) do (
  if exist "audio\%%n.wav" (
    echo Processing %%n ...
    "%FF%" -y -loglevel error -i "%%n.mp4" -i "audio\%%n.wav" -map 0:v -map 1:a -c:v copy -c:a aac "voiced\%%n.mp4"
  ) else (
    echo MISSING: videos\audio\%%n.wav
  )
)
echo.
echo Done. Output is in videos\voiced
pause
