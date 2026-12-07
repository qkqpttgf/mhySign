# 1. 使用 Golang,alpine 镜像作为基础环境
FROM golang:alpine
# 2. 安装sqlite3
RUN apk add --no-cache sqlite
# 3. 设置容器内的工作目录
WORKDIR /app

# 4. 从 URL 下载代码
#ADD https://github.com/qkqpttgf/mhySign/raw/refs/heads/main/mhySign.go /app/mhySign.go
# 4. 将当前目录下的所有文件复制到容器的 /app 目录
COPY . .

# 5. 编译程序
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o mhySign mhySign.go
# 6. 暴露端口并运行
EXPOSE 53200
CMD ["./mhySign", "web"]
