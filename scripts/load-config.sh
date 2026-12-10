#!/bin/bash

# Shared configuration loader for Kanopi Drupal DDEV commands
# Uses environment variables set during add-on installation
# Usage: source this file, then call load_kanopi_config

#ddev-generated

# Configuration variables can be added here by project-configure command

load_kanopi_config() {
    # Configuration is now handled entirely via environment variables
    # Set defaults for any missing values

    # Theme Configuration
    export THEME=${THEME:-'themes/custom/mytheme'}
    export THEMENAME=${THEMENAME:-'mytheme'}

    # Hosting Configuration
    export HOSTING_PROVIDER=${HOSTING_PROVIDER:-'pantheon'}
    export HOSTING_SITE=${HOSTING_SITE:-''}
    export HOSTING_ENV=${HOSTING_ENV:-'dev'}

    # Migration Configuration
    export MIGRATE_DB_SOURCE=${MIGRATE_DB_SOURCE:-''}
    export MIGRATE_DB_ENV=${MIGRATE_DB_ENV:-''}

    # Debug output if requested
    if [ "${KANOPI_CONFIG_DEBUG:-false}" = "true" ]; then
        echo "Configuration loaded from environment variables:"
        echo "  Theme: $THEMENAME at $THEME"
        echo "  Hosting: $HOSTING_PROVIDER ($HOSTING_SITE.$HOSTING_ENV)"
        if [ -n "$MIGRATE_DB_SOURCE" ]; then
            echo "  Migration Source: $MIGRATE_DB_SOURCE ($MIGRATE_DB_ENV)"
        fi
    fi
}

# Echo the configured SSH key name. REMOTE_SSH_KEY is preferred; HOSTING_KEY is
# still read for projects configured before the rename.
kanopi_ssh_key_name() {
    printf '%s' "${REMOTE_SSH_KEY:-${HOSTING_KEY:-}}"
}

# Echo the private key path for the configured SSH key if it exists in the
# container (copied there by `ddev project-auth`); echoes nothing otherwise.
# Never assumes a default key name.
kanopi_ssh_key_file() {
    local key
    key="$(kanopi_ssh_key_name)"
    [ -z "$key" ] && return 0
    # Ignore public-key suffix so we point at the private key.
    key="${key%.pub}"
    local candidate
    # Prefer an explicit existing path, then the key copied into ~/.ssh.
    for candidate in "$key" "${HOME}/.ssh/$(basename "$key")"; do
        if [ -f "$candidate" ]; then
            printf '%s' "$candidate"
            return 0
        fi
    done
    return 0
}

# Echo ssh identity options when an SSH key is configured; otherwise echo
# nothing so ssh/rsync fall back to the forwarded SSH agent (ddev auth ssh).
kanopi_ssh_identity_opts() {
    local key key_file
    key="$(kanopi_ssh_key_name)"
    key_file="$(kanopi_ssh_key_file)"
    if [ -n "$key_file" ]; then
        printf -- '-i %s -o IdentitiesOnly=yes' "$key_file"
        return 0
    fi
    # Key not in the container: pin to the agent key whose comment matches.
    if [ -n "$key" ]; then
        local pub="/tmp/kanopi_ssh_${HOSTING_USER:-remote}.pub"
        if ssh-add -L 2>/dev/null | grep -F "$(basename "${key%.pub}")" | head -n1 > "$pub" && [ -s "$pub" ]; then
            chmod 600 "$pub"
            printf -- '-i %s -o IdentitiesOnly=yes' "$pub"
        else
            rm -f "$pub"
            echo "Warning: REMOTE_SSH_KEY='${key}' not found in container or SSH agent; using agent keys. Run 'ddev project-auth' to load it." >&2
        fi
    fi
    return 0
}
