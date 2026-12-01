#!/bin/sh

set -e

case "$(uname -s)" in
    MINGW*|MSYS*)
        export MSYS_NO_PATHCONV=1
        ;;
esac

if docker container inspect db-thu >/dev/null 2>&1; then
    docker rm -f db-thu
fi

docker volume create pgdata-thu

docker run -d \
    --name db-thu \
    --restart unless-stopped \
    -e POSTGRES_DB=shoplite \
    -e POSTGRES_USER=shoplite \
    -e POSTGRES_PASSWORD=thu123 \
    -p 5433:5432 \
    -v pgdata-thu:/var/lib/postgresql/data \
    postgres:16-alpine