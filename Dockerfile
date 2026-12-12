FROM nginx:alpine
LABEL maintainer="binge8 <b281688@163.com>"

# 加入 httpsok 初始化脚本
COPY --chmod=755 scripts/httpsok.sh /docker-entrypoint.d/

RUN apk update && apk upgrade \
    && apk add --no-cache bash

ENTRYPOINT ["/docker-entrypoint.sh"]

CMD ["nginx", "-g", "daemon off;"]
