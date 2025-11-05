FROM	debian:bookworm

RUN	apt update -y && apt upgrade -y && apt install -y nginx openssl gettext-base && rm -rf /var/lib/apt/lists/*

COPY	./default.conf /etc/nginx/conf.d/default.conf
COPY	./setup_ssl.sh /usr/local/bin/setup_ssl.sh

RUN	chmod +x /usr/local/bin/setup_ssl.sh

EXPOSE 443

CMD ["/usr/local/bin/setup_ssl.sh"]
