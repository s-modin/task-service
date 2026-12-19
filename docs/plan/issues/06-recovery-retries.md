# Failure recovery and retries
labels: type:feature,area:worker,area:db

## Goal
Tasks of crashed instances return to work; retries are bounded and delayed; a stale attempt cannot corrupt anything.

## Tasks
- [ ] New migration `V2`: `attempts`, `max_attempts`, `lease_until`, `next_retry_at`, `last_error` (do not edit V1!)
- [ ] `attempts` is incremented on claim; only tasks whose `next_retry_at` has passed are handed out
- [ ] Heartbeat: extend the lease together with progress, conditional on the owner; 0 rows → the worker abandons the task
- [ ] Scheduled recovery on all instances: expired lease → NEW with backoff or FAILED; `SKIP LOCKED`, in batches
- [ ] Transient errors → delayed retry with exponential backoff and jitter; permanent errors → FAILED
- [ ] Time comes from the DB (`CURRENT_TIMESTAMP`), not from instances
- [ ] Manual retry of FAILED tasks (admin endpoint)

## Acceptance criteria
- [ ] Test: crash after the claim commit → recovery → new attempt; the old attempt cannot write its result
- [ ] Test: a live heartbeat protects the task from recovery
- [ ] Test: crashes consume attempts and end in FAILED
- [ ] Manual check: `docker kill` an instance in the middle of a task — another instance finishes it (log in README)
- [ ] ADR-0003: lease + heartbeat instead of `started_at < now() - interval`

## Questions
- Why doesn't `@Retryable` help when the process crashes?
- Why is the attempt counter incremented on claim and not in a catch block?
- Is `executionId` enough for external side effects (fencing token, idempotency key)?

<details>
<summary>По-русски: Восстановление после сбоев и повторы</summary>

## Цель
Задачи упавших инстансов возвращаются в работу; повторы ограничены и отложены; старая попытка ничего не портит.

## Что сделать
- [ ] Новая миграция `V2`: `attempts`, `max_attempts`, `lease_until`, `next_retry_at`, `last_error` (V1 не редактировать!)
- [ ] `attempts` увеличивается при захвате; выдаются только задачи с наступившим `next_retry_at`
- [ ] Heartbeat: продление lease вместе с прогрессом, условно по владельцу; 0 строк → воркер бросает работу
- [ ] Восстановление по расписанию на всех инстансах: истекший lease → NEW с backoff или FAILED; `SKIP LOCKED`, пачками
- [ ] Временные ошибки → отложенный повтор с экспонентой и jitter; постоянные → FAILED
- [ ] Время — из БД (`CURRENT_TIMESTAMP`), не с инстансов
- [ ] Ручной повтор FAILED (административный endpoint)

## Критерии готовности
- [ ] Тест: падение после коммита захвата → восстановление → новая попытка; старая не может записать результат
- [ ] Тест: живой heartbeat защищает задачу от восстановления
- [ ] Тест: падения расходуют попытки и заканчиваются FAILED
- [ ] Ручная проверка: `docker kill` инстанса посреди задачи — задачу добирает другой инстанс (лог в README)
- [ ] ADR-0003: lease + heartbeat вместо `started_at < now() - interval`

## Вопросы
- Почему `@Retryable` не помогает при падении процесса?
- Почему счетчик попыток увеличивается при захвате, а не в catch?
- Хватает ли `executionId` для внешних побочных эффектов (fencing token, идемпотентный ключ)?

</details>
