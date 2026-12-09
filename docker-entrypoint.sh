#!/bin/sh
set -eu

case "${APP_KEY:-}" in
    "")
        echo "APP_KEY must be set before the application can start." >&2
        exit 1
        ;;
    base64:*)
        ;;
    *)
        export APP_KEY="base64:${APP_KEY}"
        ;;
esac

exec "$@"
