@echo off
setlocal enabledelayedexpansion

:: Đường dẫn tới ffmpeg (nếu đã cài trong PATH thì không cần đổi)
:: set FFMPEG=ffmpeg
set "FFMPEG=%~dp0ffmpeg.exe"

:: Thư mục chứa mp3 đầu vào
set INPUT_DIR=input
:: Thư mục chứa mp3 đầu ra
set OUTPUT_DIR=output

if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

for %%F in ("%INPUT_DIR%\*.mp3") do (
    echo Đang xử lý: %%~nxF

     :: Tạo timestamp (yyyyMMdd_HHmmss)
    for /f "tokens=2 delims==" %%a in ('"wmic os get localdatetime /value"') do set ldt=%%a
    set timestamp=!ldt:~0,8!_!ldt:~8,6!

    :: Random tempo (0.98–1.05)
    set /a tempo_rand=!random! %% 8 + 98
    set tempo=1.!tempo_rand!
    if !tempo! LSS 0.98 set tempo=0.98
    if !tempo! GTR 1.05 set tempo=1.05

    :: Random pitch (0.99–1.02)
    set /a pitch_rand=!random! %% 4 + 99
    set pitch=1.0!pitch_rand!
    if !pitch! LSS 0.99 set pitch=0.99
    if !pitch! GTR 1.02 set pitch=1.02

    :: Random volume (0.95–1.05)
    set /a vol_rand=!random! %% 11 + 95
    set volume=1.!vol_rand!
    if !volume! LSS 0.95 set volume=0.95
    if !volume! GTR 1.05 set volume=1.05

    echo Tempo=!tempo!, Pitch=!pitch!, Volume=!volume!

    "%FFMPEG%" -y -i "%%F" ^
      -map_metadata -1 -vn ^
      -filter_complex "[0:a]atempo=!tempo!,asetrate=44100*!pitch!,aresample=44100,volume=!volume![main];anoisesrc=d=3600:a=0.001[noise];[main][noise]amix=inputs=2:duration=first:dropout_transition=2[out]" ^
      -map "[out]" -c:a libmp3lame -ar 44100 -ac 2 -b:a 192k ^
      -write_xing 0 ^
       "%OUTPUT_DIR%\%%~nF_!timestamp!_clean.mp3"
)

echo ==== Hoàn tất! ====
exit
