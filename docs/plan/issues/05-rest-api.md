# REST API and error handling
labels: type:feature,area:api

## Goal
Clients get task state; errors come back with correct HTTP statuses.

## Tasks
- [ ] `GET /api/tasks/{id}` and `GET /api/tasks/by-event/{eventId}` → `TaskResponseDTO` (not the entity)
- [ ] Parameter validation (`@Positive`, UUID)
- [ ] `@RestControllerAdvice`: 400 / 404 / 503 (DB unavailable) / 500, `{code, message}` format, no stack traces or SQL; standard 405/415 are not turned into 500
- [ ] OpenAPI annotations, Swagger UI

## Acceptance criteria
- [ ] Integration tests for every status and the error format
- [ ] A FAILED task is returned with 200

## Questions
- Why is a FAILED task a 200 and not a 500?
- How does the producer learn the internal id if the task is not registered yet?

<details>
<summary>По-русски: REST API и обработка ошибок</summary>

## Цель
Клиент получает состояние задачи; ошибки возвращаются с правильными HTTP-статусами.

## Что сделать
- [ ] `GET /api/tasks/{id}` и `GET /api/tasks/by-event/{eventId}` → `TaskResponseDTO` (не сущность)
- [ ] Валидация параметров (`@Positive`, UUID)
- [ ] `@RestControllerAdvice`: 400 / 404 / 503 (БД недоступна) / 500, формат `{code, message}`, без stack trace и SQL; стандартные 405/415 не превращаются в 500
- [ ] OpenAPI-аннотации, Swagger UI

## Критерии готовности
- [ ] Интеграционные тесты на все статусы и формат ошибки
- [ ] FAILED-задача возвращается с 200

## Вопросы
- Почему FAILED-задача — это 200, а не 500?
- Как отправитель узнает внутренний id, если задача еще не зарегистрирована?

</details>
