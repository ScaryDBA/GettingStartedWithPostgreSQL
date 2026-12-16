## creating a PostgreSQL container

## First, create a directory on your machine to host the PostgreSQL volume
## substitute the path with your own, but make sure to use an absolute path
## 1. Linux/MacOS
mkdir -p /home/user/bu

## 1. Windows/Powershell
mkdir C:/bu

## Creating a container
## 2. Linux/MacOS
docker run -d --name StartingPostgreSQL \
    -p 5432:5432 \
    -e POSTGRES_PASSWORD=Some*Passw0rd \
    -v /home/user/bu:/var/lib/postgresql/bu \
    -e POSTGRES_USER=postgres \
    postgres:latest
    
## Windows/Powershell
docker run -d --name StartingPostgreSQL `
    -p 5432:5432 `
    -e POSTGRES_PASSWORD=Some*Passw0rd `
    -v C:/bu:/var/lib/postgresql/bu `
    -e POSTGRES_USER=postgres `
    postgres:latest

## you'll see a long container ID indicating the container has been created successfully

## 3. Checking thes status of the container
docker ps -f 'name=StartingPostgreSQL'

## you'll see a table that looks something like this:
##CONTAINER ID   IMAGE             COMMAND                  CREATED          STATUS          PORTS                                       NAMES
##fbaeeca18f87   postgres:latest   "docker-entrypoint.s…"   52 seconds ago   Up 52 seconds   0.0.0.0:5432->5432/tcp, :::5432->5432/tcp   StartingPostgreSQL

## 4. stopping a container
docker stop StartingPostgreSQL

## you'll see the name of the container stopped

## starting a container
docker start StartingPostgreSQL

## you'll see the name of the container started


## In case of problems, this will stop and remove the container
docker stop StartingPostgreSQL
docker rm StartingPostgreSQL
