#!/usr/bin/env bash
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"&&pwd)"
export QML_XHR_ALLOW_FILE_READ=1
export QS_THEME="${1:-mainTheme}"

exec quickshell -p "$DIR/lock_shell.qml"
