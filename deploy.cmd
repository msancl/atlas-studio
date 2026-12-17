@echo off
setlocal
cd /d "%~dp0"

set /p "message=Enter commit name: "

if not defined message (
    echo Commit name cannot be empty.
    exit /b 1
)

call npm run build || exit /b 1
git add . || exit /b 1
git commit -m "%message%" || exit /b 1
git push || exit /b 1

echo.
echo Successfully pushed to GitHub.
echo GitHub Pages deployment has been triggered.
echo https://msancl.github.io/atlas-studio/