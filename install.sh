#!/usr/bin/env bash

set -e

usage() {
    printf '%s\n' 'Usage: ./install.sh [--system]' \
        'Install cpwd in ~/.local/bin. Use --system for /usr/local/bin.'
}

offer_clipboard_dependency() {
    local package answer
    local -a package_install=(apt install)

    if [[ -n "${WAYLAND_DISPLAY:-}" ]] && command -v wl-copy >/dev/null 2>&1; then
        return 0
    fi
    if [[ -n "${DISPLAY:-}" ]] && command -v xclip >/dev/null 2>&1; then
        return 0
    fi

    if [[ -n "${WAYLAND_DISPLAY:-}" ]]; then
        package=wl-clipboard
    elif [[ -n "${DISPLAY:-}" ]]; then
        package=xclip
    else
        return 0
    fi

    if ! command -v apt >/dev/null 2>&1; then
        printf 'Install %s with your distribution’s package manager to enable copying.\n' "$package"
        return 0
    fi
    if (( EUID != 0 )); then
        package_install=(sudo "${package_install[@]}")
    fi

    printf 'To enable copying, run: %s %s\n' "${package_install[*]}" "$package"
    if [[ -t 0 && -t 2 ]] && read -rp "Install $package now? [y/N] " answer &&
        [[ "$answer" =~ ^[Yy]$ ]]; then
        if ! "${package_install[@]}" "$package"; then
            printf 'Could not install %s. You can retry with the command above.\n' "$package" >&2
        fi
    fi
}

if (( $# > 1 )); then
    usage >&2
    exit 2
fi

case "${1:-}" in
    '')
        install_dir="${HOME:?HOME is required for a user install}/.local/bin"
        installer=(install)
        ;;
    --system)
        install_dir=/usr/local/bin
        installer=(sudo install)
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

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
"${installer[@]}" -D -m 755 -- "$script_dir/cpwd" "$install_dir/cpwd"
printf 'Installed cpwd in %s\n' "$install_dir/cpwd"

if [[ -z "${1:-}" && ":${PATH:-}:" != *":$install_dir:"* &&
    ":${PATH:-}:" != *":$install_dir/:"* ]]; then
    printf '%s\n' 'To use cpwd from any directory, add this to your shell startup file:' \
        '  export PATH="$HOME/.local/bin:$PATH"'
fi

offer_clipboard_dependency
