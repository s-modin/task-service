# Task Service

[English](README.md) · **Русский**

Распределенный сервис асинхронного выполнения задач: регистрация из Kafka, хранение и очередь в PostgreSQL,
выполнение пулом воркеров на нескольких инстансах, состояние через REST API.

> **Статус:** в разработке. План работ — [milestone «Part 1»](../../milestone/1), правила — [docs/workflow.ru.md](docs/workflow.ru.md).

**Стек:** Java 21, Spring Boot 4.2, Spring Data JPA, Spring Kafka, PostgreSQL, Flyway, Docker Compose,
Testcontainers, OpenAPI, Micrometer.

## Запуск

Нужен Docker с Compose. Для тестов и запуска вне Docker нужен еще JDK 21.

```bash
docker compose up --build -d                  # запустить все
curl http://localhost:8080/actuator/health    # в ответе должно быть "status":"UP"
```

| Что | Адрес |
|---|---|
| Сервис | http://localhost:8080 |
| Swagger UI | http://localhost:8080/swagger-ui.html |
| Kafka UI | http://localhost:8090 |
| PostgreSQL | `localhost:5432`; база, пользователь и пароль: `tasks` |
| Kafka | `localhost:9092` с хоста, `kafka:29092` из контейнеров |

`docker compose down` останавливает все и сохраняет данные; `docker compose down -v` удаляет и данные.

**Сервис вне Docker**, например для отладки:

```bash
docker compose stop app                       # освободить порт 8080, если сервис запущен в Docker
docker compose up -d postgres kafka-init kafka-ui
./mvnw spring-boot:run
```

**Тесты** сами поднимают PostgreSQL и Kafka через Testcontainers, нужен только запущенный Docker:

```bash
./mvnw verify
```

## План

| # | Этап | Статус |
|---|---|---|
| 1 | Каркас проекта, окружение, схема БД | ✅ |
| 2 | Регистрация задач из Kafka и защита от дублей | ⏳ |
| 3 | Конкурентный захват задач | ⏳ |
| 4 | Пул воркеров, прогресс и результат | ⏳ |
| 5 | REST API и обработка ошибок | ⏳ |
| 6 | Восстановление после сбоев и повторы | ⏳ |
| 7 | Пул соединений, метрики, health checks | ⏳ |
| 8 | Нагрузка, несколько инстансов, документация | ⏳ |

## Архитектурные решения

Крупные решения записаны в [docs/adr](docs/adr).

### Почему Spring Boot 4.2, а не 3.x

В ТЗ указан Spring Boot 3.x, но открытая поддержка его последней ветки, 3.5, закончилась 30.06.2026.
Новый проект на ней не получал бы бесплатных исправлений безопасности. Версия 4.2 поддерживается до конца 2027 года.

Чем проект отличается от проекта на 3.x:

- **Jackson 3:** основные классы переехали из `com.fasterxml.jackson` в `tools.jackson`; аннотации остались в старом пакете.
- **Модульные стартеры:** у каждой технологии свой стартер. Например, для Flyway нужен `spring-boot-starter-flyway`;
  один `flyway-core` автоконфигурацию не включает.
- **Testcontainers 2:** модули теперь называются `testcontainers-postgresql` и `testcontainers-kafka`, а классы
  контейнеров лежат в новых пакетах.
