# 火车票订票系统

## 项目简介
火车票订票系统是一个基于Spring Boot开发的Web应用，提供用户在线查询、预订、管理火车票的功能，同时支持管理员进行用户管理和票务管理。

## 系统要求
- JDK 17或更高版本
- Maven 3.6或更高版本
- MySQL 8.0或更高版本

## 快速开始

### 构建与启动
1. 打开命令提示符或PowerShell
2. 导航到项目根目录（`d:\RailwayBook`）
3. 执行以下命令构建项目：
   ```bash
   mvn clean package -DskipTests
   ```
4. 构建成功后，执行以下命令启动应用程序：
   ```bash
   java -jar target\RailwayBook-0.0.1-SNAPSHOT.jar
   ```

### 便捷启动方式
项目根目录下提供了`run_app.bat`脚本，双击即可快速启动应用程序（Windows环境）。

## 系统访问
应用启动后，可通过以下URL访问系统：
- 首页: http://localhost:8080/
- 登录/注册: http://localhost:8080/auth/login
- 车票查询: http://localhost:8080/tickets/search
- 管理员仪表盘: http://localhost:8080/admin/dashboard

## 功能列表

### 用户功能
1. **车票查询**：根据出发地、目的地、日期查询可用车票
2. **车票预订**：在线预订火车票
3. **我的车票**：查看和管理已预订的车票
4. **个人信息管理**：查看和更新个人信息
5. **车票改签**：申请改签已预订的车票
6. **退票申请**：提交退票申请

### 管理员功能
1. **仪表盘**：查看系统统计数据和待处理请求
2. **用户管理**：查看、编辑和删除用户信息
3. **票务管理**：处理用户的退票和改签请求
4. **列车管理**：管理列车信息（增删改查）

## 技术栈
- **后端框架**：Spring Boot, Spring MVC, Spring Data JPA
- **前端技术**：JSP, Bootstrap 5, Font Awesome
- **数据库**：MySQL
- **构建工具**：Maven

## 注意事项
- 开发环境下密码以明文形式存储，生产环境应使用密码加密机制
- 确保数据库连接信息正确配置，否则应用无法正常启动
- 应用默认使用8080端口，如需修改请在application.properties中调整