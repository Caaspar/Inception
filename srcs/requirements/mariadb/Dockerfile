FROM	debian:bookworm

RUN	apt update -y && apt install -y mariadb-server && rm -rf /var/lib/apt/lists/*

COPY	conf-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY	setup.sh /usr/local/bin/setup.sh

RUN chmod +x /usr/local/bin/setup.sh

EXPOSE	3306

CMD	["/usr/local/bin/setup.sh"]
