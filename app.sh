#!/bin/bash
set -e

APP_NAME="notes-app"
CONTAINER_NAME="notes-container"
REPO_URL="https://github.com/LondheShubham153/django-notes-app.git"

echo "Starting deployment..."

# Clone if not exists
if [ ! -d "django-notes-app" ]; then
    git clone $REPO_URL
fi

cd django-notes-app

# Remove old container if exists
docker rm -f $CONTAINER_NAME 2>/dev/null || true

# Build image
docker build --no-cache -t $APP_NAME .

# Run container
docker run -d -p 8000:8000 --name $CONTAINER_NAME $APP_NAME

echo "Deployment completed"

