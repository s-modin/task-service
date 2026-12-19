# Project skeleton, environment and DB schema
labels: type:feature,area:infra,area:db

## Goal
An empty but runnable service and a local environment that everything else is built on.

## Tasks
- [ ] Maven project via start.spring.io: Java 21, **Spring Boot 4.2** (the 3.5 line has been out of OSS support since 2026-06-30). Dependencies: Spring Web, Spring Data JPA, Spring for Apache Kafka, Validation, Actuator, PostgreSQL Driver, Flyway Migration, Testcontainers, Lombok, plus springdoc-openapi 3.x added manually
- [ ] Short note in an ADR or the README: why 4.2 and not 3.x as in the spec (Jackson 3, modular starters, Testcontainers 2)
- [ ] Packages: `domain`, `dto`, `repository`, `service`, `worker`, `kafka`, `web`, `config`, `metrics`
- [ ] Migration `V1__create_tasks.sql`: `event_id UNIQUE`, status with CHECK, progress, result, execution_id, created/started/finished_at, version, index for selecting NEW
- [ ] `Task` entity, `ddl-auto: validate`, `open-in-view: false`
- [ ] `docker-compose.yml`: PostgreSQL, Kafka (KRaft), creation of `tasks` and `tasks.DLT` topics, Kafka UI, the service
- [ ] Dockerfile (multi-stage, non-root)
- [ ] Basic integration test: context starts on Testcontainers, migration is applied

## Acceptance criteria
- [ ] `docker compose up --build -d` starts everything; `/actuator/health` = UP
- [ ] `mvn verify` is green locally and in CI
- [ ] README explains how to run it

## Questions
- Why does Flyway create the schema while Hibernate only validates it?
- Why doesn't `depends_on` without `service_healthy` wait for the DB to be ready?
- Why does Kafka need two advertised listeners (`kafka:29092` and `localhost:9092`)?

<details>
<summary>По-русски: Каркас проекта, окружение и схема БД</summary>

## Цель
Пустой, но запускаемый сервис и локальное окружение, на котором дальше строится все остальное.

## Что сделать
- [ ] Maven-проект через start.spring.io: Java 21, **Spring Boot 4.2** (ветка 3.5 вне OSS-поддержки с 30.06.2026). Зависимости: Spring Web, Spring Data JPA, Spring for Apache Kafka, Validation, Actuator, PostgreSQL Driver, Flyway Migration, Testcontainers, Lombok + springdoc-openapi 3.x вручную
- [ ] Короткая заметка в ADR или README: почему 4.2, а не 3.x, как в ТЗ (Jackson 3, модульные стартеры, Testcontainers 2)
- [ ] Пакеты: `domain`, `dto`, `repository`, `service`, `worker`, `kafka`, `web`, `config`, `metrics`
- [ ] Миграция `V1__create_tasks.sql`: `event_id UNIQUE`, статус с CHECK, progress, result, execution_id, created/started/finished_at, version, индекс под выборку NEW
- [ ] Сущность `Task`, `ddl-auto: validate`, `open-in-view: false`
- [ ] `docker-compose.yml`: PostgreSQL, Kafka (KRaft), создание топиков `tasks` и `tasks.DLT`, Kafka UI, сервис
- [ ] Dockerfile (multi-stage, не root)
- [ ] Базовый интеграционный тест: контекст поднимается на Testcontainers, миграция применяется

## Критерии готовности
- [ ] `docker compose up --build -d` поднимает все; `/actuator/health` = UP
- [ ] `mvn verify` зеленый локально и в CI
- [ ] В README — как запустить

## Вопросы
- Почему структуру создает Flyway, а Hibernate только валидирует?
- Почему `depends_on` без `service_healthy` не дожидается готовности БД?
- Зачем Kafka два advertised listener (`kafka:29092` и `localhost:9092`)?

</details>
