# 工作流 5：包路径验证
# 变量来源：由 agent 将 vars.ps1（已解析）与此脚本拼接后执行

$pkg = $packagePath
$g = $groupId
$pn = $projectName

Write-Host "包路径验证：$pkg"
Write-Host ""

$checkFiles = @(
    "$targetDir\backend\api\src\main\java\$pkg\api\${pn}Application.java",
    "$targetDir\backend\api\src\main\java\$pkg\api\common\ApiResponse.java",
    "$targetDir\backend\api\src\main\java\$pkg\api\common\GlobalExceptionHandler.java",
    "$targetDir\backend\domain\src\main\java\$pkg\domain\common\BaseEntity.java",
    "$targetDir\backend\domain\src\main\java\$pkg\domain\common\PageQuery.java",
    "$targetDir\backend\framework\src\main\java\$pkg\framework\Result.java",
    "$targetDir\backend\framework\src\main\java\$pkg\framework\truple\Tuple2.java",
    "$targetDir\backend\business-test\src\test\java\$pkg\business\test\AbstractBusinessIT.java"
)

$allOk = $true
$okCount = 0
foreach ($f in $checkFiles) {
    $exists = Test-Path $f
    if ($exists) { $okCount++ } else { $allOk = $false }
    Write-Host "  $(if ($exists) { '✓' } else { '✗' }) $($f.Substring($targetDir.Length + 1))"
}

Write-Host ""
$totalFiles = (Get-ChildItem "$targetDir\backend" -Filter "*.java" -Recurse | Measure-Object).Count
Write-Host "Java 文件总数：$totalFiles"
Write-Host "基础设施文件：$okCount / $($checkFiles.Count) 验证通过"

if (-not $allOk) {
    Write-Host "警告：部分文件缺失，请检查上面的 ✗ 标记"
}
