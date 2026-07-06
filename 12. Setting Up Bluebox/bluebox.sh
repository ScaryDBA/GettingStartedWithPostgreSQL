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

##psql connection string
psql -h localhost -p 5432 -U bb_admin -d bluebox
