# 工作流 1：创建目录结构
# 变量来源：由 agent 将 vars.ps1（已解析）与此脚本拼接后执行

$pkg = $packagePath

# 后端模块
$backendDirs = @(
    "backend\api\src\main\java\$pkg\api\common",
    "backend\api\src\main\java\$pkg\api\controller",
    "backend\api\src\main\java\$pkg\api\form",
    "backend\api\src\main\resources",
    "backend\domain\src\main\java\$pkg\domain\common",
    "backend\domain\src\main\java\$pkg\domain\entity",
    "backend\domain\src\main\java\$pkg\domain\mapper",
    "backend\domain\src\main\java\$pkg\domain\extra\DO",
    "backend\domain\src\main\java\$pkg\domain\extra\mapper",
    "backend\business\src\main\java\$pkg\business\service\impl",
    "backend\framework\src\main\java\$pkg\framework\truple",
    "backend\business-test\src\test\java\$pkg\business\test",
    "backend\business-test\src\test\resources\testcases",
    "backend\backend-test\src\test\java\$pkg\backend\test",
    "backend\component-test\src\test\java\$pkg\component\test",
    "backend\component-test\src\test\resources"
)

# 前端 4 层
$webDirs = @(
    "web\src\app",
    "web\src\infra",
    "web\src\service",
    "web\src\ui\pages",
    "web\src\ui\components"
)

# 文档
$docDirs = @(
    "Documents\Sql变更",
    "Documents\需求分析\需求",
    "Documents\测试报告\Service测试"
)

# 创建 .scaffold 目录（存放运行时中间文件）
$scaffoldDir = "\.scaffold"

# 全部创建
$allDirs = $backendDirs + $webDirs + $docDirs
$count = 0
foreach ($dir in $allDirs) {
    $fullPath = Join-Path $targetDir $dir
    New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
    $count++
    Write-Host "  ✓ $dir"
}

# 创建 .scaffold 目录
New-Item -ItemType Directory -Path "$targetDir\.scaffold" -Force | Out-Null

Write-Host ""
Write-Host "目录结构创建完成，共 $count 个目录"
