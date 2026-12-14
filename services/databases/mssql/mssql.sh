#!/usr/bin/env bash
# Usage: ./mssql.sh <file.env> [up|upgrade|pull|start|stop|restart|down|purge|logs|ps|config|shell]
#   up      create and start the container (default)
#   upgrade pull the image then recreate the container if it changed
#   pull    download the latest version of the image tag
#   start   start a stopped container
#   stop    stop without removing
#   down    remove the container (the data volume is kept)
#   purge   remove the container AND its volumes (all data lost, asks for confirmation)
#   logs    follow the logs
#   ps      show container status
#   config  print the resolved compose file with variables
#   shell   open sqlcmd as sa inside the container
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $# -lt 1 || "$1" == "-h" || "$1" == "--help" ]]; then
    # Print the header comment block (line 2 up to the first non-comment line)
    awk 'NR > 1 && /^#/ { sub(/^# ?/, ""); print; next } NR > 1 { exit }' "$0"
    exit 1
fi

ENV_FILE="$1"
ACTION="${2:-up}"

# Accept a path relative to the current directory or to the script directory
if [[ ! -f "$ENV_FILE" && -f "$DIR/$ENV_FILE" ]]; then
    ENV_FILE="$DIR/$ENV_FILE"
fi
if [[ ! -f "$ENV_FILE" ]]; then
    echo "File not found: $1" >&2
    exit 1
fi

compose() {
    docker compose -f "$DIR/compose.yaml" --env-file "$ENV_FILE" "$@"
}

# Remove container, network and volumes after confirmation (the image is kept)
purge() {
    local resolved project volumes
    resolved="$(compose config)"
    project="$(awk '/^name:/ { print $2; exit }' <<<"$resolved")"
    volumes="$(awk '/^volumes:/ { v = 1; next } v && /^    name:/ { print "  - " $2 }' <<<"$resolved")"
    echo "This will permanently delete instance '$project':"
    echo "  container + network"
    echo "  volumes:"
    echo "$volumes"
    read -r -p "Type the instance name to confirm: " answer
    if [[ "$answer" != "$project" ]]; then
        echo "Aborted." >&2
        exit 1
    fi
    compose down -v
}

case "$ACTION" in
    up)      compose up -d ;;
    upgrade) compose pull && compose up -d ;;
    pull)    compose pull ;;
    start)   compose start ;;
    stop)    compose stop ;;
    restart) compose restart ;;
    down)    compose down ;;
    purge)   purge ;;
    logs)    compose logs -f ;;
    ps)      compose ps ;;
    config)  compose config ;;
    shell)   compose exec mssql sh -c 'exec /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C' ;;
    *)       echo "Unknown action: $ACTION" >&2; exit 1 ;;
esac
