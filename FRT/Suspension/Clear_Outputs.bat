@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

pushd "%~dp0"

set "DIR1=KinematicTools\Output"
set "DIR2=Optimalization\Output"
set "DIR3=Suspension 2027\Output"

echo ============================================================
echo   Suspension - Szimulacios Output mappak uritese
echo ============================================================
echo.
echo Erintett mappak (View_Results.m es .gitkeep megmarad):

set /a TOTAL_FOUND=0
for %%T in ("%DIR1%" "%DIR2%" "%DIR3%") do (
    set "TARGET=%%~T"
    set /a COUNT=0
    if exist "!TARGET!\" (
        for %%F in ("!TARGET!\*") do (
            if /I not "%%~nxF"=="View_Results.m" if /I not "%%~nxF"==".gitkeep" (
                set /a COUNT+=1
            )
        )
        for /d %%D in ("!TARGET!\*") do (
            set /a COUNT+=1
        )
        echo   - !TARGET!  ^(!COUNT! torlendo elem^)
        set /a TOTAL_FOUND+=COUNT
    ) else (
        echo   - !TARGET!  ^(mappa nem letezik^)
    )
)

echo.
if !TOTAL_FOUND! EQU 0 (
    echo Nincs torlendo szimulacios fajl egyik Output mappaban sem.
    echo.
    popd
    pause
    exit /b 0
)

choice /C IN /N /M "Biztosan torolni akarod az osszes (!TOTAL_FOUND!) elemet? [I/N]: "
if errorlevel 2 (
    echo.
    echo Megszakitva, semmi nem lett torolve.
    echo.
    popd
    pause
    exit /b 0
)

echo.
set /a TOTAL_DELETED=0
for %%T in ("%DIR1%" "%DIR2%" "%DIR3%") do (
    set "TARGET=%%~T"
    if exist "!TARGET!\" (
        for %%F in ("!TARGET!\*") do (
            if /I not "%%~nxF"=="View_Results.m" if /I not "%%~nxF"==".gitkeep" (
                del /f /q "%%~F" >nul 2>&1
                if not exist "%%~F" (
                    set /a TOTAL_DELETED+=1
                ) else (
                    echo [FIGYELEM] Nem sikerult torolni: %%~F
                )
            )
        )
        for /d %%D in ("!TARGET!\*") do (
            rd /s /q "%%~D" >nul 2>&1
            if not exist "%%~D" (
                set /a TOTAL_DELETED+=1
            ) else (
                echo [FIGYELEM] Nem sikerult torolni: %%~D
            )
        )
    )
)

echo Kesz - torolve: !TOTAL_DELETED! elem.
echo.
popd
pause
exit /b 0
