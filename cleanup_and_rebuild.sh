#!/bin/sh

# Остановка текущих контейнеров docker-compose
echo "Остановка текущих контейнеров..."
docker compose down --volumes

# Удаление текущих контейнеров и их данных
echo "Удаление текущих контейнеров..."
docker container prune -f
echo "Удаление всех образов..."
docker image prune -a
echo "Удаление всех томов..."
docker volume prune -f
echo "Удаление неиспользуемых сетей..."
docker network prune -f

docker rmi -f $(docker images -q)
docker system prune -a -f --volumes

docker builder prune

# Удаление директории data
echo "Удаление директории data..."
sudo rm -r data/

# Создание новых контейнеров из docker-compose
echo "Сборка и запуск новых контейнеров..."
docker compose build --no-cache && docker compose up

