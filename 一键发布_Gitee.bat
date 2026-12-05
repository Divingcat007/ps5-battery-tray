@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   PS5 手柄电量托盘工具 - Gitee 一键发布
echo   （国内直连，无需加速器）
echo ============================================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo [错误] 未安装 git。
    pause
    exit /b 1
)

echo 请确认已注册 Gitee 账号并新建了空仓库。
echo 仓库地址形如：https://gitee.com/你的用户名/ps5-battery-tray.git
echo.
set /p REPO=请输入你的 Gitee 仓库地址:

if "%REPO%"=="" (
    echo [错误] 地址不能为空。
    pause
    exit /b 1
)

echo.
echo [1/4] 初始化 git 仓库...
if not exist ".git" git init

echo [2/4] 配置 git 用户信息...
git config user.name "Battery Tray Contributor"
git config user.email "contributor@example.com"

echo [3/4] 添加文件并提交...
git add README.md "发布说明.md" "PS5 + G7 Pro 双手柄_v1.1.0.exe" "PS5手柄电量_v1.0.9.exe" "PS5手柄电量_v1.0.8.exe"
git commit -m "PS5 + G7 Pro 手柄电量托盘工具 v1.0.8-v1.1.0"

echo [4/4] 推送到 Gitee...
git remote add origin "%REPO%" 2>nul
if errorlevel 1 git remote set-url origin "%REPO%"
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo [提示] 推送失败，请检查：
    echo   1. 仓库地址是否正确（https 开头，.git 结尾）
    echo   2. 弹出登录框时输入 Gitee 账号密码
    echo   3. 仓库是否已创建且为空
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   发布成功！打开你的 Gitee 仓库页面即可看到三个版本 exe。
echo ============================================
echo.
pause
