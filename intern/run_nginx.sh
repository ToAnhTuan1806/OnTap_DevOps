#!/bin/sh

set -e

SITE_DIR="$(cd "$(dirname "$0")/site" && pwd)"

# Xử lý đường dẫn khi chạy trên Git Bash Windows
case "$(uname -s)" in
    MINGW*|MSYS*)
        SITE_DIR="$(cygpath -m "$SITE_DIR")"
        export MSYS_NO_PATHCONV=1
        ;;
esac

if docker container inspect web-tinh >/dev/null 2>&1; then
    docker rm -f web-tinh
fi

docker run -d \
    --name web-tinh \
    --restart unless-stopped \
    -p 8081:80 \
    --mount "type=bind,source=$SITE_DIR,target=/usr/share/nginx/html,readonly" \
    nginx:1.27-alpine