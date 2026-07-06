## connect to psql
psql -d ham_shack -h localhost -U radiodev

## execute the SQL script to add data to the tables
psql -d postgres -h localhost -U postgres -f "/var/lib/postgresql/bu/addingdata.sql"
