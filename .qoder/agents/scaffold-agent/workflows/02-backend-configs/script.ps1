# 工作流 2：生成后端配置文件
# 变量来源：由 agent 将 vars.ps1（已解析）与此脚本拼接后执行

$g = $groupId
$a = $artifactId
$d = $displayName
$pn = $projectName
$db = $dbName
$p = $port
$du = $dbUsername
$dp = $dbPassword
$yr = $year
$dt = $date

# ====== 父 pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.2.0</version>
        <relativePath/>
    </parent>
    <groupId>__GROUP__</groupId>
    <artifactId>__ARTIFACT__-backend</artifactId>
    <version>1.0.0</version>
    <packaging>pom</packaging>
    <name>__DISPLAY__ Backend</name>
    <description>__DISPLAY__ 组件化工程 - 后端聚合</description>
    <modules>
        <module>api</module>
        <module>business</module>
        <module>framework</module>
        <module>domain</module>
        <module>business-test</module>
        <module>backend-test</module>
    </modules>
    <properties>
        <java.version>17</java.version>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
        <mybatis-spring-boot.version>3.0.3</mybatis-spring-boot.version>
        <mysql-connector.version>8.0.33</mysql-connector.version>
    </properties>
    <dependencyManagement>
        <dependencies>
            <dependency>
                <groupId>__GROUP__</groupId>
                <artifactId>__ARTIFACT__-framework</artifactId>
                <version>${project.version}</version>
            </dependency>
            <dependency>
                <groupId>__GROUP__</groupId>
                <artifactId>__ARTIFACT__-domain</artifactId>
                <version>${project.version}</version>
            </dependency>
            <dependency>
                <groupId>org.mybatis.spring.boot</groupId>
                <artifactId>mybatis-spring-boot-starter</artifactId>
                <version>${mybatis-spring-boot.version}</version>
            </dependency>
            <dependency>
                <groupId>mysql</groupId>
                <artifactId>mysql-connector-java</artifactId>
                <version>${mysql-connector.version}</version>
            </dependency>
        </dependencies>
    </dependencyManagement>
    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-failsafe-plugin</artifactId>
                <version>3.2.5</version>
                <configuration>
                    <includes><include>**/*IT.java</include></includes>
                </configuration>
                <executions>
                    <execution>
                        <goals><goal>integration-test</goal><goal>verify</goal></goals>
                    </execution>
                </executions>
            </plugin>
        </plugins>
    </build>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/pom.xml"

# ====== api/pom.xml ======
# BUG FIX: 添加 mainClass 配置，确保 spring-boot:run 能正确找到启动类
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-api</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ API</name>
    <dependencies>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-framework</artifactId></dependency>
        <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter-web</artifactId></dependency>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-business</artifactId><version>${project.version}</version></dependency>
    </dependencies>
    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
                <configuration>
                    <mainClass>__GROUP__.api.__PROJECT_NAME__Application</mainClass>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d).Replace('__PROJECT_NAME__',$pn)
$content | Out-File -FilePath "$targetDir\backend\api\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/api/pom.xml"

# ====== domain/pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-domain</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ Domain</name>
    <dependencies>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-framework</artifactId></dependency>
        <dependency><groupId>org.mybatis.spring.boot</groupId><artifactId>mybatis-spring-boot-starter</artifactId></dependency>
        <dependency><groupId>mysql</groupId><artifactId>mysql-connector-java</artifactId><scope>runtime</scope></dependency>
    </dependencies>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\domain\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/domain/pom.xml"

# ====== business/pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-business</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ Business</name>
    <dependencies>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-framework</artifactId></dependency>
        <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter</artifactId></dependency>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-domain</artifactId><version>${project.version}</version></dependency>
        <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter-test</artifactId><scope>test</scope></dependency>
    </dependencies>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\business\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/business/pom.xml"

# ====== framework/pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-framework</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ Framework</name>
    <description>基础工具类库，所有工程依赖的公共基础设施</description>
    <dependencies><!-- 无外部依赖，纯 JDK 工具类 --></dependencies>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\framework\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/framework/pom.xml"

# ====== business-test/pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-business-test</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ Business Integration Test</name>
    <dependencies>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-business</artifactId><version>${project.version}</version></dependency>
        <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter-test</artifactId><scope>test</scope></dependency>
    </dependencies>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\business-test\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/business-test/pom.xml"

# ====== backend-test/pom.xml ======
$content = @'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-backend</artifactId><version>1.0.0</version></parent>
    <artifactId>__ARTIFACT__-backend-test</artifactId>
    <packaging>jar</packaging>
    <name>__DISPLAY__ Backend API Integration Test</name>
    <dependencies>
        <dependency><groupId>__GROUP__</groupId><artifactId>__ARTIFACT__-api</artifactId><version>${project.version}</version></dependency>
        <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter-test</artifactId><scope>test</scope></dependency>
    </dependencies>
</project>
'@
$content = $content.Replace('__GROUP__',$g).Replace('__ARTIFACT__',$a).Replace('__DISPLAY__',$d)
$content | Out-File -FilePath "$targetDir\backend\backend-test\pom.xml" -Encoding utf8
Write-Host "  ✓ backend/backend-test/pom.xml"

# ====== application.yml ======
$content = @'
server:
  port: __PORT__

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/__DB_NAME__?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
    username: __DB_USERNAME__
    password: __DB_PASSWORD__
    driver-class-name: com.mysql.cj.jdbc.Driver

mybatis:
  configuration:
    map-underscore-to-camel-case: true
'@
$content = $content.Replace('__PORT__',"$p").Replace('__DB_NAME__',$db).Replace('__DB_USERNAME__',$du).Replace('__DB_PASSWORD__',$dp)
$content | Out-File -FilePath "$targetDir\backend\api\src\main\resources\application.yml" -Encoding utf8
Write-Host "  ✓ application.yml"

Write-Host ""
Write-Host "后端配置文件生成完成，共 8 个文件"

