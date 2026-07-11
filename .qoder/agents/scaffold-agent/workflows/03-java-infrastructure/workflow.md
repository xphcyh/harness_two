# 工作流 3：生成 Java 基础设施

## 目标
创建启动类、统一响应、异常处理、实体基类、分页对象、元组工具、测试基类。

## 输入变量
`targetDir`, `groupId`, `projectName`, `displayName`, `packagePath`, `dbName`, `year`, `date`

## 产出物（11 个文件）

| 文件 | 说明 |
|------|------|
| `{Project}Application.java` | Spring Boot 启动类 |
| `common/ApiResponse.java` | 统一 API 响应 |
| `common/ApiRequestException.java` | 请求参数异常 |
| `common/GlobalExceptionHandler.java` | 全局异常处理器 |
| `common/BaseEntity.java` | 实体基类 |
| `common/PageQuery.java` | 分页请求参数 |
| `common/PageResult.java` | 分页返回结果 |
| `framework/Result.java` | 统一结果工具 |
| `framework/truple/Tuple2.java` | 二元组 |
| `business/test/AbstractBusinessIT.java` | 服务测试基类 |
| (business-test) `application.yml` | 测试数据库配置 |

## 验证方法
```powershell
Get-ChildItem "$targetDir\backend" -Filter "*.java" -Recurse | Select-Object FullName
```
确认启动类和 ApiResponse.java 存在。
