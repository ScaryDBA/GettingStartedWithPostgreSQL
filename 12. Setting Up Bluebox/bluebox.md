# Setting up Bluebox

Ryan Booz created a fantastic PostgreSQL sample database, Bluebox. It represents a DVD rental kiosk (similar to the real one in the US, Redbox) and has a very sophisticated set of real data, tables, extensions and more. It's available as a dump that you can add to your own PostgreSQL cluster, or, it runs as a container. In the container, pg_cron (a scheduling utility) runs scripts that simulate a real load.  For our final lesson, we're going to go through the steps on setting this up. This lesson is considered optional, so don't feel like you have to do it. However, if you want a more complex system to learn on, Bluebox is the way to go. Future classes will be developed that go into more depth in PostgreSQL and those classes will use Bluebox.

However, before we set up Bluebox, I want to show you how to clean up your containers, if you want to.

## Removing Containers

Only do this if you're done with the StartingPostgreSQL container. Containers are meant to live short lives. It's normal to throw them out regularly and then start them back up again. Just remember, use volumes when you do so you can retain information after the container is gone.

If you're still logged in to psql:

```sql
\q
```

Then exit the bash container:

```bash
exit
```

You can only remove a container when it is stopped, so step one is to stop the container:

```bash
docker stop StartingPostgreSQL
```

With the container stopped, you can now remove it:

```bash
docker rm StartingPostgreSQL
```

That will remove the container and everything in it, with the exception of anything stored in the local folder that you used as a volume.

The image will be retained unless you remove it too. To see the images on your machine:

```bash
docker images
```

You'll probably have one called `postgres:latest`. That's the one we want to remove:

```bash
docker rmi postgres:latest
```

And that's all there is to it.

## Bluebox

[The Bluebox repo is at this link.](https://github.com/ryanbooz/bluebox-docker). You can, of course, follow the instructions there. However, I'll also walk you through the setup here. 

First, whatever command line utility you're using, navigate to the folder where you're storing your git repositories. It will be the folder that this class is stored in. Once there, clone the Bluebox repository:

```bash
git clone https://github.com/ryanbooz/bluebox-docker.git
```

This will take several minutes and use up about 338mb amount of storage. Once it's done, change to the `bluebox-docker` folder.

```bash
cd bluebox-docker
```

Then, it's easy. Ryan included a shell script:

```bash
./start.sh
```

That script will walk you through selecting the version of PostgreSQL you want and the port to install it to (if you're still running the `StartingPostgreSQL` container, it will be using port 5432, stop the container or pick another port):

```text
Available versions: 14, 15, 16, 17, 18, 19-dev
Postgres version [18]: 18
Host port [5432]: 

----------------------------------------
Configuration:
  Postgres version: 18
  Host port:        5432
  Project name:     bluebox-pg18
----------------------------------------
```

Then, it will download the docker image, start the container, and load the database, all completely automatically. This step also takes several minutes on a good internet connection.

When you're done, you'll have a running container with Bluebox in it. The roles for connecting are as follows:

| Role | Password | Purpose |
| --- | --- | --- |
| bb_app | app_password | Application queries |
| bb_admin | admin_password | Schema admin |
| postgres | password | Superuser (use sparingly!) |

Ryan's script even helpfully pops out a psql connection string:

```bash
psql -h localhost -p 5432 -U bb_admin -d bluebox
```

This concludes the class. You have been introduced to PostgreSQL. Have fun!