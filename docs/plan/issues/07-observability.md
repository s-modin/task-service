# Connection pool, metrics and health checks
labels: type:feature,area:observability

## Goal
Metrics show whether the service keeps up and where it stops coping.

## Tasks
- [ ] Hikari settings and a connection budget calculation for N instances (in README)
- [ ] Metrics: queue size (ready / delayed / in progress), age of the oldest ready task, active workers / capacity, outcomes (completed / failed / retry / lease_lost), recovered tasks, persistence errors, execution time
- [ ] Queue values come from a cached scheduled query, not a DB query on every scrape
- [ ] MDC in logs: taskId, eventId, executionId (not Prometheus labels!)
- [ ] Liveness without the DB, readiness with the DB

## Acceptance criteria
- [ ] `/actuator/prometheus` exposes all metrics
- [ ] README has a "metric → alert" table

## Questions
- Why don't active threads show that the queue is drained on time?
- Why must a UUID never be a Prometheus label?

<details>
<summary>По-русски: Пул соединений, метрики и health checks</summary>

## Цель
По метрикам видно, успевает ли сервис и где он перестал справляться.

## Что сделать
- [ ] Настройки Hikari и расчет бюджета соединений на N инстансов (в README)
- [ ] Метрики: размер очереди (готовые / отложенные / в работе), возраст самой старой готовой задачи, активные воркеры / емкость, исходы (completed / failed / retry / lease_lost), восстановленные задачи, ошибки сохранения, время выполнения
- [ ] Значения очереди — кешированный запрос по расписанию, а не запрос в БД на каждый scrape
- [ ] MDC в логах: taskId, eventId, executionId (не метки Prometheus!)
- [ ] Liveness без БД, readiness с БД

## Критерии готовности
- [ ] `/actuator/prometheus` отдает все метрики
- [ ] В README — таблица "метрика → алерт"

## Вопросы
- Почему активные потоки не показывают, что очередь разбирается вовремя?
- Почему UUID нельзя делать меткой Prometheus?

</details>
