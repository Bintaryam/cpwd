#!/usr/bin/env bash

set -e

usage() {
    printf '%s\n' 'Usage: ./uninstall.sh [--system]' \
        'Remove cpwd from ~/.local/bin. Use --system for /usr/local/bin.'
}

if (( $# > 1 )); then
    usage >&2
    exit 2
fi

case "${1:-}" in
    '')
        install_path="${HOME:?HOME is required for a user uninstall}/.local/bin/cpwd"
        remover=(rm)
        ;;
    --system)
        install_path=/usr/local/bin/cpwd
        remover=(sudo rm)
        ;;
    -h|--help)
        usage
        exit 0
        ;;
    *)
        usage >&2
        exit 2
        ;;
esac

if [[ ! -f "$install_path" ]]; then
    printf 'cpwd is not installed at %s\n' "$install_path"
    exit 0
fi

if read -rp "Remove $install_path? [y/N] " answer && [[ "$answer" =~ ^[Yy]$ ]]; then
    "${remover[@]}" -- "$install_path"
    printf 'Removed %s\n' "$install_path"
else
    printf '%s\n' 'Uninstallation cancelled.'
fi
