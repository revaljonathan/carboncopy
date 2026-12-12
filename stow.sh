#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${HOME}"
MODE="-R"
DRY_RUN=0
VERBOSE=0
COMMON_ONLY=0
HOST_ONLY=0
HOST_ARG=""

usage() {
    local hosts
    hosts="$(list_hosts | paste -sd ',' - | sed 's/,/, /g')"
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [HOST]

Stow dotfiles from common/ and hosts/<HOST>/ into \$HOME.

Arguments:
  HOST               Host directory under hosts/ (default: current hostname)
                     Available hosts: ${hosts:-none}

Options:
  -n, --dry-run      Simulate changes without modifying the filesystem
  -R, --restow       Unstow then stow again to prune stale links (default)
  -S, --stow         Stow packages without unstowing first
  -D, --delete       Unstow (remove) symlinks
  -c, --common-only  Only process packages in common/
  -H, --host-only    Only process packages in hosts/<HOST>/
  -t, --target DIR   Target directory (default: \$HOME)
  -v, --verbose      Enable verbose stow output
  -h, --help         Show this help message
EOF
}

list_hosts() {
    shopt -s nullglob
    local dir
    for dir in "${REPO_DIR}/hosts"/*/; do
        basename "${dir%/}"
    done
    shopt -u nullglob
}

detect_host() {
    if [[ -n "${HOST_ARG}" ]]; then
        printf '%s\n' "${HOST_ARG}"
        return
    fi
    uname -n
}

stow_directory() {
    local stow_dir="$1"
    local label="$2"

    if [[ ! -d "${stow_dir}" ]]; then
        echo "Directory not found: ${stow_dir}" >&2
        return 1
    fi

    shopt -s nullglob
    local pkg_dirs=("${stow_dir}"/*/)
    shopt -u nullglob

    if [[ ${#pkg_dirs[@]} -eq 0 ]]; then
        echo "No packages found in ${label}/"
        return 0
    fi

    local normal_pkgs=()
    local nofold_pkgs=()
    local dir pkg

    for dir in "${pkg_dirs[@]}"; do
        pkg="$(basename "${dir%/}")"
        if [[ "${pkg}" == "scripts" ]]; then
            nofold_pkgs+=("${pkg}")
        else
            normal_pkgs+=("${pkg}")
        fi
    done

    local flags=(--dotfiles "${MODE}" -d "${stow_dir}" -t "${TARGET}")
    if [[ ${DRY_RUN} -eq 1 ]]; then
        flags+=(-n)
    fi
    if [[ ${VERBOSE} -eq 1 ]]; then
        flags+=(-v)
    fi

    if [[ ${#normal_pkgs[@]} -gt 0 ]]; then
        echo "==> ${label}: ${normal_pkgs[*]}"
        stow "${flags[@]}" "${normal_pkgs[@]}"
    fi

    if [[ ${#nofold_pkgs[@]} -gt 0 ]]; then
        echo "==> ${label} (--no-folding): ${nofold_pkgs[*]}"
        stow "${flags[@]}" --no-folding "${nofold_pkgs[@]}"
    fi
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -n|--dry-run)
            DRY_RUN=1
            shift
            ;;
        -R|--restow)
            MODE="-R"
            shift
            ;;
        -S|--stow)
            MODE="-S"
            shift
            ;;
        -D|--delete)
            MODE="-D"
            shift
            ;;
        -c|--common-only)
            COMMON_ONLY=1
            shift
            ;;
        -H|--host-only)
            HOST_ONLY=1
            shift
            ;;
        -t|--target)
            if [[ $# -lt 2 ]]; then
                echo "Missing argument for $1" >&2
                exit 1
            fi
            TARGET="$2"
            shift 2
            ;;
        -v|--verbose)
            VERBOSE=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        -*)
            echo "Unknown option: $1" >&2
            usage >&2
            exit 1
            ;;
        *)
            if [[ -n "${HOST_ARG}" ]]; then
                echo "Unexpected extra argument: $1" >&2
                usage >&2
                exit 1
            fi
            HOST_ARG="$1"
            shift
            ;;
    esac
done

if ! command -v stow >/dev/null 2>&1; then
    echo "Error: GNU stow is not installed or not in PATH." >&2
    exit 1
fi

if [[ ${COMMON_ONLY} -eq 1 && ${HOST_ONLY} -eq 1 ]]; then
    echo "Error: --common-only and --host-only cannot be used together." >&2
    exit 1
fi

if [[ ! -d "${TARGET}" ]]; then
    echo "Error: target directory does not exist: ${TARGET}" >&2
    exit 1
fi

if [[ ${HOST_ONLY} -eq 0 ]]; then
    stow_directory "${REPO_DIR}/common" "common"
fi

if [[ ${COMMON_ONLY} -eq 0 ]]; then
    HOST="$(detect_host)"
    HOST_DIR="${REPO_DIR}/hosts/${HOST}"
    if [[ ! -d "${HOST_DIR}" ]]; then
        echo "Error: host '${HOST}' not found under ${REPO_DIR}/hosts/." >&2
        echo "Available hosts: $(list_hosts | paste -sd ',' - | sed 's/,/, /g')" >&2
        echo "Pass a host explicitly (e.g. ./$(basename "$0") bismuth) or use --common-only." >&2
        exit 1
    fi
    stow_directory "${HOST_DIR}" "hosts/${HOST}"
fi
