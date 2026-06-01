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

## Accessing a Host Server

To reach a server running on the host from inside the container:

1. **Start Server on an accessible address.** By default some dev servers only bind to `localhost`, which is unreachable from the container. Bind to all interfaces instead:

   ```bash
   npx vite --host 0.0.0.0
   # or in vite.config.ts:  server: { host: '0.0.0.0' }
   ```

2. **Use `host.docker.internal` as the hostname** inside the container. This resolves to the host's gateway IP automatically (added via `--add-host` in the run command).

   For example, with codegen:

   ```bash
   ./local_playwright.sh codegen http://host.docker.internal:5173
   ```

   Or in a Playwright test config:

   ```js
   baseURL: 'http://host.docker.internal:5173'
   ```

> **Why not the LAN IP directly?** `host.docker.internal` works regardless of which network interface your LAN IP lives on, and survives IP changes (e.g. DHCP). You can of course use your `192.168.x.x` address instead if you prefer — just make sure Vite is bound to it (or to `0.0.0.0`).
