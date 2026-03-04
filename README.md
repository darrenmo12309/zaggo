Everytime a change is made to database schema:

```
docker exec -t zaggo-postgres pg_dump -U darrenmo -s zaggo_core > db/schema.sql
```

and commit changes to github


---

To make database schema locally do:

```
git clone ...
cd zaggo
docker compose up -d
docker exec -i zaggo-postgres \ psql -U darrenmo -d zaggo_core < db/schema.sql
```

--- 

Start database:

```
docker compose up -d
docker exec -it zaggo-postgres psql -U darrenmo -d zaggo_core
```