#!/bin/bash
set -euo pipefail

IMAGE_NAME="playwright_server"
CONTAINER_NAME="playwright_server"

build() {
    echo "Building image '${IMAGE_NAME}' ..."
    podman build -t "${IMAGE_NAME}" .
    echo "Done."
}

run() {
    if podman ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        podman stop "${CONTAINER_NAME}" 2>/dev/null || true
        podman rm "${CONTAINER_NAME}" 2>/dev/null || true
    fi

    podman run -d \
        --name "${CONTAINER_NAME}" \
        --init \
        --ipc=host \
        --add-host host.docker.internal:host-gateway \
        -p 127.0.0.1:3000:3000 \
        -p 127.0.0.1:6080:6080 \
        -p 127.0.0.1:5900:5900 \
        "${IMAGE_NAME}"

    echo ""
    echo "  noVNC      : http://127.0.0.1:6080/vnc.html"
    echo "  VNC        : vnc://127.0.0.1:5900 (no password)"
    echo "  Playwright : ws://127.0.0.1:3000/"
    echo ""
    echo "  Launch a browser: ./local_playwright.sh codegen https://example.com"
    echo ""
}

stop() {
    if podman ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        podman stop "${CONTAINER_NAME}"
        echo "Stopped."
    else
        echo "Not running."
    fi
}

codegen() {
    local url="${1:-https://example.com}"
    echo "Launching codegen for: ${url}"
    echo "Browser at: http://127.0.0.1:6080/vnc.html"
    echo "Ctrl+C to stop."
    echo ""
    podman exec -e DISPLAY=:99 -it "${CONTAINER_NAME}" \
        npx -y playwright@1.60.0 codegen "${url}"
}

case "${1:-run}" in
    build)   build ;;
    run)     run ;;
    codegen) codegen "${2:-}" ;;
    stop)    stop ;;
    *)
        echo "Usage: ./local_playwright.sh [build|run|codegen <url>|stop]"
        exit 1
        ;;
esac
