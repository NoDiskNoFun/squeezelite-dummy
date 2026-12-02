#!/usr/bin/with-contenv bashio
set -e

NAME="$(bashio::config 'player_name')"
MAC="$(bashio::config 'player_mac')"
SERVER="$(bashio::config 'server')"

# -C 1: Ausgabegerät im Leerlauf schließen, sonst läuft "null" in einer Endlosschleife (100 % CPU)
ARGS=(-n "$NAME" -m "$MAC" -o null -C 1)
if bashio::var.has_value "$SERVER"; then
  ARGS+=(-s "$SERVER")
fi

bashio::log.info "Starte Squeezelite-Dummy '${NAME}' (${MAC}) mit Ausgabe ins Leere ..."
exec squeezelite "${ARGS[@]}"
