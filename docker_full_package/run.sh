#!/bin/bash
docker network create mynet
docker run -d --name webapp1 --network=mynet busybox sleep 3000
docker run -d --name webapp2 --network=mynet busybox sleep 3000
docker exec -it webapp1 sh -c "ping -c 3 webapp2"
