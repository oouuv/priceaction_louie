@echo off
chcp 65001 >nul
echo ============================================
echo   价格行为 - Windows 快速启动
echo ============================================
echo.

:: 检查 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未找到 Python，请先安装 Python 3.11+
    echo          https://www.python.org/downloads/
    echo         安装时勾选 "Add Python to PATH"
    pause
    exit /b 1
)

:: 显示 Python 版本
for /f "tokens=2" %%v in ('python --version 2^>^&1') do set PYVER=%%v
echo Python 版本: %PYVER%

:: 解析主版本号和次版本号
for /f "tokens=1,2 delims=." %%a in ("%PYVER%") do (
    set MAJOR=%%a
    set MINOR=%%b
)

:: 检查 >= 3.11
if %MAJOR% LSS 3 (
    echo [错误] 需要 Python 3.11+，当前版本 %PYVER%
    pause
    exit /b 1
)
if %MAJOR% EQU 3 if %MINOR% LSS 11 (
    echo [错误] 需要 Python 3.11+，当前版本 %PYVER%
    pause
    exit /b 1
)

echo ============================================
echo   选择启动方式
echo ============================================
echo.
echo   [1] 快速预览 - 只安装 mkdocs，直接用已有文档启动
echo   [2] 完整安装 - 安装 minerupress + mkdocs，可修改重新导出
echo   [3] 退出
echo.
set /p choice="请输入选项 (1/2/3): "

if "%choice%"=="3" exit /b 0

echo.
echo ============================================
echo   创建虚拟环境并安装依赖
echo ============================================

:: 创建 venv
if not exist .venv (
    python -m venv .venv
    echo 虚拟环境已创建
) else (
    echo 虚拟环境已存在，跳过创建
)

:: 激活 venv
call .venv\Scripts\activate.bat

:: 升级 pip
python -m pip install --upgrade pip -q

:: 安装 mkdocs-material（两种方式都需要）
echo 安装 mkdocs-material ...
pip install mkdocs-material -q
echo 完成

if "%choice%"=="2" (
    echo 安装 minerupress ...
    pip install "minerupress[all]" -q
    echo 完成
)

echo.
echo ============================================
if "%choice%"=="1" goto serve
if "%choice%"=="2" goto full

:full
echo   重新导出文档 ...
echo ============================================
minerupress export book.yml --allow-missing-boundaries
echo.

:serve
echo   启动预览服务器
echo ============================================
echo.
echo   打开浏览器访问: http://127.0.0.1:8000
echo   按 Ctrl+C 停止服务器
echo.
mkdocs serve --dev-addr 127.0.0.1:8000

pause
