# 在线音乐网站

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/46916) · [GitHub](https://github.com/ouyangxiaobai/music-library-s2sh) · [Gitee](https://gitee.com/asdfasdasdfe/music-library-s2sh)

网站按类别组织曲目资料，包含会员、留言和内容维护模块。仓库只提供程序及表结构，不提供音频、歌词或曲库数据。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 曲目浏览

![曲目浏览](docs/1.png)

### 会员注册

![会员注册](docs/2.png)

### 管理端登录

![管理端登录](docs/3.png)

### 后台分类管理

![后台分类管理](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 5 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE db_music CHARACTER SET utf8mb4;
USE db_music;
SOURCE schema.sql;
~~~

## 部署应用

在 [数据源](WebContent/WEB-INF/applicationContext.xml) 配置 MySQL，使用 src 和 WebContent 作为源码及站点根目录。前台入口由 [web.xml](WebContent/WEB-INF/web.xml) 指向 qiantai/default.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/music`，访问 `http://localhost:8080/music/`。请勿将本机数据库口令提交到仓库。

## 功能检查

先添加一个测试类别，再录入自有曲目的基础信息。检查分类列表和留言关联，若要验证媒体读取，请自行提供获授权的本地样本。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
FCKeditor-2.3.jar
antlr-2.7.6rc1.jar
asm-attrs.jar
asm.jar
c3p0-0.9.0.jar
c3p0-0.9.1.1.jar
cglib-2.1.3.jar
commons-attributes-api.jar
commons-attributes-compiler.jar
commons-collections-2.1.1.jar
commons-collections-3.2.jar
commons-dbcp.jar
commons-fileupload-1.2.1.jar
commons-io-1.3.2.jar
commons-lang.jar
commons-logging-1.0.4.jar
commons-pool-1.2.jar
connector.jar
cos.jar
dom4j-1.6.1.jar
dwr.jar
ehcache-1.2.4.jar
fckeditor-java-core-2.4.1.jar
freemarker-2.3.8.jar
freemarker.jar
hibernate3.jar
jakarta-oro-2.0.8.jar
java-core-2.4.1.jar
javaee.jar
jcommon-1.0.14.jar
jdbc2_0-stdext.jar
jdo2-api.jar
jotm.jar
jspsmartupload.jar
jstl-1.2.jar
jta.jar
jtds-1.2.jar
liuliu.jar
log4j-1.2.14.jar
msbase.jar
mssqlserver.jar
msutil.jar
mysql-connector-java-8.0.11.jar
ognl-2.6.11.jar
oro-2.0.8.jar
oscache-2.1.jar
persistence.jar
proxool-0.8.3.jar
slf4j-api-1.5.2.jar
slf4j-simple-1.5.2.jar
spring-beans.jar
spring-context.jar
spring-core.jar
spring-dao.jar
spring-hibernate3.jar
spring-jdbc.jar
spring-struts.jar
spring-tomcat-weaver.jar
spring-web.jar
spring-webmvc.jar
spring.jar
sqljdbc4.jar
struts2-core-2.0.9.jar
struts2-spring-plugin-2.0.9.jar
xapool.jar
xml-apis.jar
xwork-2.0.4.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
