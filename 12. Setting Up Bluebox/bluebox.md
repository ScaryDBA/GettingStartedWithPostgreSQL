# Setting up BlueBox

Ryan Booz created a fantastic PostgreSQL sample database, Bluebox. It represents a DVD rental kiosk (similar to the real one in the US, Redbox) and has a very sophisticated set of real data, tables, extensions and more. It's available as a dump that you can add to your own PostgreSQL cluster, or, it runs as a container. For our final lesson, we're going to go through the steps on setting this up. This lesson is considered optional, so don't feel like you have to do it. However, if you want a more complex system to learn on, Bluebox is the way to go. Future classes will be developed that go into more depth in PostgreSQL and those classes will use Bluebox.

However, before we set up Bluebox, I want to show you how to clean up your containers, if you want to.

## Removing Containers

You can only remove a container when it is stopped, so step one is to stop the container:

