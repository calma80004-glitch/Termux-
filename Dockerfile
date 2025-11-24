FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    kali-linux-large \
    xfce4 \
    xfce4-goodies \
    novnc \
    websockify \
    x11vnc \
    tigervnc-standalone-server \
    supervisor \
    dbus-x11 \
    sudo \
    curl \
    wget \
    nano \
    net-tools

RUN mkdir -p /root/.vnc && \
    x11vnc -storepasswd "1234" /root/.vnc/passwd

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/start.sh"]