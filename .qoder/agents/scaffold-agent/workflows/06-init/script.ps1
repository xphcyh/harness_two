# 工作流 6：工程初始化
# 变量来源：由 agent 将 vars.ps1（已解析）与此脚本拼接后执行

$pn = $projectName
$db = $dbName
$du = $dbUsername
$dp = $dbPassword

# ====== .gitignore ======
$content = @"
# Dependencies
web/node_modules/

# Build output
**/target/

# IDE
.vscode/
.idea/

# OS
.DS_Store
Thumbs.db
"@
$content | Out-File -FilePath "$targetDir\.gitignore" -Encoding utf8
Write-Host "  ✓ .gitignore"

# ====== 创建数据库 ======
Write-Host ""
Write-Host "【数据库】创建数据库 $db ..."
$mysql = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
$createSql = "CREATE DATABASE IF NOT EXISTS $db DEFAULT CHARSET utf8mb4"

try {
    & $mysql -h localhost -u $du -p$dp -e $createSql 2>&1 | Out-Null
    Write-Host "  ✓ 数据库 $db 已存在或创建成功"
} catch {
    Write-Host "  ⚠ 自动创建失败，请手动执行："
    Write-Host "  mysql -u root -p -e `"CREATE DATABASE IF NOT EXISTS $db DEFAULT CHARSET utf8mb4;`""
}

Write-Host ""
Write-Host "============================================"
Write-Host "  脚手架搭建完成！"
Write-Host "  工程路径: $targetDir"
Write-Host "============================================"
Write-Host ""
Write-Host "后续操作："
Write-Host ""
Write-Host "【数据库】创建完毕"
Write-Host "  数据库名: $db"
Write-Host "  用户名: $du / 密码: $dp"
Write-Host ""
Write-Host "【后端】编译验证："
Write-Host "  cd $targetDir\backend"
Write-Host "  mvn compile -pl api -am"
Write-Host ""
Write-Host "【后端】安装本地依赖（首次运行需要）："
Write-Host "  cd $targetDir\backend"
Write-Host "  mvn install -pl framework,domain,business -am -DskipTests"
Write-Host ""
Write-Host "【后端】启动："
Write-Host "  cd $targetDir\backend"
Write-Host "  mvn spring-boot:run -pl api"
Write-Host ""
Write-Host "【前端】安装依赖："
Write-Host "  cd $targetDir\web"
Write-Host "  npm install"
Write-Host ""
Write-Host "【前端】启动："
Write-Host "  cd $targetDir\web"
Write-Host "  npm run dev"
Write-Host ""
Write-Host "--------------------------------------------"
Write-Host "如需添加业务模块，使用以下 Agent："
Write-Host "  /crud-agent → 在已有工程中新增 CRUD 模块"
Write-Host "============================================"
