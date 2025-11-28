#!/usr/bin/env bash
# deploy.sh - run on VM to pull latest images and restart docker-compose
set -e

COMPOSE_FILE=${1:-docker-compose.yml}
PROJECT_DIR=${2:-/home/ubuntu/crud-dd-task-mean-app}

echo "Deploy script running in $PWD"
echo "Using compose file: $COMPOSE_FILE"
echo "Project dir: $PROJECT_DIR"

cd $PROJECT_DIR || { echo "Project dir not found"; exit 1; }

# ensure docker-compose v2 available as `docker compose`
docker compose pull
docker compose up -d --remove-orphans
docker image prune -f

echo "Deployment complete"
