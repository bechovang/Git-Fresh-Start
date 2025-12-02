@echo off
chcp 65001 >nul
color 0A
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║        GIT FRESH START - Reset & Clean History            ║
echo ║                  Version 1.0                               ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo ⚠️  CANH BAO: Script nay se XOA VINH VIEN toan bo lich su Git!
echo.
echo 📋 Script se thuc hien:
echo    [1] Xoa thu muc .git
echo    [2] Khoi tao Git repository moi
echo    [3] Add tat ca files hien tai
echo    [4] Tao commit dau tien
echo    [5] Doi ten branch thanh 'main'
echo    [6] Cau hinh remote origin
echo    [7] Force push len GitHub
echo.
echo ════════════════════════════════════════════════════════════
echo.

REM Kiem tra xem co dang trong Git repo khong
if not exist .git (
    echo ❌ Khong tim thay thu muc .git
    echo    Ban co dang o trong Git repository khong?
    echo.
    pause
    exit /b 1
)

REM Xac nhan tu nguoi dung
set /p confirm="🔴 Ban co CHAC CHAN muon tiep tuc? (yes/no): "
if /i not "%confirm%"=="yes" (
    echo.
    echo ✋ Da huy. Khong co gi thay doi.
    echo.
    pause
    exit /b 0
)

echo.
echo ════════════════════════════════════════════════════════════
echo.

REM Buoc 1: Backup (tuy chon)
echo [1/7] 💾 Tao backup branch (tuy chon)...
set /p backup="Ban co muon tao backup branch truoc khong? (y/n): "
if /i "%backup%"=="y" (
    for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
    git branch backup-%mydate% 2>nul
    git push origin backup-%mydate% 2>nul
    echo ✓ Da tao backup-!mydate!
)

REM Buoc 2: Xoa thu muc .git
echo.
echo [2/7] 🗑️  Dang xoa thu muc .git cu...
rmdir /s /q .git
if exist .git (
    echo ❌ Loi: Khong the xoa .git
    echo    Vui long dong Git GUI/GitKraken va thu lai
    pause
    exit /b 1
)
echo ✓ Da xoa .git cu

REM Buoc 3: Khoi tao repo moi
echo.
echo [3/7] 🆕 Dang khoi tao Git repo moi...
git init
if errorlevel 1 (
    echo ❌ Loi khi khoi tao Git
    pause
    exit /b 1
)
echo ✓ Da khoi tao repo moi

REM Buoc 4: Add tat ca files
echo.
echo [4/7] 📦 Dang add tat ca files...
git add .
if errorlevel 1 (
    echo ❌ Loi khi add files
    pause
    exit /b 1
)
echo ✓ Da add tat ca files

REM Buoc 5: Commit
echo.
echo [5/7] 💾 Dang tao commit dau tien...
git commit -m "Initial commit - Fresh start"
if errorlevel 1 (
    echo ❌ Loi khi commit
    pause
    exit /b 1
)
echo ✓ Da commit thanh cong

REM Buoc 6: Doi ten branch thanh main
echo.
echo [6/7] 🔄 Dang doi ten branch thanh 'main'...
git branch -M main
if errorlevel 1 (
    echo ❌ Loi khi doi ten branch
    pause
    exit /b 1
)
echo ✓ Da doi ten branch thanh 'main'

REM Buoc 7: Cau hinh remote
echo.
echo [7/7] 🔗 Dang cau hinh remote origin...

REM Lay URL tu remote cu hoac nhap moi
for /f "tokens=*" %%i in ('git config --get remote.origin.url 2^>nul') do set REPO_URL=%%i

if "%REPO_URL%"=="" (
    echo.
    set /p REPO_URL="Nhap GitHub repository URL: "
) else (
    echo Tim thay remote cu: %REPO_URL%
    set /p use_old="Su dung URL nay? (y/n): "
    if /i not "%use_old%"=="y" (
        set /p REPO_URL="Nhap GitHub repository URL moi: "
    )
)

git remote remove origin 2>nul
git remote add origin %REPO_URL%
if errorlevel 1 (
    echo ❌ Loi khi cau hinh remote
    pause
    exit /b 1
)
echo ✓ Da cau hinh remote: %REPO_URL%

REM Buoc 8: Force push
echo.
echo ════════════════════════════════════════════════════════════
echo.
echo 🚀 San sang FORCE PUSH len GitHub!
echo    Repository: %REPO_URL%
echo    Branch: main
echo.
set /p push_confirm="⚠️  XAC NHAN LAN CUOI - Push ngay bay gio? (yes/no): "
if /i not "%push_confirm%"=="yes" (
    echo.
    echo ✋ Da huy push. Ban co the push thu cong sau:
    echo    git push -u origin main --force
    echo.
    pause
    exit /b 0
)

echo.
echo 📤 Dang push...
git push -u origin main --force
if errorlevel 1 (
    echo.
    echo ❌ Loi khi push!
    echo    Co the ban can dang nhap GitHub hoac kiem tra quyen truy cap
    echo.
    pause
    exit /b 1
)

echo.
echo ════════════════════════════════════════════════════════════
echo.
echo ✅ HOAN TAT!
echo.
echo 🎉 Da xoa toan bo lich su Git va tao commit moi!
echo.
echo 📊 Thong tin:
echo    Repository: %REPO_URL%
echo    Branch: main
echo    Commit: Initial commit - Fresh start
echo.
echo ════════════════════════════════════════════════════════════
echo.
pause