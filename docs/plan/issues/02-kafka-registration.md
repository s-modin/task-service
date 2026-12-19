# Task registration from Kafka and duplicate protection
labels: type:feature,area:kafka,area:db

## Goal
Accept a task from Kafka and store it as NEW exactly once, even when the message is redelivered.

## Tasks
- [ ] `TaskRequestDTO` (eventId, name, duration in ms) with Bean Validation; explicit `Validator` call in the listener
- [ ] Consumer: `enable.auto.commit=false`, `AckMode.RECORD`, `ErrorHandlingDeserializer` + JSON deserializer with a fixed target type (no `trusted.packages=*`)
- [ ] Registration via `INSERT ... ON CONFLICT (event_id) DO NOTHING`; on a duplicate compare parameters, on mismatch — conflict
- [ ] `DefaultErrorHandler` + `DeadLetterPublishingRecoverer` to `tasks.DLT`; invalid messages are not retried
- [ ] Check that the Kafka key matches eventId

## Acceptance criteria
- [ ] Test: the same event sent twice — one row
- [ ] Test: same eventId with different parameters — goes to DLT
- [ ] Test: malformed JSON — goes to DLT, the partition does not get stuck
- [ ] ADR-0001: which delivery guarantee we provide (at-least-once) and why it is enough

## Questions
- Why doesn't an "exists → save" check protect against duplicates?
- What happens if the DB commit succeeds but the Kafka offset is not committed?
- What to do when the DB is down for a long time: send everything to DLT or pause consumption?

<details>
<summary>По-русски: Регистрация задач из Kafka и защита от дублей</summary>

## Цель
Принять задачу из Kafka, сохранить ее как NEW ровно один раз, даже при повторной доставке.

## Что сделать
- [ ] `TaskRequestDTO` (eventId, name, duration в мс) с Bean Validation; явный вызов `Validator` в обработчике
- [ ] Consumer: `enable.auto.commit=false`, `AckMode.RECORD`, `ErrorHandlingDeserializer` + JSON-десериализатор с заданным типом (без `trusted.packages=*`)
- [ ] Регистрация `INSERT ... ON CONFLICT (event_id) DO NOTHING`; при дубле — сравнить параметры, при расхождении — конфликт
- [ ] `DefaultErrorHandler` + `DeadLetterPublishingRecoverer` в `tasks.DLT`; невалидные сообщения — без повторов
- [ ] Проверка: ключ Kafka совпадает с eventId

## Критерии готовности
- [ ] Тест: одно событие, отправленное дважды, — одна запись
- [ ] Тест: тот же eventId с другими параметрами — в DLT
- [ ] Тест: битый JSON — в DLT, раздел не "застревает"
- [ ] ADR-0001: какую гарантию доставки даем (at-least-once) и почему этого достаточно

## Вопросы
- Почему проверка "exists → save" не защищает от дублей?
- Что будет, если БД закоммитилась, а смещение Kafka не успело зафиксироваться?
- Что делать при долгой недоступности БД: слать все в DLT или остановить прием?

</details>
