#!/usr/bin/env bash

set -uo pipefail

ASSETS="$HOME/.config/quickshell/notification/assets"
FALLBACK_ICON="$ASSETS/media.svg"
DEBOUNCE=1.2   # seconds of metadata silence before notifying
COOLDOWN=0     # 0 = never re-notify the same title this session; N = allow again after N seconds
TIMEOUT=5000   # notification timeout (ms)

RUNDIR="${XDG_RUNTIME_DIR:-/tmp}/media-notify"
ARTDIR="$RUNDIR/art"
mkdir -p "$ARTDIR"

exec 9>"$RUNDIR/lock"
flock -n 9 || exit 0

SEP=$'\x1f'   # unit separator: can't show up in titles, unlike '|'
PLAYERCTL_PID=""
NOTIF_ID=""
declare -A SEEN

cleanup() {
    [[ -n $PLAYERCTL_PID ]] && kill "$PLAYERCTL_PID" 2>/dev/null
    rm -rf "$ARTDIR"
}
trap cleanup EXIT
trap 'exit 0' INT TERM HUP

urldecode() { printf '%b' "${1//%/\\x}"; }

resolve_icon() {
    local url="$1" dest path
    [[ -z $url ]] && { printf '%s' "$FALLBACK_ICON"; return; }

    dest="$ARTDIR/$(printf '%s' "$url" | md5sum | cut -d' ' -f1)"
    if [[ ! -s $dest ]]; then
        case "$url" in
            http://*|https://*)
                curl -sfL --max-time 3 -o "$dest.tmp" "$url" && mv -f "$dest.tmp" "$dest"
                rm -f "$dest.tmp" ;;
            file://*)
                path=$(urldecode "${url#file://}")
                [[ -r $path ]] && cp -f "$path" "$dest" ;;
        esac
    fi

    [[ -s $dest ]] && printf '%s' "$dest" || printf '%s' "$FALLBACK_ICON"
}

handle() {
    local title artist art key now last icon body
    IFS="$SEP" read -r title artist art <<<"$1"
    [[ -z $title ]] && return

    key="$title"
    now=$EPOCHSECONDS
    if [[ -n ${SEEN["$key"]+x} ]]; then
        last=${SEEN["$key"]}
        (( COOLDOWN == 0 || now - last < COOLDOWN )) && return
    fi
    SEEN["$key"]=$now

    icon=$(resolve_icon "$art")
    body=""
    [[ -n $artist ]] && body="by $artist"

    # Replace the previous media notification instead of stacking them.
    local args=(-a media -i "$icon" -t "$TIMEOUT" -p)
    [[ -n $NOTIF_ID ]] && args+=(-r "$NOTIF_ID")
    NOTIF_ID=$(notify-send "${args[@]}" -- "$title" "$body" 2>/dev/null) || NOTIF_ID=""
}

while :; do
    exec {fd}< <(playerctl --follow metadata \
        --format "{{title}}${SEP}{{artist}}${SEP}{{mpris:artUrl}}" 2>/dev/null)
    PLAYERCTL_PID=$!
    pending=""

    while :; do
        IFS= read -r -t "$DEBOUNCE" -u "$fd" line
        rc=$?
        if (( rc == 0 )); then
            [[ -n $line && $line != "$SEP"* ]] && pending=$line
        elif (( rc > 128 )); then
            [[ -n $pending ]] && handle "$pending"
            pending=""
        else
            break   # EOF: playerctl died
        fi
    done

    exec {fd}<&-
    kill "$PLAYERCTL_PID" 2>/dev/null
    PLAYERCTL_PID=""
    sleep 2   # then restart playerctl
done

