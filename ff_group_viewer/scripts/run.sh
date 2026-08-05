#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -x "${ROOT_DIR}/build/ff_group_viewer" ]]; then
    EXECUTABLE="${ROOT_DIR}/build/ff_group_viewer"
elif [[ -x "${ROOT_DIR}/build-qmake/ff_group_viewer" ]]; then
    EXECUTABLE="${ROOT_DIR}/build-qmake/ff_group_viewer"
else
    echo "The viewer has not been built yet." >&2
    echo "Run either:" >&2
    echo "  ${ROOT_DIR}/scripts/build_release.sh" >&2
    echo "  ${ROOT_DIR}/scripts/build_qmake.sh" >&2
    exit 1
fi

exec "${EXECUTABLE}" "$@"
