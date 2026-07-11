# 工作流 5：包路径验证

## 目标
验证所有 Java 文件是否在正确的包路径下，包声明是否匹配。

## 输入变量
`targetDir`, `groupId`, `packagePath`

## 说明
由于模板在写入时已经使用了正确的包路径（`$packagePath`），因此不需要重命名目录。本步骤仅做验证。

## 验证方法
```powershell
# 检查启动类是否在正确路径
Test-Path "$targetDir\backend\api\src\main\java\$packagePath\api\*Application.java"

# 检查关键基础设施类
Test-Path "$targetDir\backend\api\src\main\java\$packagePath\api\common\ApiResponse.java"
Test-Path "$targetDir\backend\domain\src\main\java\$packagePath\domain\common\BaseEntity.java"
Test-Path "$targetDir\backend\framework\src\main\java\$packagePath\framework\Result.java"

# 统计 Java 文件总数
Get-ChildItem "$targetDir\backend" -Filter "*.java" -Recurse | Measure-Object | Select-Object Count
```
