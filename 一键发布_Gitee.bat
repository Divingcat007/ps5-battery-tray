@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   PS5 手柄电量托盘工具 - 推送到 Gitee
echo ============================================
echo.
echo 仓库地址: https://gitee.com/ps5-battery-tray/ps5-battery-tray.git
echo.
echo 如果弹出登录框：
echo   用户名: 你的 Gitee 用户名（登录用的那个，不是昵称）
echo   密码:   私人令牌（不是账号密码）
echo.
echo --------------------------------------------
echo  还没令牌？先做这一步：
echo  打开 https://gitee.com/profile/personal_access_tokens
echo  点「生成新令牌」，勾选 projects 权限，复制令牌备用
echo --------------------------------------------
echo.
pause

git remote add origin "https://gitee.com/ps5-battery-tray/ps5-battery-tray.git" 2>nul
if errorlevel 1 git remote set-url origin "https://gitee.com/ps5-battery-tray/ps5-battery-tray.git"
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo [推送失败] 常见原因：
    echo   1. 用户名/令牌填错 — 用户名是登录用的，不是昵称"潜水的猫猫"
    echo   2. 令牌没勾 projects 权限
    echo   3. 仓库不是空的（建仓库时勾了 README）
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   发布成功！
echo   打开 https://gitee.com/ps5-battery-tray/ps5-battery-tray 查看
echo ============================================
echo.
pause
