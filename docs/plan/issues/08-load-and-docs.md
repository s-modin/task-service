# Load, multiple instances and documentation
labels: type:test,type:docs

## Goal
Prove the behavior under load and failures, and polish the project for review.

## Tasks
- [ ] `docker compose up -d --scale app=3`; load generator (producer script or k6) — thousands of short and long tasks
- [ ] Experiments: kill an instance, stop PostgreSQL, resend a message, send malformed JSON, set the lease shorter than the progress step
- [ ] Experiment results in README (expected / observed / logs or charts)
- [ ] README: architecture (diagram), task lifecycle, guarantees per stage, scaling and its limits, monitoring, how to run
- [ ] Answers to the questions from all issues — in README or ADRs

## Acceptance criteria
- [ ] Someone who has never seen the project runs it from the README in 5 minutes
- [ ] All ADRs are "accepted"
- [ ] Repository link sent for review

<details>
<summary>По-русски: Нагрузка, несколько инстансов и документация</summary>

## Цель
Доказать поведение под нагрузкой и при сбоях и оформить проект для ревью.

## Что сделать
- [ ] `docker compose up -d --scale app=3`; генератор нагрузки (скрипт-продюсер или k6) — тысячи коротких и длинных задач
- [ ] Эксперименты: kill инстанса, остановка PostgreSQL, повторная отправка, битый JSON, lease меньше шага прогресса
- [ ] Результаты экспериментов в README (что ожидали / что увидели / логи или графики)
- [ ] README: архитектура (схема), жизненный цикл задачи, гарантии по этапам, масштабирование и его пределы, мониторинг, запуск
- [ ] Ответы на вопросы из всех issue — в README или ADR

## Критерии готовности
- [ ] Человек, не видевший проект, запускает его по README за 5 минут
- [ ] Все ADR в статусе "принято"
- [ ] Ссылка на репозиторий отправлена на ревью

</details>
