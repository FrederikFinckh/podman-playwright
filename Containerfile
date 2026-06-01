FROM mcr.microsoft.com/playwright:v1.60.0-noble

RUN apt-get update && apt-get install -y \
    xvfb fluxbox x11vnc novnc websockify \
    && rm -rf /var/lib/apt/lists/*

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 3000 6080
CMD ["/start.sh"]
