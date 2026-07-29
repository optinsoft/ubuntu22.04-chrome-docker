# Chrome Docker (Ubuntu 22.04 + VNC + noVNC)

![Chrome running in noVNC](docs/screenshot.png)

A full-featured Chrome browser running inside a Docker container based on **Ubuntu 22.04 LTS**.

Access Chrome through:

- Web browser using noVNC
- Standard VNC client
- Isolated Docker environment
- Persistent Chrome profile

---

## Features

- Ubuntu 22.04 LTS base image
- Chrome downloaded from the Google archive
- Select Google version during build
- Xvfb virtual display
- Openbox lightweight desktop environment
- x11vnc VNC server
- noVNC web interface
- Browser access without installing a VNC client
- Persistent Chrome profile
- Configurable timezone
- Configurable display resolution

---

## Architecture

```
Host OS
|
| http://localhost:3000
|
noVNC
|
websockify
|
x11vnc :5900
|
Xvfb :0
|
Openbox
|
Chrome

```

---

## Requirements

- Docker >= 20.x
- Docker Compose >= 2.x

Check installation:

```bash
docker --version
docker compose version
```

---

# Quick Start

Clone the repository:

```bash
git clone https://github.com/optinsoft/ubuntu22.04-chrome-docker.git
cd ubuntu22.04-chrome-docker
```

Build the image:

```bash
docker compose build
```

Start the container:

```bash
docker compose up -d
```

Open Chrome:

```
http://localhost:3000
```

---

# VNC Access

A VNC server is available on:

```
localhost:5900
```

Compatible clients:

* TigerVNC Viewer
* RealVNC Viewer
* Remmina
* Any standard VNC client

---

# Configuration

Configuration is done through the `.env` file.

Example:

```env
CHROME_VERSION=128.0.3
CHROME_LANG=en-US
TZ=Europe/London

DISPLAY_WIDTH=1920
DISPLAY_HEIGHT=1080
DISPLAY_DEPTH=24
```

---

# Chrome Version

Default version:

```
Chrome 150.0.7871.128
```

Change Chrome version:

`.env`

```env
CHROME_VERSION=149.0.7827.200
```

Rebuild:

```bash
docker compose build --no-cache
docker compose up -d
```

---

# Chromw Language

Set Chrome download language:

```env
CHROME_LANG=en-US
```

Examples:

```
en-US
ru
de
fr
```

---

# Timezone

Configure container timezone:

```env
TZ=Europe/London
```

Examples:

```
Europe/London
Europe/Berlin
America/New_York
Asia/Tokyo
```

---

# Persistent Chrome Profile

Chrome profile is stored in:

```
/config/profile
```

The following data is preserved:

* bookmarks
* cookies
* history
* preferences
* installed extensions

Removing the container does not remove profile data:

```bash
docker compose down
```

---

# Project Structure

```
chrome-docker/

├── Dockerfile
├── docker-compose.yml
├── supervisord.conf
├── start.sh
├── .env
└── README.md
```

---

# Docker Compose Example

```yaml
services:

  chrome:
    build:
      args:
        CHROME_VERSION: ${CHROME_VERSION}
        CHROME_LANG: ${CHROME_LANG}

    container_name: chrome

    ports:
      - "3000:3000"
      - "5900:5900"

    environment:
      TZ: ${TZ}
      DISPLAY_WIDTH: ${DISPLAY_WIDTH}
      DISPLAY_HEIGHT: ${DISPLAY_HEIGHT}
      DISPLAY_DEPTH: ${DISPLAY_DEPTH}
      CHROME_PROXY: ${CHROME_PROXY:-}

    volumes:
      - ./config/profile:/config/profile
      - ./config/downloads:/config/downloads

    restart: unless-stopped
```

---

# Container Management

Start:

```bash
docker compose up -d
```

Stop:

```bash
docker compose down
```

View logs:

```bash
docker compose logs -f
```

Restart:

```bash
docker compose restart
```

---

# Installing Chrome Extensions

Extensions can be installed normally through Chrome.

Installed extensions are stored inside:

```
./config/profile
```

and survive container restarts.

---

# Display Resolution

Change screen size using `.env`:

```env
DISPLAY_WIDTH=2560
DISPLAY_HEIGHT=1440
DISPLAY_DEPTH=24
```

Restart the container:

```bash
docker compose restart
```

---

# Proxy Configuration

Route Chrome traffic through a proxy server using `.env`:

```env
CHROME_PROXY=http://192.168.1.100:8080
# Or for SOCKS5:
# CHROME_PROXY=socks5://192.168.1.100:1080
```

If the proxy server is running on your host machine, connect to it using `host.docker.internal`:

```env
CHROME_PROXY=http://host.docker.internal:8888
```

*Note: To leave the proxy disabled, simply keep the `CHROME_PROXY` variable empty or commented out.*

Restart the container:

```bash
docker compose up -d
```

---

# Security Notes

By default:

* VNC runs without authentication
* Port 5900 is exposed

For production or remote access:

* enable VNC password authentication
* use a reverse proxy
* restrict network access with firewall rules

---

# License

MIT License

You are free to use, modify, and distribute this project.

---

# Credits

Inspired by:

* noVNC
* x11vnc
* Google Chrome
