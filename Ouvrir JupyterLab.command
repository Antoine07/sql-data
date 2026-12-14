#!/bin/sh
set -eu

cd "$(dirname "$0")"
if ! docker info >/dev/null 2>&1; then
    docker desktop start --timeout 120
fi

docker compose up -d --build --wait --remove-orphans
jupyter=$(docker compose port jupyter 8888)
adminer=$(docker compose port adminer 8080)
open "http://${jupyter}/lab/tree/01_import_csv.ipynb" \
     "http://${adminer}/?server=mysql&username=atelier&db=lego_store"
