#!/usr/bin/env sh
set -eu

compose="docker compose"

cleanup() {
  $compose down --remove-orphans
}
trap cleanup EXIT

$compose up --detach --build db app proxy
$compose --profile tools run --rm setup

attempt=0
until curl --fail --silent http://localhost:8080/health >/dev/null; do
  attempt=$((attempt + 1))
  if [ "$attempt" -ge 20 ]; then
    $compose logs
    exit 1
  fi
  sleep 2
done

curl --fail --silent http://localhost:8080/api/products > /tmp/products-before.json
grep -q 'KEY-001' /tmp/products-before.json

curl --fail --silent \
  --header 'Content-Type: application/json' \
  --data '{"amount": 2, "reason": "container integration test"}' \
  http://localhost:8080/api/products/1/stock > /tmp/stock-adjustment.json

$compose restart app proxy
curl --fail --retry 10 --retry-delay 2 --silent \
  http://localhost:8080/api/products/1 > /tmp/product-after.json
grep -q 'Compact Keyboard' /tmp/product-after.json

$compose stop db
$compose start db
curl --fail --retry 10 --retry-delay 2 --silent http://localhost:8080/health >/dev/null

echo 'Container integration workflow passed.'
