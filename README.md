# class-DB-web

医院管理系统，提供患者、医生和管理员三个角色，包含医生查询、预约挂号、就诊记录、账户、排班和公告等功能。

## 启动和停止

在 Windows 文件管理器中双击：

- `start-local.cmd`：启动本项目的 MySQL 和 Tomcat，首次运行自动初始化演示数据库。
- `stop-local.cmd`：停止本项目启动的两个进程，保留数据库数据。
- `rebuild-local.cmd`：修改代码或页面后，重新编译、部署并启动。
- `build-local.cmd`：只编译并生成 WAR，不启动服务。

访问地址：<http://localhost:8080/ggbond/login.jsp>。

| 身份 | 演示账号 | 密码 |
| --- | --- | --- |
| 管理员 | `admin` | `Demo123!` |
| 医生 | `10001` | `Demo123!` |
| 患者 | `110101199001011234` | `Demo123!` |

登录时选择对应身份，并输入页面显示的验证码。初始化数据为本地演示数据。

MySQL 端口为 `3306`，Tomcat 端口为 `8080`，启动前需确保端口未被占用。

## 目录说明

```text
class-DB-web/
├── pom.xml                    Maven 项目配置
├── src/main/java/             Java 源码
├── src/main/resources/        数据库连接和 MyBatis 映射
├── src/main/webapp/            JSP、CSS、JavaScript、图片
├── src/test/java/             分页、查询参数、映射配置和密码校验测试
├── local/                     初始化 SQL 和本地数据库客户端配置
├── scripts/                   构建、启动和停止脚本
├── .runtime/                  本机工具、依赖缓存、数据库和构建结果
└── *.cmd                      Windows 双击入口
```

`.runtime` 为本机运行环境，不纳入 Git。`mysql-data` 保存运行数据。项目路径应避免中文，以兼容 MySQL 5.7。

Java 包按职责划分：`com.hospital.web` 处理请求并按角色组织；`service` 处理业务；`persistence` 管理数据库会话和映射；`model.entity` 定义实体，`model.query` 定义查询条件，`model.view` 定义组合查询结果；`support` 提供通用工具。

## 开发环境

| 组件 | 当前版本 |
| --- | --- |
| JDK | Zulu OpenJDK 8u452 |
| Maven | 3.9.16 |
| Tomcat | 9.0.124 |
| MySQL | 5.7.44 |
| 数据访问 | MyBatis 3.5.14 |
| 编码 | UTF-8；数据库 utf8mb4 |

脚本只为自身进程设置 Java 环境，不修改系统全局 `JAVA_HOME` 或 `PATH`。数据库连接位于 `src/main/resources/jdbc.properties`，初始化 SQL 位于 `local/init-demo.sql`。首次启动完成后不会每次重新导入演示数据。

执行 `build-local.cmd -RunTests` 可运行单元测试并构建；本地演示数据库启动后，可使用 Maven 参数 `-Dhospital.integration=true test` 额外执行数据库只读集成测试。

构建结果为 `.runtime/build/hospital-1.0-SNAPSHOT.war`；应用实际部署在 `.runtime/apache-tomcat-9.0.124/webapps/ggbond`。请修改 `src` 中的文件，再执行重新构建，不要直接修改部署目录。

其他电脑使用双击脚本前，需在 `.runtime` 中准备 `zulu8.86.0.25-ca-jdk8.0.452-win_x64`、`apache-maven-3.9.16`、`apache-tomcat-9.0.124` 和 `mysql-5.7.44-winx64`。也可使用自行安装的 Java 8 和 Maven 构建，导入 `local/init-demo.sql`、调整数据库连接后，将 WAR 部署到 Tomcat 的 `/ggbond` 路径。
