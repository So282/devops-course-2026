#!/usr/bin/env bash
# Сценарий деплоя статического сайта на devops-vm
set -euo pipefail
REMOTE="${REMOTE:-devops}"
URL="${URL:-https://devops.local/}"
TARGET="/var/www/devops-site"
SRC="$(cd "$(dirname "$0")/.." && pwd)/site"

echo "[1/3] Проверка исходного каталога $SRC"
if [[ ! -d "$SRC" ]]; then
    echo "ОШИБКА: каталог $SRC не найден" >&2
    exit 2
fi

echo "[2/3] Проверка доступности сервера $REMOTE по SSH"
if ! ssh -o BatchMode=yes -o ConnectTimeout=5 "$REMOTE" true; then
    echo "ОШИБКА: сервер $REMOTE недоступен по SSH" >&2
    exit 3
fi

echo "[3/3] Доставка файлов через rsync"
rsync -az --delete --chmod=D755,F644 "$SRC/" "$REMOTE:$TARGET/"

echo "Проверка ответа сервера $URL"
code=$(curl -k -s -o /dev/null -w "%{http_code}" "$URL" 2>/dev/null || true)
if [[ "$code" != "200" ]]; then
    echo "ОШИБКА: сервер вернул код $code" >&2
    exit 4
fi
echo "Готово: сайт обновлён, код ответа $code"
exit 0
