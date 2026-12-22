# Ветки OctoFox OS и Crates · 19 декабря 2026

## 22 декабря 2026 · разделение проектов

Основная ветка сохраняет историю. Старые ветки могут содержать прежние игровые файлы. Переносить из них изменения ОС следует с проверкой состава, исключая возврат проекта игры, установщиков и серверной реализации. Ветка обновлений самой ОС остаётся отдельной.

## После уборки

19 декабря 2026. Удалены 11 веток GitHub OctoFox OS и 7 веток GitHub Crates. Все вершины проверены по полному SHA перед удалением и сохранены локально в каждом репозитории под `refs/rollback/branches-20261219/<имя>`. Для восстановления одной ветки после согласования использовать `git push origin refs/rollback/branches-20261219/<имя>:refs/heads/<имя>`. Локальные рабочие ветки, каталоги, медиа, теги и каналы обновления сохранены. Список оставшихся имён и коммиты сверены с сервером после уборки.

- **OctoFox OS · 7** — main, updates, preview/286-home-games, feature/284-desktop-dashboard ([PR №285](https://github.com/EriArk/OctoFox-OS/pull/285)), codex/project-review-20261204, media/alpha-9-discord-reddit, media/desktop-screenshots-2026-12-03.
- **Crates · 2** — main и codex/mini-games-20261204 ([PR №7](https://github.com/EriArk/crates/pull/7)).
- В таблицах ниже приведён исходный срез. Удалены все удалённые ветки с пометкой «Входит в main» или «Входит в preview/286». Обе ветки открытых PR сохранены.

## Снимок перед уборкой

Проверка перед Daily 55 по [origin/main на начало работы](https://github.com/EriArk/OctoFox-OS/tree/0dd6aea9). У OctoFox OS 18 веток GitHub и 35 локальных. Две ветки с одинаковым именем могут указывать на разные коммиты. У Crates девять на GitHub и десять локальных. Теги и служебные ссылки в число веток не входят. Ниже зафиксирован срез до публикации.

## Где есть работа вне main

| Ветка | Результат сравнения | Решение |
| --- | --- | --- |
| [preview/286-home-games](https://github.com/EriArk/OctoFox-OS/tree/e3fb16b8) | 28 коммитов, 283 изменённых пути от общего предка. Пробное слияние конфликтует в CHANGELOG.md, PROJECT_STATUS.md, AppsController.cpp и ProfileOutfits.qml. | Сохранить. В ней уже есть все три коммита №284 и работа с Home, Games, Online, Quick Apps. Сверить актуальные переходы в клан и гардероб в main. Согласовать интеграцию с проверкой профилей, не подменять файлы целиком. |
| [feature/284-desktop-dashboard](https://github.com/EriArk/OctoFox-OS/pull/285) | Открытый PR №285. Три коммита, 50 путей. Конфликт AppsController.cpp. Голова e746a2b2 — предок e3fb16b8. | Не сливать дважды. Сначала решить судьбу PR и общего варианта №286. |
| [codex/project-review-20261204](https://github.com/EriArk/OctoFox-OS/tree/30acc309) | 10 коммитов, 19 путей. Документы, PDF и два теста Crates. Конфликты в README.md и двух журналах. | Сверить тесты каталога и запуска с текущей сборкой. Исторические выводы и инструкции установки проверять по действующим ссылкам. Не переносить старые правила AGENTS поверх текущих. |
| Локальная fix/handheld-return-icon | a64a34b4, один отдельный коммит, шесть путей, пробное слияние без текстовых конфликтов. Добавляет SVG, ярлык и установку через session и software. | Сохранить до проверки установки, повторного входа и обновления. В main нет packaging/session/octofox-return.svg. Отдельной задачей оставить причину автоматического входа в KDE. |
| [Crates · codex/mini-games-20261204](https://github.com/EriArk/crates/tree/e235cc36) | 11 коммитов сверх f20f8c1c и 22 в обратную сторону. При пробном слиянии без конфликтов меняются 65 путей. Регистрируются Tower Climber, Territory Wars, Marble Rush, Arrow Arena, Echo Relay, добавляются трассы Micro Rally. | Сохранить. Наличие каталогов игр в main не подтверждает их сборку. Проверить правила, регистрацию, состав пакета, ввод двух игроков и возврат в лобби. Базар зафиксирован [на f20f8c1c](https://github.com/EriArk/Crates/tree/f20f8c1c), совпадает с Crates main в этом срезе. |

## Что хранится отдельно

- [updates](https://github.com/EriArk/OctoFox-OS/tree/bf2dab52) обслуживает подписанный каталог ОС. Локальная codex/alpha8-feed-20261115 входит в историю updates. Отдельные игровые каналы не входят в текущую ветку ОС.
- [media/alpha-9-discord-reddit](https://github.com/EriArk/OctoFox-OS/tree/2e0a3343) — самостоятельная история с 45 путями. [media/desktop-screenshots-2026-12-03](https://github.com/EriArk/OctoFox-OS/tree/427ede15) — 12 путей со снимками. Сохранить существующие адреса публикаций.
- В OctoFox OS восемь удалённых веток целиком входят в main. Ещё три резервные точки №286 входят в preview/286-home-games. Их разница с main пересекается, числа коммитов складывать нельзя. В Crates семь удалённых веток помимо main целиком входят в main.
- Из 35 локальных веток OctoFox OS 27 входят в исходный origin/main, включая старую локальную main. Её рабочий каталог указывает на 8203cd58 и отстаёт на 464 коммита до подготовки Daily 55. Из шести изменений в отслеживаемых файлах три исчезают при игнорировании CR в конце строк. Три документа с правками требуют отдельной сверки. Работа релиза велась от актуальной origin/main в отдельном рабочем каталоге.
- Из 35 зарегистрированных рабочих каталогов OctoFox OS 33 доступны, 12 показывают отличия отслеживаемых файлов. У двух недоступных остались пути Windows. Проверка не включает новые неотслеживаемые файлы. Не очищать рабочие каталоги по одному лишь признаку слияния ветки.

## Как повторить сверку

Получить имена и SHA через `git ls-remote --heads origin`, локальные через `git for-each-ref refs/heads`. Для каждого конца сравнить достижимость через `git merge-base --is-ancestor`, расхождение через `git rev-list --left-right --count`. Для отдельных линий с общим предком проверить `git merge-tree --write-tree` без изменения рабочего дерева. Отсутствие конфликтов не подтверждает совместимость поведения. Перед уборкой заново проверить SHA, открытые PR, `git worktree list`, места публикации и точки отката.

## OctoFox-OS · полный список на начало работы

| Имя | GitHub | Локально | Состояние |
| --- | --- | --- | --- |
| `backup/286-before-desktop-actions-cc38d022` | cc38d022 | cc38d022 | Входит в preview/286 |
| `backup/286-before-games-chats-bazaar-f7d63b5b` | f7d63b5b | f7d63b5b | Входит в preview/286 |
| `backup/286-before-online-audit-a3392c2b` | a3392c2b | a3392c2b | Входит в preview/286 |
| `backup/before-avatar-behavior-de102ef1` | de102ef1 | de102ef1 | Входит в main |
| `backup/before-rig-272ca424` | 272ca424 | 272ca424 | Входит в main |
| `backup/before-ship-locomotion-2efbcaae` | 2efbcaae | 2efbcaae | Входит в main |
| `backup/before-shoulders-78028416` | 78028416 | 78028416 | Входит в main |
| `backup/before-terrain-852a3c20` | 852a3c20 | 852a3c20 | Входит в main |
| `codex/abyssme-directory-rollout` | — | 8ff034a7 | Входит в main |
| `codex/account-server-20261115` | — | 85d3f43c | Входит в main |
| `codex/alpha8-feed-20261115` | — | cc8a1a18 | Входит в updates |
| `codex/alpha8-overview-20261115` | — | ae499535 | Входит в main |
| `codex/avatar-approved-20261026` | — | e02a19c4 | Входит в main |
| `codex/avatar-eyelid-fit-20261120` | — | 9f989727 | Входит в main |
| `codex/backend-foundation` | — | 1e6cc6ca | Входит в main |
| `codex/bazaar-entry-device-20261114` | — | 990309ca | Входит в main |
| `codex/bazaar-festival-20261121` | — | 2a83c9a7 | Входит в main |
| `codex/combined-handheld-20261026` | — | c0ba3834 | Входит в main |
| `codex/crates-device-update` | — | f8244d75 | Входит в main |
| `codex/first-run-installer-ota` | — | ba04c44a | Входит в main |
| `codex/game-preparation-20261102` | — | 9c8b2221 | Входит в main |
| `codex/home-pet-20261102` | — | e6c1c619 | Входит в main |
| `codex/project-review-20261204` | 30acc309 | — | Отдельная работа |
| `codex/release-alpha-20261111` | — | 0cddf297 | Входит в main |
| `codex/sdk-group-records` | — | 59755fc1 | Входит в main |
| `codex/ship-home-20261114` | — | 4fd143f3 | Входит в main |
| `codex/ship-studio-20261120` | — | 00ca2759 | Входит в main |
| `feature/284-desktop-dashboard` | e746a2b2 | e746a2b2 | PR №285, входит в preview/286 |
| `feature/291-port-letters` | 5220737a | — | Входит в main |
| `feature/desktop-session-281` | — | df3fbf0f | Входит в main |
| `feature/egregore-deep-beacons` | baed5351 | — | Входит в main |
| `feature/workshop-sets` | — | f56f6377 | Входит в main |
| `fix/handheld-return-icon` | — | a64a34b4 | Отдельная работа |
| `fix/ship-transit-and-wardrobe` | — | 8c0cfdf3 | Входит в main |
| `main` | 0dd6aea9 | 8203cd58 | База сравнения |
| `media/alpha-9-discord-reddit` | 2e0a3343 | 2e0a3343 | Медиа |
| `media/desktop-screenshots-2026-12-03` | 427ede15 | — | Медиа |
| `preview/286-home-games` | e3fb16b8 | e3fb16b8 | Отдельная работа |
| `preview/ship-locomotion` | 78028416 | 31f4b594 | Входит в main |
| `updates` | bf2dab52 | — | Каталог ОС |

## crates · полный список на начало работы

| Имя | GitHub | Локально | Состояние |
| --- | --- | --- | --- |
| `codex/bazaar-world-20261114` | ca13d977 | ca13d977 | Входит в main |
| `codex/golf-backend` | 54ed7ff7 | 54ed7ff7 | Входит в main |
| `codex/golf-coastal-art` | 0e4f42ce | 0e4f42ce | Входит в main |
| `codex/handheld-arcade-repair` | — | 5926385f | Входит в main |
| `codex/home-companion-20261102` | fea662d5 | fea662d5 | Входит в main |
| `codex/micro-rally` | 497bd2bb | 497bd2bb | Входит в main |
| `codex/mini-games-20261204` | e235cc36 | — | Отдельная работа |
| `codex/rally-stage-art` | f7909e00 | f7909e00 | Входит в main |
| `codex/useful-crates` | — | d88a855a | Входит в main |
| `fix/odin-shop-interiors` | 763adb65 | 763adb65 | Входит в main |
| `main` | f20f8c1c | d4f4d637 | База сравнения |
