#!/bin/bash

# Source your environment variables when running commands from the CLI
# Usage: clienv make test

clienv() {
    local _clienv_origin _clienv_file=""
    _clienv_origin="$(pwd)" || exit 1

    while true; do
        if [ -f .env ]; then
            _clienv_file="$(pwd)/.env"
            break
        fi
        if [ "$(pwd)" = "/" ]; then
            break
        fi
        cd .. || exit 1
    done

    cd "$_clienv_origin" || exit 1

    if [ -n "$_clienv_file" ]; then
        # Export all env vars found for use by CLI commands
        set -a
        # shellcheck disable=SC1090
        . "$_clienv_file"
    fi

    exec "$@"
}

clienv "$@"
