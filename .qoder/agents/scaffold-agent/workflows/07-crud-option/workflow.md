# 工作流 7：追加 CRUD 模块（可选）

## 目标
在已搭建的脚手架工程中，按需切换到 crud-agent 添加业务模块。

## 前置条件
前 6 个工作流全部完成，工程已可编译运行。

## 使用方法

1. 询问用户需要创建的业务实体名称（如 `Customer`）
2. 提示用户本工程是 Harness 骨架，需将 `.qoder/` 目录复制到新工程后才能使用 crud-agent：

> 要将 .qoder 资产复制到新工程，执行：
> ```powershell
> Copy-Item -Recurse "D:\DEV\CODE\Harness\.qoder" "$targetDir\.qoder"
> ```

3. 提示用户使用 crud-agent：

> **切换到 crud-agent：**
> ```
> /crud-agent
> ```
> crud-agent 会在当前工程中自动执行：
> 1. create-table → 生成建表 SQL
> 2. create-domain → 生成 Entity + Mapper
> 3. create-service → 生成 Service 层
> 4. create-api → 生成 Controller + Form
> 5. create-web-page → 生成前端页面 + 路由

## 注意事项
- scaffold-agent 本身不调用 crud-agent，仅告知用户如何切换
- crud-agent 依赖 `.qoder/rules/` 中的规范文件，因此需要先将 `.qoder/` 复制到目标工程
