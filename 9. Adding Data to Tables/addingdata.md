## Adding Data To Postgresql

With tables in place, we can now introduce data into our PostgreSQL databases. I want to introduce a few manual insert statements, just to show some of the behaviors. These scripts will be in `addingdata_manual.sql` However, most of the data will get added by running one script, `addingdata.sql`.

## INSERT

Before we start, be sure you're logged in to psql:

```bash
psql -d ham_shack -h localhost -U radiodev
```

The basic behavior of the INSERT statement is pretty common across most data platforms. You define the table you're going to add data to. You then supply a list of columns in that table. Finally, you supply values for those columns. Here's an example for the `gear.antenna` table:

```sql
INSERT INTO gear.antenna 
(antenna_name)
VALUES
('Rubber duck');
```

This follows exactly what we described above. The one thing to point out here is that we didn't include the `antenna_id` column. That's because that column is set as an `IDENTITY` column. By default it will create it's own values, so no need to add it to the column list. If you wanted to override the behavior of `IDENTITY` you can simply supply it. However, be sure that you're not violating the primary key, or you'll get an error. Don't run this script:

```sql
INSERT INTO gear.antenna 
(antenna_id,antenna_name)
VALUES
(2,'Signal Stick');
```

NOTE: While this will work, it won't reset the values on the `IDENTITY` column. You'll get an error at the next `INSERT`. You either only, ever, add data manually to an `IDENTITY` column that is less than the current value of the `SEQUENCE` (the underlying architecture of the `IDENTITY` behavior), or, you'll have to manually update the latest value for the `SEQUENCE`

You don't have to supply the column names. You can leave them off the `INSERT` statement entirely:

```sql
INSERT INTO gear.antenna 
VALUES
(DEFAULT, 'Signal Stick');
```

In order to skip the column list, you must have exactly the number of columns, in the right order, with the right data types, in your `VALUES` list. Otherwise, you'll get an error. Since we don't want to mess up the IDENTITY value, we have to use the `DEFAULT` keyword. That will then cause Postgres to supply the value. For a very small table like `gear.antenna`, which by default only needs a single column, this is fine. However, it's likely going to cause issues on a larger table and isn't a good practice.

You can also add more than one value:

```sql
INSERT INTO gear.antenna 
(antenna_name)
VALUES
('ZBM2 All Weather Whip'),
('Maximus'),
('771');
```

That will add three rows to the table. Speaking of rows, in the PostgreSQL documentation, you'll see both tuple and row used to describe rows. Tuple is a much more academic term, but know that they basically mean the same thing.

## Filling Out the Rest of the Data

Let's exit interactive psql for the moment:

```sql
\q
```

Now, we'll go ahead and load data into the rest of the tables by running the `addingdata.sql` script mentioned earlier. First, we have to copy it to the container volume. As we did in Lesson 5, use the File app in Linxu, File Explorer in Windows, or issue a command line to copy the file. Once done, let's execute it through psql:

```bash
psql -d postgres -h localhost -U postgres -f "/var/lib/postgresql/bu/addingdata.sql"
```

Once that completes, you'll have a little bit of data in every table. One point from the script. The final way you can `INSERT` data is to combine it with our next lesson, a `SELECT`. The following query will run with the script, so no need to execute it. It shows how an `INSERT` and a `SELECT` can be combined:

```sql
INSERT INTO gear.radio_antenna
(radio_id, antenna_id)
SELECT r.radio_id, a.antenna_id
FROM gear.radio r
CROSS JOIN gear.antenna a;
```

Since there is no `WHERE` clause and it's doing a `CROSS JOIN`, then every antenna is combined with every radio. 

Let's move on to Lesson 10. Querying PostgreSQL.
