#!/usr/bin/with-contenv bashio
# Reads the add-on options and hands them to the relay as environment variables.

set -e

TOKEN="$(bashio::config 'token')"
GATEWAY="$(bashio::config 'gateway')"

if bashio::var.is_empty "${TOKEN}" || [ "${TOKEN}" = "null" ]; then
    bashio::log.fatal "No token set."
    bashio::log.fatal "In PageCrawl: Settings -> Relays -> Add machine, then paste"
    bashio::log.fatal "the token into this add-on's Configuration tab and restart."
    bashio::exit.nok
fi

export PAGECRAWL_RELAY_TOKEN="${TOKEN}"

if bashio::var.has_value "${GATEWAY}" && [ "${GATEWAY}" != "null" ]; then
    # Only needed for a self-hosted PageCrawl.
    export PAGECRAWL_RELAY_GATEWAY="${GATEWAY}"
fi

ARGS="-headless"
if bashio::config.true 'verbose'; then
    ARGS="${ARGS} -verbose"
fi

# Report what is actually wrong before starting, so the add-on log answers "why is
# this not working" without anyone needing a terminal.
bashio::log.info "Checking this machine can relay..."
if ! pagecrawl-relay -check; then
    bashio::log.warning "The self-check found problems (above). Starting anyway;"
    bashio::log.warning "checks will fall back to PageCrawl's own proxies meanwhile."
fi

bashio::log.info "Starting PageCrawl Relay."
# shellcheck disable=SC2086
exec pagecrawl-relay ${ARGS}
