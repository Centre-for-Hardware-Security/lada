#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${ROOT_DIR}/build-qmake"
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

QMAKE_BIN="${QMAKE:-}"
if [[ -z "${QMAKE_BIN}" ]]; then
    if command -v qmake-qt5 >/dev/null 2>&1; then
        QMAKE_BIN="qmake-qt5"
    elif command -v qmake >/dev/null 2>&1; then
        QMAKE_BIN="qmake"
    else
        echo "Could not find qmake or qmake-qt5." >&2
        exit 1
    fi
fi

"${QMAKE_BIN}" "${ROOT_DIR}/ff_group_viewer.pro"
make -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 4)"

echo
echo "Built: ${BUILD_DIR}/ff_group_viewer"
