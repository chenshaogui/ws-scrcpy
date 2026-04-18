FROM swr.cn-north-4.myhuaweicloud.com/ddn-k8s/docker.io/node:18.20.8

LABEL maintainer="sgchen <1451023420@qq.com>"
LABEL description="ws-scrcpy - Web-based scrcpy client"
LABEL version="1.0"

ENV LANG=C.UTF-8
WORKDIR /ws-scrcpy

RUN npm install -g node-gyp

# 安装 ADB 工具
RUN apt-get update && \
    apt-get install -y android-tools-adb && \
    rm -rf /var/lib/apt/lists/*

COPY ./dist ./dist
COPY ./package.json ./package.json
COPY ./package-lock.json ./package-lock.json

# 设置 npm 镜像源并安装生产依赖
RUN npm install -g cnpm --registry=https://registry.npmmirror.com
RUN cnpm install

# 复制启动脚本
COPY ./docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["/docker-entrypoint.sh"]