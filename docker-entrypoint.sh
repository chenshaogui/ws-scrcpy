#!/bin/bash
set -e

echo "=== ws-scrcpy 容器启动 ==="

# 启动 ADB 服务
adb start-server

## 如果配置了 ADB_URL，执行 adb connect
if [ -n "$ADB_URL" ]; then
    echo "连接设备: $ADB_URL"
    adb connect "$ADB_URL"
    echo "当前已连接设备:"
    adb devices -l
fi

# 启动 ws-scrcpy
echo "启动 ws-scrcpy..."
echo "访问地址: http://localhost:8000"

exec node /ws-scrcpy/dist/index.js