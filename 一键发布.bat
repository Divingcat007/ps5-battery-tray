@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   PS5 手柄电量托盘工具 - GitHub 一键发布
echo ============================================
echo.

where gh >nul 2>&1
if errorlevel 1 (
    echo [错误] 未安装 GitHub CLI。
    echo 请先运行: winget install --id GitHub.cli -e
    echo 装完后重新打开终端，再运行 gh auth login 登录。
    echo.
    pause
    exit /b 1
)

gh auth status >nul 2>&1
if errorlevel 1 (
    echo [错误] 尚未登录 GitHub。
    echo 请先运行: gh auth login
    echo.
    pause
    exit /b 1
)

echo [1/4] 初始化 git 仓库...
if not exist ".git" git init

echo [2/4] 添加文件...
git add README.md "发布说明.md" "PS5 + G7 Pro 双手柄_v1.1.0.exe" "PS5手柄电量_v1.0.9.exe" "PS5手柄电量_v1.0.8.exe"

echo [3/4] 提交...
git commit -m "PS5 + G7 Pro 手柄电量托盘工具 v1.0.8-v1.1.0"

echo [4/4] 创建仓库并推送...
gh repo create ps5-battery-tray --public --source=. --remote=origin --push

if errorlevel 1 (
    echo.
    echo [提示] 仓库可能已存在或名称被占用。若名称冲突，
    echo 请把本脚本里的 ps5-battery-tray 改成别的名字再运行。
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   发布成功！
echo   接下来请到仓库 Settings - Topics 添加 gamepad 标签，
echo   项目即可出现在 github.com/topics/gamepad
echo ============================================
echo.
gh repo view --web
pause
