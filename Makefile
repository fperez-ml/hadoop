up:
	docker compose up -d

clean:
	docker compose stop
	docker compose rm -f
	docker images --filter reference=hadoop-docker* -q | xargs -I {} docker rmi -f {}


clean_all:
	docker compose stop
	docker compose rm -f
	docker image ls -q | xargs -I {} docker rmi -f {}
	docker volume ls -q | xargs -I {} docker volume rm -f {}

shell_namenode:
	docker exec -it hadoop-namenode bash

shell_resourcemanager:
	docker exec -it hadoop-resourcemanager bash