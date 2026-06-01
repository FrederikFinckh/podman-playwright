# Playwright + noVNC in a Container

Run Playwright with a visible browser through a web-based VNC viewer.

## Prerequisites

- **Podman** (or Docker — replace `podman` with `docker` in `local_playwright.sh`)
- A web browser

## Quick Start

```bash
./local_playwright.sh
```

Open **http://127.0.0.1:6080/vnc.html** in your browser.

> **Use `127.0.0.1`, not `localhost`.** The container's websockify only handles
> IPv4; browsers resolving `localhost` to `::1` will get `ERR_CONNECTION_RESET`.

## Commands

| Command | Description |
|---|---|
| `./local_playwright.sh` | Build + run |
| `./local_playwright.sh codegen <url>` | Launch codegen (browser appears in noVNC) |
| `./local_playwright.sh stop` | Stop the container |

## Ports

| Port | Purpose |
|---|---|
| 3000 | Playwright WebSocket server |
| 6080 | noVNC web UI |
| 5900 | VNC (for native VNC clients, no password) |
