#!/bin/bash

# 启动后等待 10 秒执行
sleep 10

# 配置 httpsok
if [ -n "$HTTPSOK" ]; then
  curl -fsSL https://get.httpsok.com/ | bash -s "$HTTPSOK"
fi

# 运行定时服务
crond
