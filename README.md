# Task Service

**English** · [Русский](README.ru.md)

A distributed asynchronous task execution service: tasks are registered from Kafka, stored and queued in
PostgreSQL, executed by a worker pool across multiple instances, and their state is exposed via a REST API.

> **Status:** in progress. Work plan — [milestone "Part 1"](../../milestone/1), workflow rules —
> [docs/workflow.md](docs/workflow.md).

**Stack:** Java 21, Spring Boot 4.2, Spring Data JPA, Spring Kafka, PostgreSQL, Flyway, Docker Compose,
Testcontainers, OpenAPI, Micrometer.

## Plan

| # | Stage | Status |
|---|---|---|
| 1 | Project skeleton, environment, DB schema | ⏳ |
| 2 | Task registration from Kafka and duplicate protection | ⏳ |
| 3 | Concurrent task claiming | ⏳ |
| 4 | Worker pool, progress and result | ⏳ |
| 5 | REST API and error handling | ⏳ |
| 6 | Failure recovery and retries | ⏳ |
| 7 | Connection pool, metrics, health checks | ⏳ |
| 8 | Load, multiple instances, documentation | ⏳ |

## Architecture decisions

See [docs/adr](docs/adr).
