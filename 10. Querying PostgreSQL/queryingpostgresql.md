# Retrieving Data From PostgreSQL

Now that there is data in the tables, we can proceed to query that data. We'll walk through several different queries, showing a few of the distinctions in how PostgreSQL queries operate. Obviously, this is not going to be a complete lesson on querying Postgres, but just an introduction to the fundamentals.

Before we start querying, be sure you're logged in to `psql` as the role `radiodev`

```bash
psql -d ham_shack -h localhost -U radiodev
```

## SELECT

Postgres has fairly strict adherence to the ANSI SQL standard. That standard includes the use of SELECT to retrieve data. The most simple possible query is this:

```sql
SELECT * FROM radio;
```

The `*` retrieves all columns. You have to define the tables you are accessing through the FROM clause of the query. However, this is actually a poor way to write queries. First, and most importantly, I didn't define the schema. It happens that the `search_path` we defined back in Lesson 7 put the `gear` schema first, so the correct table is found. Next, the use of `*` is considered a bad practice because you're not controlling specifically which columns you're interested in, and the order of those columns. A better way to write the same query would be this:

```sql
SELECT
	radio_id,
	radio_name,
	brand
FROM
	gear.radio;
```

An important point, a lot of white space, tabs, carriage returns, spaces, are ignored by the query engine in PostgreSQL. To make the code easier to read, I format it with the carriage returns, etc.. You don't have to. You could write the query as one long line and it would work the same:

```sql
SELECT radio_id,radio_name,brand FROM gear.radio;
```

It's just more difficult to read is all.

The output, from any of the three queries defined so far, looks like this:

```text
 radio_id | radio_name |       brand       
----------+------------+-------------------
        1 | Maverick   | BridgeCom Systems
        2 | DM32-UV    | Baofeng
        3 | FT3D       | Yaesu
(3 rows)
```

Another important point is to filter data through the use of the WHERE clause.

## WHERE

If we wanted to only retrieve information about the 'Maverick' radio, we could do this to our query:

```sql
SELECT
	brand
FROM
	gear.radio
WHERE
	radio_id = 1;
```

This results in a much reduced result set:

```text
       brand       
-------------------
 BridgeCom Systems
```

The WHERE clause supports logical operators as well. We could supply an `OR` in the `WHERE` clause like this:

```sql
SELECT
	last_name
FROM
	people.operator
WHERE
	first_name = 'Grant'
	OR first_name = 'Howard';
```

Resulting in:

```text
 last_name 
-----------
 Fritchey
 Hawkins
```

You'll notice that unlike the integer value of `1` up above, for the strings, we've used a single quote around the string. This is how Postgres separates this from another object or function name. The other logical operators are `AND` and `NOT`. With these you can make more and more complex queries. However, before we keep going on that, let's add more tables to our queries through the JOIN operator.

## JOIN

PostgreSQL is an object relational data store. A relational storage engine lives on the relationships between tables. We've already defined those relationships when we created foreign keys. To put tables together, we use the JOIN operator. In addition to this, so that the optimizer knows which table we're pulling columns from, we need to define the owners. So a query to retrieve radio and antenna names might look like this:

```sql
SELECT
	radio.radio_name,
	antenna.antenna_name
FROM
	gear.radio
JOIN gear.radio_antenna
ON
	radio.radio_id = radio_antenna.radio_id
JOIN gear.antenna
ON
	radio_antenna.antenna_id = antenna.antenna_id
WHERE
	radio.radio_id = 1;
```

Several points to take from this. We're supplying the table name for each column now. This has to happen because you'll notice, two tables contain a column `radio_id`, `radio` and `radio_antenna`, and two tables contain a `antenna_id` column, `antenna` and `radio_antenna`. We've added two more words to the query language, `JOIN` and `ON`. `JOIN` defaults to `INNER JOIN`. The `INNER` is syntactic sugar and not really needed. Postgres supports `LEFT` and `RIGHT` joins as well. You can simply use `LEFT JOIN` instead of the more traditional `LEFT OUTER JOIN`, again, eliminating syntactic sugar. A `LEFT` or `RIGHT` join will return NULL values on non-matching rows.  `JOIN` is how you tell which tables you're going to add to the query. Then, `ON` is used to define the criteria for joining between the tables. In our case, we used the primary key from one table to join to the foreign key in the other.

To my eye, that query is somewhat hard to read due to all the table names. This isn't unusual. PostgreSQL supports the use of aliases. If I wanted to see my radio contacts, we would query it like this:

```sql
SELECT
	ol.callsign,
	ol.first_name,
	c.contact_date,
	c.freq_mhz,
	r.radio_name
FROM
	people.operator o
JOIN people.contact c 
ON
	o.operator_id = c.call_operator_id
JOIN people.operator ol 
ON
	c.logged_operator_id = ol.operator_id
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
WHERE
	o.callsign = 'KC1KCE';
```

This query then puts it all together. We're still appropriately using both the schema and object ownership. However, by defining aliases, `people.operator o`, we can use a much shorter object "owner". Here again, PostgreSQL doesn't need to use the full syntax for alises, `people.operator AS o`. We've also crossed between schemas, referencing both `gear` and `people`.

The results should look something like this:

```text
 callsign | first_name |    contact_date     |  freq_mhz  | radio_name 
----------+------------+---------------------+------------+------------
 GG7WXYZ  | Reginald   | 2026-07-02 13:33:00 | 146.500000 | Maverick
 DD8AAAAB | Horst      | 2026-07-02 13:35:00 | 146.500000 | Maverick
 VK39AA   | GDay       | 2026-07-02 13:38:00 | 146.500000 | Maverick
 K5ABCD   | Howard     | 2026-07-02 13:39:00 | 146.500000 | Maverick
```

Let's add one more bit of syntax to our querying, placing the data in order.

## ORDER BY

It's extremely common to want to control the order of data. Within PostgreSQL, the order is never determined unless you specify it. The exact same query run on different days could return the data in different order, depending on how it's stored. So syntax to determine the order is vital. If I wanted to see frequencies in the `people.contact` table, we could put them in order:

```sql
SELECT
	c.freq_mhz,
	r.radio_name
FROM
	people.contact c
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
ORDER BY
	c.freq_mhz;
```

`ORDER BY` will by default place things in ascending order:

```text
  freq_mhz  | radio_name 
------------+------------
 146.500000 | Maverick
 146.500000 | Maverick
 146.500000 | Maverick
 146.500000 | Maverick
 147.500000 | DM32-UV
 147.500000 | DM32-UV
 147.500000 | DM32-UV
 147.500000 | DM32-UV
 446.000000 | FT3D
 462.375000 | Maverick
```

You can control the order. Not only that, but you can control the number rows returned:

```sql
SELECT
	c.freq_mhz,
	r.radio_name
FROM
	people.contact c
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
ORDER BY
	c.freq_mhz DESC
LIMIT 5;
```

I added `DESC` after the column to tell it that it should go in descending order. Then, with `LIMIT 5`, I ensured that only five rows are returned:

```text
  freq_mhz  | radio_name 
------------+------------
 462.375000 | Maverick
 446.000000 | FT3D
 147.500000 | DM32-UV
 147.500000 | DM32-UV
 147.500000 | DM32-UV
```

You can use `LIMIT` without an `ORDER BY`, but, again, you won't be able to guarantee which five (or however many) rows you'll see.

There's so much more to cover in querying PostgreSQL, but we simply don't have time to touch on it all. We should cover one final lesson on data manipulation so you can change and remove data from your databases.