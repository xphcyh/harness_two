# ============================================
# Scaffold Agent - 公共变量模板
# Agent 请按以下步骤使用：
#   1. 读取本文件，将 __X__ 替换为用户输入的实际值
#   2. 写入 $targetDir\.scaffold\vars.ps1
#   3. 各 workflow 脚本通过 . "$targetDir\.scaffold\vars.ps1" 引入
# ============================================

# 输出目录
$script:targetDir    = '__TARGET_DIR__'

# 项目标识
$script:projectName  = '__PROJECT_NAME__'   # Java 类名风格，如 Crm
$script:displayName  = '__DISPLAY_NAME__'    # 页面显示，如 CRM

# Maven 坐标
$script:groupId      = '__GROUP__'           # 如 com.crm
$script:artifactId   = '__ARTIFACT__'        # 小写，如 crm

# 包路径（Java 目录格式）
$script:packagePath  = '__PACKAGE_PATH__'    # 如 com\crm

# 数据库
$script:dbName       = '__DB_NAME__'         # 如 crm_db（默认从 projectName 自动推导 snake_case）
$script:dbUsername   = '__DB_USERNAME__'     # 数据库用户名，测试演示用 ry
$script:dbPassword   = '__DB_PASSWORD__'     # 数据库密码，测试演示用 password

# 端口
$script:port         = '__PORT__'            # 后端端口，默认 8080
$script:webPort      = '__WEB_PORT__'        # 前端端口，默认 3000

# 版权时间
$script:year         = '__YEAR__'            # 当前年，如 2026
$script:date         = '__DATE__'            # 当前日期，如 2026-06-30

# ⚠️ 测试演示说明：本脚手架为课程演示工程，数据库使用固定凭证明文配置
#    生产环境请替换为安全凭证或使用环境变量注入
