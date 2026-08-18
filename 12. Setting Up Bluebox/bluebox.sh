/* 
Purely optional and informational. 
Only stop and remove the containers if you're truly done 
with them. Just stopping the container will reduce resource
use on your machine. Removing the container will free up some space. 
Removing the image frees up even more space.
*/

## Stop the container
docker stop StartingPostgreSQL

## Remove the container
docker rm StartingPostgreSQL

##Get a list of images
docker images

## Remove the image
docker rmi postgres:latest


## Clone the Bluebox repository
git clone https://github.com/ryanbooz/bluebox-docker.git

## change directory to bluebox-docker
cd bluebox-docker

## Run the start script
./start.sh

## Assuming you don't have psql locally installed
docker exec -it bluebox-18 "bash"

##psql connection string
psql -h localhost -p 5432 -U bb_admin -d bluebox
