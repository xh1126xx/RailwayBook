# 火车票订票系统使用指南

## 系统要求
1. JDK 17或更高版本
2. Maven 3.6或更高版本
3. MySQL 8.0或更高版本

## 环境配置
### 设置JAVA_HOME环境变量
1. 找到您的JDK安装目录（例如：`C:\Program Files\Java\jdk-17`）
2. 右键点击"此电脑" -> "属性" -> "高级系统设置" -> "环境变量"
3. 在"系统变量"下点击"新建"
4. 变量名输入`JAVA_HOME`，变量值输入您的JDK安装目录
5. 点击"确定"保存
6. 在"系统变量"中找到`Path`变量，点击"编辑"
7. 点击"新建"，输入`%JAVA_HOME%\bin`
8. 点击"确定"保存所有更改

### 设置MAVEN_HOME环境变量
1. 找到您的Maven安装目录（例如：`C:\apache-maven-3.8.6`）
2. 按照上述步骤创建`MAVEN_HOME`环境变量，变量值为您的Maven安装目录
3. 在`Path`变量中添加`%MAVEN_HOME%\bin`

### 配置数据库
1. 启动MySQL服务
2. 创建名为`railway_book`的数据库
3. 更新`src\main\resources\application.properties`文件中的数据库连接信息

## 启动应用程序
1. 打开命令提示符或PowerShell
2. 导航到项目根目录（`d:\RailwayBook`）
3. 执行以下命令构建项目：
   ```
   mvn clean package -DskipTests
   ```
4. 构建成功后，执行以下命令启动应用程序：
   ```
   java -jar target\RailwayBook-0.0.1-SNAPSHOT.jar
   ```

## 访问系统
应用启动后，可通过以下URL访问系统：
- 首页: http://localhost:8080/
- 车票查询: http://localhost:8080/tickets/search

## 功能列表
1. 车票查询
2. 车票预订
3. 我的车票管理
4. 个人信息管理
5. 车票改签
6. 管理员功能（仪表盘、用户管理、票务管理）

## 技术栈
- 后端: Spring Boot, Spring MVC, Spring Data JPA
- 前端: JSP, Bootstrap 5, Font Awesome
- 数据库: MySQL
- 构建工具: Maven