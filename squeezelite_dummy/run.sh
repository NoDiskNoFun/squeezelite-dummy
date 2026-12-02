#!/usr/bin/with-contenv bashio
set -e

NAME="$(bashio::config 'player_name')"
MAC="$(bashio::config 'player_mac')"
SERVER="$(bashio::config 'server')"

ARGS=(-n "$NAME" -m "$MAC" -o null)
if bashio::var.has_value "$SERVER"; then
  ARGS+=(-s "$SERVER")
fi

bashio::log.info "Starte Squeezelite-Dummy '${NAME}' (${MAC}) mit Ausgabe ins Leere ..."
exec squeezelite "${ARGS[@]}"
