FROM swr.cn-north-4.myhuaweicloud.com/ddn-k8s/docker.io/node:18.20.8-slim

LABEL maintainer="sgchen <1451023420@qq.com>"
LABEL description="ws-scrcpy - Web-based scrcpy client"
LABEL version="1.0"

ENV LANG=C.UTF-8
ENV ADB_URL=""
WORKDIR /ws-scrcpy

# 更换为清华镜像源
RUN sed -i 's/deb.debian.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apt/sources.list.d/debian.sources 2>/dev/null || \
    sed -i 's/deb.debian.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apt/sources.list

# 安装 ADB 工具
RUN apt-get update && \
    apt-get install -y \
        android-tools-adb \
        python3 \
        python3-pip \
        make \
        g++ \
        gcc \
        libc6-dev \
        build-essential \
        && \
    rm -rf /var/lib/apt/lists/*

# 创建 python 软链接
RUN ln -s /usr/bin/python3 /usr/bin/python

ENV PYTHON=/usr/bin/python3
ENV npm_config_python=/usr/bin/python3

RUN npm install -g node-gyp

COPY ./dist ./dist
COPY ./dist/package.json ./package.json
COPY ./package-lock.json ./package-lock.json

# 设置 npm 镜像源并安装生产依赖
RUN npm install -g cnpm --registry=https://registry.npmmirror.com
RUN cnpm install

# 复制启动脚本
COPY ./docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["/docker-entrypoint.sh"]