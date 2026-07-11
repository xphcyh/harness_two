# 工作流 3：生成 Java 基础设施
# 变量来源：由 agent 将 vars.ps1（已解析）与此脚本拼接后执行

$g = $groupId
$pn = $projectName
$d = $displayName
$pkg = $packagePath
$db = $dbName
$du = $dbUsername
$dp = $dbPassword
$yr = $year
$dt = $date

# 版权头
$copyright = "/*`n * Copyright (c) ${yr}-${dt} Qoder. All rights reserved.`n */"

# ====== 1. 启动类 ======
$content = @"
${copyright}
package ${g}.api;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = {"${g}.api", "${g}.business", "${g}.domain"})
@MapperScan("${g}.domain.mapper")
public class ${pn}Application {

    public static void main(String[] args) {
        SpringApplication.run(${pn}Application.class, args);
    }
}
"@
$content | Out-File -FilePath "$targetDir\backend\api\src\main\java\$pkg\api\${pn}Application.java" -Encoding utf8
Write-Host "  ✓ ${pn}Application.java"

# ====== 2. ApiResponse.java ======
$content = @"
${copyright}
package ${g}.api.common;

public class ApiResponse<T> {

    private int code;
    private String message;
    private T data;

    private ApiResponse() {}

    public ApiResponse(int code, String message, T data) {
        this.code = code;
        this.message = message;
        this.data = data;
    }

    public static <T> ApiResponse<T> success(T data) {
        return new ApiResponse<>(200, "success", data);
    }

    public static <T> ApiResponse<T> success() {
        return new ApiResponse<>(200, "success", null);
    }

    public static <T> ApiResponse<T> error(int code, String message) {
        return new ApiResponse<>(code, message, null);
    }

    public int getCode() { return code; }
    public String getMessage() { return message; }
    public T getData() { return data; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\api\src\main\java\$pkg\api\common\ApiResponse.java" -Encoding utf8
Write-Host "  ✓ ApiResponse.java"

# ====== 3. ApiRequestException.java ======
$content = @"
${copyright}
package ${g}.api.common;

public class ApiRequestException extends RuntimeException {

    private final int code;

    public ApiRequestException(String message) {
        super(message);
        this.code = 400;
    }

    public ApiRequestException(int code, String message) {
        super(message);
        this.code = code;
    }

    public int getCode() { return code; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\api\src\main\java\$pkg\api\common\ApiRequestException.java" -Encoding utf8
Write-Host "  ✓ ApiRequestException.java"

# ====== 4. GlobalExceptionHandler.java ======
$content = @"
${copyright}
package ${g}.api.common;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(IllegalArgumentException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    public ApiResponse<Void> handleIllegalArgument(IllegalArgumentException e) {
        return ApiResponse.error(400, e.getMessage());
    }

    @ExceptionHandler(ApiRequestException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    public ApiResponse<Void> handleApiRequest(ApiRequestException e) {
        return ApiResponse.error(e.getCode(), e.getMessage());
    }

    @ExceptionHandler(RuntimeException.class)
    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    public ApiResponse<Void> handleRuntime(RuntimeException e) {
        return ApiResponse.error(500, e.getMessage());
    }
}
"@
$content | Out-File -FilePath "$targetDir\backend\api\src\main\java\$pkg\api\common\GlobalExceptionHandler.java" -Encoding utf8
Write-Host "  ✓ GlobalExceptionHandler.java"

# ====== 5. BaseEntity.java ======
$content = @"
${copyright}
package ${g}.domain.common;

public abstract class BaseEntity {

    private Long id;
    private Long createdAt;
    private Long updatedAt;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getCreatedAt() { return createdAt; }
    public void setCreatedAt(Long createdAt) { this.createdAt = createdAt; }
    public Long getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Long updatedAt) { this.updatedAt = updatedAt; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\domain\src\main\java\$pkg\domain\common\BaseEntity.java" -Encoding utf8
Write-Host "  ✓ BaseEntity.java"

# ====== 6. PageQuery.java ======
$content = @"
${copyright}
package ${g}.domain.common;

public class PageQuery {

    private int pageNo = 1;
    private int pageSize = 20;

    public PageQuery() {}
    public PageQuery(int pageNo, int pageSize) {
        this.pageNo = pageNo;
        this.pageSize = pageSize;
    }

    public int getPageNo() { return pageNo; }
    public void setPageNo(int pageNo) { this.pageNo = pageNo; }
    public int getPageSize() { return pageSize; }
    public void setPageSize(int pageSize) { this.pageSize = pageSize; }
    public int getOffset() { return (pageNo - 1) * pageSize; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\domain\src\main\java\$pkg\domain\common\PageQuery.java" -Encoding utf8
Write-Host "  ✓ PageQuery.java"

# ====== 7. PageResult.java ======
$content = @"
${copyright}
package ${g}.domain.common;

import java.util.List;

public class PageResult<T> {

    private List<T> list;
    private long total;
    private int pageNo;
    private int pageSize;

    public PageResult() {}
    public PageResult(List<T> list, long total, int pageNo, int pageSize) {
        this.list = list; this.total = total; this.pageNo = pageNo; this.pageSize = pageSize;
    }

    public List<T> getList() { return list; }
    public void setList(List<T> list) { this.list = list; }
    public long getTotal() { return total; }
    public void setTotal(long total) { this.total = total; }
    public int getPageNo() { return pageNo; }
    public void setPageNo(int pageNo) { this.pageNo = pageNo; }
    public int getPageSize() { return pageSize; }
    public void setPageSize(int pageSize) { this.pageSize = pageSize; }
    public int getTotalPages() { return pageSize == 0 ? 0 : (int) Math.ceil((double) total / pageSize); }
}
"@
$content | Out-File -FilePath "$targetDir\backend\domain\src\main\java\$pkg\domain\common\PageResult.java" -Encoding utf8
Write-Host "  ✓ PageResult.java"

# ====== 8. Result.java ======
$content = @"
${copyright}
package ${g}.framework;

public class Result<T> {

    private int code;
    private String message;
    private T data;

    private Result() {}
    private Result(int code, String message, T data) {
        this.code = code; this.message = message; this.data = data;
    }

    public static <T> Result<T> success(T data) { return new Result<>(200, "success", data); }
    public static <T> Result<T> success() { return new Result<>(200, "success", null); }
    public static <T> Result<T> error(int code, String message) { return new Result<>(code, message, null); }
    public static <T> Result<T> error(String message) { return new Result<>(500, message, null); }

    public int getCode() { return code; }
    public String getMessage() { return message; }
    public T getData() { return data; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\framework\src\main\java\$pkg\framework\Result.java" -Encoding utf8
Write-Host "  ✓ Result.java"

# ====== 9. Tuple2.java ======
$content = @"
${copyright}
package ${g}.framework.truple;

import java.util.Objects;

public class Tuple2<T1, T2> {

    private final T1 item1;
    private final T2 item2;

    public Tuple2(T1 item1, T2 item2) { this.item1 = item1; this.item2 = item2; }
    public static <T1, T2> Tuple2<T1, T2> of(T1 item1, T2 item2) { return new Tuple2<>(item1, item2); }
    public T1 get1() { return item1; }
    public T2 get2() { return item2; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Tuple2)) return false;
        Tuple2<?,?> other = (Tuple2<?,?>) o;
        return Objects.equals(this.item1, other.item1) && Objects.equals(this.item2, other.item2);
    }

    @Override
    public int hashCode() { return Objects.hash(item1, item2); }

    @Override
    public String toString() { return "Tuple2(" + item1 + ", " + item2 + ")"; }
}
"@
$content | Out-File -FilePath "$targetDir\backend\framework\src\main\java\$pkg\framework\truple\Tuple2.java" -Encoding utf8
Write-Host "  ✓ Tuple2.java"

# ====== 10. AbstractBusinessIT.java ======
$content = @"
${copyright}
package ${g}.business.test;

import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;

import javax.sql.DataSource;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static org.junit.jupiter.api.Assertions.assertEquals;

@SpringBootTest
@ActiveProfiles("test")
public abstract class AbstractBusinessIT {

    @Autowired
    private DataSource dataSource;
    private JdbcTemplate jdbcTemplate;

    @BeforeEach
    void cleanDatabase() {
        jdbcTemplate = new JdbcTemplate(dataSource);
    }

    protected void runSetup(String scenario) {
        String sql = readSql("testcases/" + scenario + "/setup.sql");
        executeStatements(sql);
    }

    protected void runVerify(String scenario) {
        String sql = readSql("testcases/" + scenario + "/verify.sql");
        List<VerifyResult> results = executeVerify(sql);
        for (VerifyResult r : results) {
            assertEquals(r.expected(), r.actual(), "检查点失败: " + r.checkPoint());
        }
    }

    private String readSql(String path) {
        try {
            ClassPathResource resource = new ClassPathResource(path);
            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(resource.getInputStream(), StandardCharsets.UTF_8))) {
                return reader.lines().collect(Collectors.joining("\n"));
            }
        } catch (Exception e) {
            throw new RuntimeException("读取 SQL 文件失败: " + path, e);
        }
    }

    private void executeStatements(String sql) {
        for (String stmt : splitStatements(sql)) {
            if (!stmt.trim().isEmpty()) jdbcTemplate.execute(stmt.trim());
        }
    }

    private List<VerifyResult> executeVerify(String sql) {
        List<VerifyResult> results = new ArrayList<>();
        for (String stmt : splitStatements(sql)) {
            String trimmed = stmt.trim();
            if (trimmed.isEmpty()) continue;
            for (Map<String, Object> row : jdbcTemplate.queryForList(trimmed)) {
                results.add(new VerifyResult(
                    String.valueOf(row.get("check_point")),
                    String.valueOf(row.get("actual")),
                    String.valueOf(row.get("expected"))
                ));
            }
        }
        return results;
    }

    private String[] splitStatements(String sql) {
        return sql.lines()
                .filter(line -> !line.trim().startsWith("--"))
                .collect(Collectors.joining("\n")).split(";");
    }

    public record VerifyResult(String checkPoint, String actual, String expected) {}
}
"@
$content | Out-File -FilePath "$targetDir\backend\business-test\src\test\java\$pkg\business\test\AbstractBusinessIT.java" -Encoding utf8
Write-Host "  ✓ AbstractBusinessIT.java"

# ====== 11. business-test application.yml ======
$content = @"
# Copyright (c) ${yr}-${dt} Qoder. All rights reserved.

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/${db}?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
    username: ${du}
    password: ${dp}
    driver-class-name: com.mysql.cj.jdbc.Driver

mybatis:
  configuration:
    map-underscore-to-camel-case: true
"@
$content | Out-File -FilePath "$targetDir\backend\business-test\src\test\resources\application.yml" -Encoding utf8
Write-Host "  ✓ business-test application.yml"

Write-Host ""
Write-Host "Java 基础设施生成完成，共 11 个文件"


