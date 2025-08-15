# Spring Boot Hello World

一个最简单的Spring Boot应用程序，提供 `/say` 端点返回 "Hello World" 字符串。

## 项目结构

```
springboot-hello-world/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/springboothelloworld/
│   │   │       ├── HelloWorldApplication.java
│   │   │       └── HelloController.java
│   │   └── resources/
│   │       └── application.properties
│   └── test/
│       └── java/
├── pom.xml
├── Dockerfile
├── Dockerfile.multi-stage
├── docker-compose.yml
├── .dockerignore
└── README.md
```

## 运行方式

### 使用Maven命令运行
```bash
mvn spring-boot:run
```

### 打包后运行
```bash
mvn clean package
java -jar target/springboot-hello-world-1.0.0.jar
```

### 使用Docker运行

#### 构建并运行Docker镜像
```bash
# 构建镜像
docker build -t springboot-hello-world:latest .

# 运行容器
docker run -d -p 8080:8080 --name hello-world-app springboot-hello-world:latest
```

#### 使用Docker Compose
```bash
# 构建并启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down
```

## 访问端点

启动应用后，访问以下URL：
- http://localhost:8080/say

将返回：`Hello World`

## 技术栈

- Spring Boot 3.2.0
- Java 17
- Maven
- Docker 