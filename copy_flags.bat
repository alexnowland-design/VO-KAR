@echo off
REM ============================================================
REM  Copies France's original flags from your HOI4 install into
REM  this mod, renamed for the new countries and cosmetic tags.
REM  1. Check that GAME below points to your HOI4 folder.
REM  2. Double-click this file. It must sit in the mod folder.
REM ============================================================
set "GAME=C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV"
set "MOD=%~dp0"

if not exist "%GAME%\gfx\flags\FRA.tga" (
    echo Could not find "%GAME%\gfx\flags\FRA.tga"
    echo Open this file in Notepad and fix the GAME line.
    pause
    exit /b 1
)

for %%D in (flags flags\medium flags\small) do call :copyset %%D
echo.
echo Done. Flags copied into "%MOD%gfx\flags"
pause
exit /b 0

:copyset
set "SRC=%GAME%\gfx\%~1"
set "DST=%MOD%gfx\%~1"
if not exist "%DST%" mkdir "%DST%"
REM  source ideology flag             new file name
call :one "%SRC%" "%DST%" FRA_communism  FRA_French_Commune
call :one "%SRC%" "%DST%" FRA_fascism    FRA_French_State_Fascist
call :one "%SRC%" "%DST%" FRA_communism  FCM
call :one "%SRC%" "%DST%" FRA_communism  FRA_FSSR
call :one "%SRC%" "%DST%" FRA_communism  FRA_Trotskyism
call :one "%SRC%" "%DST%" FRA_communism  FRA_RFSSR
call :one "%SRC%" "%DST%" FRA_communism  FAC
call :one "%SRC%" "%DST%" FRA_fascism    FNS
call :one "%SRC%" "%DST%" FRA            FRR
call :one "%SRC%" "%DST%" FRA_neutrality FRA_Kingdom_of_France
exit /b 0

:one
REM If the ideology flag does not exist, fall back to the plain FRA flag.
if exist "%~1\%~3.tga" (
    copy /Y "%~1\%~3.tga" "%~2\%~4.tga" >nul
) else (
    copy /Y "%~1\FRA.tga" "%~2\%~4.tga" >nul
)
echo   %~4.tga  ^<-  %~3.tga
exit /b 0
