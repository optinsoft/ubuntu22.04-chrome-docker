FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

ARG CHROME_VERSION=128.0.6613.119
ARG CHROME_LANG=en-US

ENV DISPLAY=:0

RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    ca-certificates \
    gnupg \
    supervisor \
    xvfb \
    openbox \
    x11vnc \
    novnc \
    websockify \
    dbus-x11 \
    x11-utils \
    tzdata \
    locales \
    fonts-liberation \
    fonts-noto \
    fonts-noto-cjk \
    fonts-dejavu-core \    
    && rm -rf /var/lib/apt/lists/*


# noVNC start page
RUN ln -sf /usr/share/novnc/vnc.html /usr/share/novnc/index.html


# locales
RUN locale-gen en_US.UTF-8 ru_RU.UTF-8

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8


# Chrome user
RUN useradd -m -s /bin/bash chrome


RUN mkdir -p \
    /home/chrome/.config/google-chrome \
    /config/profile \
    /config/downloads


# Install Google Chrome
RUN set -eux; \
    URL="https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${CHROME_VERSION}-1_amd64.deb"; \
    echo "Downloading $URL"; \
    wget -O /tmp/chrome.deb "$URL"; \
    apt-get update; \
    apt-get install -y /tmp/chrome.deb; \
    rm /tmp/chrome.deb; \
    rm -rf /var/lib/apt/lists/*



# permissions
RUN chown -R chrome:chrome \
    /home/chrome \
    /config


COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh


EXPOSE 5900
EXPOSE 3000


ENTRYPOINT ["/start.sh"]