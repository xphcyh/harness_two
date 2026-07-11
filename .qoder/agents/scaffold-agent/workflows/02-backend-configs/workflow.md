# 工作流 2：生成后端配置文件

## 目标
创建父 pom.xml + 各子模块 pom.xml + application.yml，建立 Maven 多模块项目骨架。

## 输入变量
`targetDir`, `groupId`, `artifactId`, `displayName`, `dbName`, `port`, `year`, `date`

## 产出物

| 文件 | 路径 |
|------|------|
| 父 pom.xml | `backend/pom.xml` |
| api/pom.xml | `backend/api/pom.xml` |
| domain/pom.xml | `backend/domain/pom.xml` |
| business/pom.xml | `backend/business/pom.xml` |
| framework/pom.xml | `backend/framework/pom.xml` |
| business-test/pom.xml | `backend/business-test/pom.xml` |
| backend-test/pom.xml | `backend/backend-test/pom.xml` |
| application.yml | `backend/api/src/main/resources/application.yml` |

## 设计要点
- 父 pom 管理所有公共依赖版本（Spring Boot 3.2.0, MyBatis 3.0.3, MySQL 8.0.33）
- 各子模块只声明自己需要的依赖，版本由父 pom dependencyManagement 统一管理
- api 模块依赖 business 和 framework，domain 依赖 framework 和 MyBatis
- application.yml 配置数据库连接和 MyBatis 驼峰映射

## 验证方法
```powershell
Get-ChildItem "$targetDir\backend" -Filter pom.xml -Recurse | Select-Object FullName
Test-Path "$targetDir\backend\api\src\main\resources\application.yml"
```
