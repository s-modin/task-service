# Task Service

**English** · [Русский](README.ru.md)

A distributed asynchronous task execution service: tasks are registered from Kafka, stored and queued in
PostgreSQL, executed by a worker pool across multiple instances, and their state is exposed via a REST API.

> **Status:** in progress. Work plan — [milestone "Part 1"](../../milestone/1), workflow rules —
> [docs/workflow.md](docs/workflow.md).

**Stack:** Java 21, Spring Boot 4.2, Spring Data JPA, Spring Kafka, PostgreSQL, Flyway, Docker Compose,
Testcontainers, OpenAPI, Micrometer.

## Running

You need Docker with Compose. For tests and for running outside Docker, you also need JDK 21.

```bash
docker compose up --build -d                  # start everything
curl http://localhost:8080/actuator/health    # expect "status":"UP"
```

| What | Address |
|---|---|
| Service | http://localhost:8080 |
| Swagger UI | http://localhost:8080/swagger-ui.html |
| Kafka UI | http://localhost:8090 |
| PostgreSQL | `localhost:5432`; database, user and password: `tasks` |
| Kafka | `localhost:9092` from the host, `kafka:29092` from containers |

`docker compose down` stops everything and keeps the data; `docker compose down -v` also deletes the data.

**Service outside Docker**, for example to debug it:

```bash
docker compose stop app                       # free port 8080 if the service runs in Docker
docker compose up -d postgres kafka-init kafka-ui
./mvnw spring-boot:run
```

**Tests** start their own PostgreSQL and Kafka through Testcontainers, so only Docker has to be running:

```bash
./mvnw verify
```

## Plan

| # | Stage | Status |
|---|---|---|
| 1 | Project skeleton, environment, DB schema | ✅ |
| 2 | Task registration from Kafka and duplicate protection | ⏳ |
| 3 | Concurrent task claiming | ⏳ |
| 4 | Worker pool, progress and result | ⏳ |
| 5 | REST API and error handling | ⏳ |
| 6 | Failure recovery and retries | ⏳ |
| 7 | Connection pool, metrics, health checks | ⏳ |
| 8 | Load, multiple instances, documentation | ⏳ |

## Architecture decisions

Larger decisions are recorded in [docs/adr](docs/adr).

### Why Spring Boot 4.2 and not 3.x

The specification asks for Spring Boot 3.x, but open-source support for its last line, 3.5, ended on 2026-06-30.
A new project on it would get no free security fixes. Version 4.2 is supported until the end of 2027.

What differs from 3.x in this project:

- **Jackson 3:** the main classes moved from `com.fasterxml.jackson` to `tools.jackson`; the annotations stayed in the old package.
- **Modular starters:** each technology has its own starter. Flyway, for example, needs `spring-boot-starter-flyway`;
  `flyway-core` alone does not enable auto-configuration.
- **Testcontainers 2:** modules are now named `testcontainers-postgresql` and `testcontainers-kafka`, and the
  container classes are in new packages.
