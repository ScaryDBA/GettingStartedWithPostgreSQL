## 1. pull the latest image of postgres from the docker hub
docker pull postgres:latest

## if you see an error, check to ensure a Docker client is running and you have internet connectivity
## you should see "latest: Pulling from library/postgres"
## as well as id's, pull status and download status

## 2.validate the image is pulled successfully
docker images

## you should see a table of images consisting of REPOSITORY, TAG, IMAGE ID, CREATED, and SIZE
## this will be the name, version, and other details of the pulled image

## optional: pull a specific version of PostgreSQL
docker pull postgres:17.10

## it will look a lot like the output from pulling the latest image, but with the specific version tag instead of "latest"