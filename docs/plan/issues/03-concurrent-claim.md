# Concurrent task claiming
labels: type:feature,area:db,area:worker

## Goal
Several workers on several instances never claim the same task at the same time.

## Tasks
- [ ] **Test first:** 8 threads started simultaneously (via `CountDownLatch`, no sleeps) drain 200 tasks — no duplicates. Make sure it is red on a naive implementation
- [ ] Choose a strategy: `FOR UPDATE SKIP LOCKED` or `@Version` + retry. Implement one, not both
- [ ] Claim in a short transaction: NEW → IN_PROGRESS, new `execution_id`, `started_at`; commit before work starts
- [ ] The worker receives an immutable `TaskRun` snapshot, not a JPA entity

## Acceptance criteria
- [ ] Concurrent claim test is green on a real PostgreSQL
- [ ] Test: a locked row is skipped, not waited on (for SKIP LOCKED)
- [ ] ADR-0002: claim strategy choice with numbers/arguments

## Questions
- Why doesn't `@Transactional` by itself prevent a double claim?
- Why must `executor.submit` not be called inside the claim transaction?
- What does SKIP LOCKED guarantee and what not (ordering, delays)?

<details>
<summary>По-русски: Конкурентный захват задач</summary>

## Цель
Несколько воркеров на нескольких инстансах никогда не забирают одну задачу одновременно.

## Что сделать
- [ ] **Сначала тест:** 8 потоков одновременно (старт через `CountDownLatch`, без sleep) разбирают 200 задач — ни одного дубля. Убедиться, что он красный на наивной реализации
- [ ] Выбрать стратегию: `FOR UPDATE SKIP LOCKED` или `@Version` + retry. Реализовать одну, не обе
- [ ] Захват в короткой транзакции: NEW → IN_PROGRESS, новый `execution_id`, `started_at`; коммит до начала работы
- [ ] Воркеру передается неизменяемый снимок `TaskRun`, а не JPA-сущность

## Критерии готовности
- [ ] Тест конкурентного захвата зеленый на настоящей PostgreSQL
- [ ] Тест: заблокированная строка пропускается, а не ожидается (для SKIP LOCKED)
- [ ] ADR-0002: выбор стратегии захвата с цифрами/аргументами

## Вопросы
- Почему `@Transactional` сам по себе не предотвращает двойной захват?
- Почему нельзя вызывать `executor.submit` внутри транзакции захвата?
- Что гарантирует и чего не гарантирует SKIP LOCKED (порядок, задержки)?

</details>
