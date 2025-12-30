
# 使用轻量级 Nginx 镜像
FROM nginx:alpine

# 将项目文件复制到 Nginx 服务目录
COPY . /usr/share/nginx/html

# 暴露 80 端口
EXPOSE 80

# 启动 Nginx
CMD ["nginx", "-g", "daemon off;"]
