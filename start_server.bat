@echo off
chcp 65001 >nul
title StudyHub 网站服务器 - xzh117922
echo ========================================
echo    StudyHub 学习资源分享平台
echo    自定义域名：xzh117922
echo ========================================
echo.
echo [1/3] 正在设置本地域名 xzh117922 ...
echo 127.0.0.1 xzh117922 >> %windir%\System32\drivers\etc\hosts
echo 127.0.0.1 www.xzh117922.com >> %windir%\System32\drivers\etc\hosts
echo 域名设置完成！
echo.
echo [2/3] 正在启动网站服务器（端口80）...
echo.
echo ========================================
echo    服务器启动成功！
echo    访问地址：http://xzh117922
echo    或访问：http://www.xzh117922.com
echo ========================================
echo.
echo 提示：不要关闭此窗口，关闭后网站无法访问
echo 按 Ctrl+C 可以停止服务器
echo.
python -m http.server 80
if errorlevel 1 (
    echo.
    echo Python启动失败，尝试使用python3...
    python3 -m http.server 80
)
if errorlevel 1 (
    echo.
    echo Python启动失败，尝试使用py...
    py -m http.server 80
)
if errorlevel 1 (
    echo.
    echo ========================================
    echo    错误：未检测到Python！
    echo    请先安装Python后再运行
    echo    下载地址：www.python.org
    echo ========================================
    echo.
    pause
)
