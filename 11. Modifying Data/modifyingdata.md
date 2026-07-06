# Modifying Data in PostgreSQL

I picked the order for the different kinds of queries in PostgreSQL with some forethought. I put the `INSERT` statement first so that we could generate data for all the other lessons. Then, I skipped over the other kinds of data manipulation to move on to querying through the `SELECT` statement. I did this for one very important reason, you need to understand the `WHERE` clause to use `UPDATE` and `DELETE`. I simply felt explaining how you filtered data for a `SELECT` statement was a logical progression. Then, with the `WHERE` clause in hand, we could proceed on to making changes to our data.

Let's make sure we're connected to psql before we start:

```bash
psql -d ham_shack -h localhost -U radiodev
```

## UPDATE

The `UPDATE` statement syntax is extremely simple. You can only modify one table at a time. So you define the table you wish to change, then, define the column or columns that you're changing. Finally, filter with a WHERE clause:

```sql
UPDATE
	people.operator
SET
	last_name = 'Smith'
WHERE
	callsign = 'GG7WXYZ';
```

The last bit is the most important. You don't have to use a WHERE clause. If we left it off this query, every value in the column `last_name` would be changed to 'Smith'. It's not uncommon to do this with intent, but it's also very common to do this by accident. BE CAUTIOUS. If your where clauses matches multiple rows in the table, multiple rows will be updated.

When you execute the query through psql, you get a single line back letting you know what you did and how many rows it affected:

```text
UPDATE 1
```

If you want to update more than one column, simply add them to the `SET` part of the statement:

```sql
UPDATE 
	people.operator
SET
	first_name = 'Bob',
	last_name = 'McCall'
WHERE
	callsign = 'VK39AA';
```

That's largely it when it comes to `UPDATE`. One more thing to know though, you can add a `FROM` clause to the query. In the `FROM` clause, you can then `JOIN` to multiple tables. This is done in order to perform an `UPDATE` based on other data within the database. You're still only, ever, updating a single table at a time though. In that case, you can also use aliases for the table names, including the one being updated.

Let's remove data.

## DELETE

Before we remove data, let's add a couple of rows, just so we can remove them later:

```sql
INSERT
	INTO
	gear.antenna 
(antenna_name)
VALUES
('End fed half wave'),
('Dipole'),
('Fan');
```

Like `UPDATE`, `DELETE` is a single table operation. The syntax is quite simple as well:

```sql
DELETE
FROM
	gear.antenna
WHERE
	antenna_name = 'Fan';
```

As with `UPDATE`, if you leave off the `WHERE` clause, wave goodbye to your data. A little more on that in a little bit. Running that, similar to `UPDATE`, we get what we did, and the number of rows affected:

```text
DELETE 1
```

What if we wanted to get rid of the very first row in the `antenna` table? Here's the query, go ahead and run it:

```sql
DELETE
FROM
	gear.antenna 
WHERE
	antenna_id = 1;
```

You should see this error:

```text
ERROR:  update or delete on table "antenna" violates foreign key constraint "radio_antenna_antenna_id_fkey" on table "radio_antenna"
DETAIL:  Key (antenna_id)=(1) is still referenced from table "radio_antenna".
```

Because we have referential integrity in our database through the definition of foreign keys, we can't just delete data that is in use. There is a validation before the `DELETE` occurs. 

Let's run one more `DELETE` statement:

```sql
DELETE
FROM
	gear.antenna
WHERE
	antenna_id > 5;
```

The results:

```text
DELETE 2
```

I just wanted you to see more than one row affected.

You can reference other tables in a `DELETE` statement, but it's through the `USING` clause. However, as before, you're still only, ever, deleting from a single table. The other tables would be to provide a more sophisticated filtering mechanism based on data in the database. 

One final note on `UPDATE` and `DELETE`. In PostgreSQL, by default, when you modify or remove a row, you're not really doing either. In the case of an `UPDATE`, what happens is that the previous row is marked as logically deleted and a new row is inserted into the table. No physical delete occurs. Same thing with the `DELETE` statement. The row in question is logically deleted. This is all a part of the Multi-Version Concurrency Control (MVCC), the mechanism within Postgres that makes it so that readers seldom block writers and writers seldom block readers. A process called the vacuum will come along and clean up the logically deleted rows, ultimately removing them from the system. The behaviors and management of the MVCC and vacuum are extremely detailed. We won't cover them here. However, I think it's good information to have in order to better learn how PostgreSQL works.

We have one more, somewhat optional lesson on preparing you for further learning in PostgreSQL, setting up the BlueBox database.