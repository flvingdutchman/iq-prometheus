set -euxo pipefail
cd /home/prometheus

docker compose pull || true
docker compose build --pull
docker compose up -d

docker image prune -f || true
