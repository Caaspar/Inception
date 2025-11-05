all:
	mkdir -p /home/cgerner/data/mariadb /home/cgerner/data/wordpress
	@cp -n /home/cgerner/tmp/.env srcs/
	docker-compose -f srcs/docker-compose.yml up -d --build

clean:
	docker-compose -f srcs/docker-compose.yml down
	rm -rf srcs/.env

fclean: clean
	docker system prune -af
	sudo rm -rf /home/cgerner/data/mariadb /home/cgerner/data/wordpress
	rm -rf srcs/.env

re: fclean all
