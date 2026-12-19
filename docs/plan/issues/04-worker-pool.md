# Worker pool, progress and result
labels: type:feature,area:worker

## Goal
Execute tasks with a bounded pool and persist progress and the result in short transactions.

## Tasks
- [ ] Fixed-size `ThreadPoolExecutor` (`worker.pool-size`) with `SynchronousQueue` — no local queue needed, the queue lives in the DB
- [ ] A free worker keeps claiming tasks one after another until the queue is empty
- [ ] Work: `Thread.sleep(duration)` in steps; persist progress after each step
- [ ] Final state: COMPLETED / FAILED via a conditional UPDATE `WHERE id = ? AND execution_id = ? AND status = 'IN_PROGRESS'`
- [ ] Execution error ≠ state persistence error — separate handling branches
- [ ] Graceful shutdown: stop handing out tasks, wait for running ones, handle `InterruptedException`

## Acceptance criteria
- [ ] Unit tests for error classification and restoring the interrupt flag
- [ ] Integration test: the result of a stale attempt is rejected (0 rows)
- [ ] No open transaction or borrowed connection during `sleep` (verify with Hikari metrics)

## Questions
- Why does maxPoolSize have no effect with `newFixedThreadPool`?
- How to size the pool when a task is almost entirely sleep?
- What happens on SIGKILL, when `@PreDestroy` never runs?

<details>
<summary>По-русски: Пул воркеров, прогресс и результат</summary>

## Цель
Выполнять задачи ограниченным пулом, сохранять прогресс и результат короткими транзакциями.

## Что сделать
- [ ] `ThreadPoolExecutor` фиксированного размера (`worker.pool-size`), `SynchronousQueue` — локальная очередь не нужна, очередь в БД
- [ ] Свободный воркер сам забирает задачи одну за другой, пока очередь не пуста
- [ ] Работа: `Thread.sleep(duration)` шагами; после шага — сохранить прогресс
- [ ] Финал: COMPLETED / FAILED условным UPDATE `WHERE id = ? AND execution_id = ? AND status = 'IN_PROGRESS'`
- [ ] Ошибка выполнения ≠ ошибка сохранения состояния — разные ветки обработки
- [ ] Корректное завершение: прекратить выдачу, дождаться задач, обработать `InterruptedException`

## Критерии готовности
- [ ] Модульные тесты классификации ошибок и восстановления флага прерывания
- [ ] Интеграционный тест: результат старой попытки отклоняется (0 строк)
- [ ] Во время `sleep` нет открытой транзакции и занятого соединения (проверить метриками Hikari)

## Вопросы
- Почему у `newFixedThreadPool` maxPoolSize не дает эффекта?
- Как выбрать размер пула, если задача почти целиком sleep?
- Что будет при SIGKILL, когда `@PreDestroy` не выполнится?

</details>
