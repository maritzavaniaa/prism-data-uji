#!/usr/bin/env bash

APP_NAME="worker-service"
APP_PORT=8080
HEALTH_PATH="/health"
MAX_RETRIES=3
SLEEP_SECONDS=2

check_health() {
    curl -fsS "http://localhost:${APP_PORT}${HEALTH_PATH}"
}

print_status() {
    echo "${APP_NAME}: checking service"
}

print_status
check_health
