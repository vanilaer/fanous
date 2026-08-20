#!/bin/sh
set -e

# Default and normalized port & secret path variables
export PORT="${PORT:-8080}"
RAW_PANEL_PATH="${PANEL_SECRET_PATH:-admin-hub}"
RAW_WS_PATH="${WS_SECRET_PATH:-api/v2/stream}"

# Normalize paths (strip accidental leading and trailing slashes)
export PANEL_SECRET_PATH=$(echo "$RAW_PANEL_PATH" | sed 's|^/*||;s|/*$||')
export WS_SECRET_PATH=$(echo "$RAW_WS_PATH" | sed 's|^/*||;s|/*$||')

# Configure 3x-ui base path to match the reverse proxy route
export XUI_INIT_WEB_BASE_PATH="/${PANEL_SECRET_PATH}/"
export XUI_IN_DOCKER="true"
export XUI_MAIN_FOLDER="/app"
export XUI_ENABLE_FAIL2BAN="false"

# Prepare system and runtime directories for Nginx and 3x-ui
mkdir -p /etc/x-ui /app/bin /var/log/nginx /var/lib/nginx/tmp /run/nginx /tmp/nginx
mkdir -p /tmp/nginx/client_body /tmp/nginx/proxy /tmp/nginx/fastcgi /tmp/nginx/uwsgi /tmp/nginx/scgi

# Render Nginx configuration
envsubst '${PORT} ${PANEL_SECRET_PATH} ${WS_SECRET_PATH}' < /app/nginx.conf.template > /etc/nginx/nginx.conf

# Validate and start Nginx reverse proxy
echo "Validating Nginx configuration for port ${PORT}..."
nginx -t

echo "Starting Camouflage Nginx gateway on port ${PORT}..."
nginx

# Start core application
echo "Starting 3x-ui core service..."
exec /app/x-ui
