# Project contains infos to setup the dev environment for developers

Here you find information how to use docker for your work and how to setup your windows/mac pc and checkout all the repos.

## Docker environment

This projects contains the docker environment that can be used with many applications.

## Stack

- Kafka
- Postgres DB were created at first start. It initializes the Postgres DBs and Read Write/Read Roles for:
  - app_db

  > The DB init scripts you will find in the folder [init-db/*](/init-db/db-init.sql)

---
Development Tools

- Conduktor Platform (a Kafka explorer) [localhost:9080](http://localhost:9080/)

## Run

```bash
docker compose up -d
```

## Stop

```bash
docker compose stop
```

## Remove everything (data will be lost)

```bash
docker compose down -v
```
