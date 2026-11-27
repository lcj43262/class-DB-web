# class-DB-web

门诊服务平台，提供患者、医生和管理员三个角色，包含医生查询、预约挂号、就诊记录、账户、科室、排班和公告功能。后端使用国产 OceanBase 社区版的 MySQL 兼容租户，Web 与数据库通过 Docker Compose 部署。

## 启动与停止

需要支持 Linux 容器的 Docker Engine 或 Docker Desktop，以及 Docker Compose v2。建议为 Docker 分配至少 8 GB 内存，预留 20 GB 磁盘空间。首次构建需要网络下载基础镜像和 Maven 依赖。

在项目根目录执行：

```sh
docker compose up -d --build --wait --wait-timeout 300
docker compose ps
```

访问 <http://localhost:8080/ggbond/login.jsp>。

| 身份 | 演示账号 | 密码 |
| --- | --- | --- |
| 管理员 | `admin` | `Demo123!` |
| 医生 | `10001` | `Demo123!` |
| 患者 | `110101199001011234` | `Demo123!` |

选择对应身份，并输入页面验证码。所有初始化账号和数据均为本地演示用途。

Windows 可双击 `start-local.cmd` 启动、`rebuild-local.cmd` 重新构建部署、`stop-local.cmd` 停止。脚本优先调用已安装的 Docker；本机另外支持名为 `class-db-docker` 的 WSL Docker 环境。其他电脑使用 Docker Desktop 即可，无需复制本机 `.runtime`。

停止并保留数据库与上传头像：

```sh
docker compose down
```

不要添加 `-v`，该参数会删除持久化数据卷。再次启动会复用原有数据，不重新导入演示数据。

## 环境与配置

| 组件 | 配置 |
| --- | --- |
| Web | Java 8、Servlet/JSP、Tomcat 9 |
| 构建 | Maven，多阶段 Dockerfile |
| 数据访问 | MyBatis 3.5.14、JDBC MySQL 协议驱动 |
| 国产数据库 | OceanBase 社区版 4.2.5.5 LTS，MySQL 兼容租户 `test` |
| 编码 | UTF-8；数据库 utf8mb4 |
| 端口 | Web `127.0.0.1:8080`；数据库 `127.0.0.1:2881` |

数据库镜像在 `compose.yaml` 中固定为已验证的摘要。虽然 JDBC URL 使用 `jdbc:mysql` 协议，服务端是 OceanBase，不是 MySQL Server。可通过以下查询核实：

```sh
docker compose exec database sh -c 'MYSQL_PWD="$OB_TENANT_PASSWORD" obclient -h127.0.0.1 -P2881 -uroot@test -Dhospital -e "SELECT VERSION(); SHOW TABLES;"'
```

`local/init-demo.sql` 建立 10 张业务表及演示数据。`compose.yaml` 配置数据库租户、应用账号、容器网络、健康检查和数据卷；Web 等待数据库就绪后启动。数据库进程内存上限为 6 GB，业务租户分配 3 GB，以满足重启时的日志回放。命名卷保存数据库、部署配置和上传图片。数据库使用固定的容器内网地址，避免重新创建容器后部署配置中的地址失效。

应用连接默认配置位于 `src/main/resources/jdbc.properties`。容器通过 `HOSPITAL_DB_URL`、`HOSPITAL_DB_USERNAME`、`HOSPITAL_DB_PASSWORD` 覆盖连接配置；也可通过对应的 `jdbc.url`、`jdbc.username`、`jdbc.password` JVM 属性覆盖。

本地演示数据库应用账号为 `hospital_app@test`，密码为 `HospitalLocal123!`。这些配置只适用于课程本地演示。

## 构建与测试

仅构建 Web 镜像：

```sh
docker compose build web
```

有 Java 8 和 Maven 时，也可执行 `mvn package` 运行单元测试并生成 `.runtime/build/hospital-1.0-SNAPSHOT.war`。数据库容器启动后执行 `mvn -Dhospital.integration=true test`，额外运行针对 OceanBase 的集成测试。本机已准备 Maven 的环境可使用 `build-local.cmd -RunTests`。

查看运行日志：

```sh
docker compose logs --tail=100 database web
```

## 目录

- `src/main/java`：按请求处理、业务服务、持久化、实体及查询结果组织的 Java 源码。
- `src/main/resources`：JDBC 连接、MyBatis 配置与 SQL 映射。
- `src/main/webapp`：JSP、CSS、JavaScript 和图片。
- `src/test`：单元测试、路由测试与数据库集成测试。
- `local/init-demo.sql`：OceanBase 演示库初始化脚本。
- `Dockerfile`、`compose.yaml`：容器构建与部署配置。
- `scripts`、`*.cmd`：Windows 构建及容器启动入口。

`.runtime` 保存本机工具、镜像运行环境、缓存和构建产物，不纳入 Git，也不需要提交。
