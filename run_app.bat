@echo off
chcp 65001 >nul

:: 检查Java是否已安装
where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 错误: 未找到Java命令。请确保JDK已安装并添加到系统PATH中。
    pause
    exit /b 1
)

:: 检查Maven是否已安装
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 错误: 未找到Maven命令。请确保Maven已安装并添加到系统PATH中。
    pause
    exit /b 1
)

:: 构建并运行应用程序
echo 正在构建应用程序...
mvn clean package -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo 构建失败，请检查错误信息。
    pause
    exit /b 1
)

:: 查找生成的JAR文件
for /f "delims=" %%i in ('dir /b /a-d target\*.jar') do set JAR_FILE=%%i

if not defined JAR_FILE (
    echo 错误: 未找到生成的JAR文件。
    pause
    exit /b 1
)

echo 构建成功，正在启动应用程序...
echo 应用启动后，可访问以下页面：
echo - 首页: http://localhost:8080/
echo - 车票查询: http://localhost:8080/tickets/search
java -jar target\%JAR_FILE%

pause