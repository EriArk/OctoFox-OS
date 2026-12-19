# Роадмап OctoFox OS

**19 декабря 2026** · [Задачи и конфликтующие требования (294 issue)](ISSUES_RU.md) · [Аудит веток](BRANCHES_RU.md) · [Эгрегор и очередь игровых задач](EGREGORE_ROADMAP_RU.md)

В рабочем плане отделены код в main, выпуск и проверка на устройстве. [Состояние функций](FEATURE_READINESS.md) и записи ниже сохраняют контекст прежних версий. Для текущей очереди используем этот раздел. Текущий выпуск отдельной игры — [Daily 56](evidence/2026-12-19-daily56/README.md). Последняя проверенная здесь линия системы — [Alpha 11 / Software 78](evidence/2026-12-02-alpha11/README.md). Установщик, образ Armada, обновление оболочки, каталог Crates и игровая Daily имеют разные каналы.

В [игровой план](EGREGORE_ROADMAP_RU.md) добавлены №300–302. После Daily 56 отдельно проверять доступность сведений, отображение и выполнение рейса. Указанный в задаче дефект расписаний Linden ещё предстоит воспроизвести.

## В каком порядке продолжать

| Очередь | Уже есть | Следующий законченный результат |
| --- | --- | --- |
| [ ] Игра · №298, №297, №295 | Два корпуса, журнал и первый рейс. [Защита платы](evidence/2026-12-19-cargo-controls/README.md), [первый рейс, аварийный возврат и полёты по атласу](evidence/2026-12-19-playability/README.md) вошли в Daily 56 вместе с диагностикой и расщепителем. [Стартовый капитал](evidence/2026-12-19-starter/README.md) включён на сервере 19 декабря, цены сохранены | [№280 и М3](EGREGORE_ROADMAP_RU.md) — первая высадка у дальнего маяка, сбор при отключённом трюме и безопасный обратный путь. До замены [временных решений](EGREGORE_ROADMAP_RU.md#временные-решения) сохранить возврат с отключённым трюмом. Затем экономика, обустройство и [общий каталог находок](https://github.com/EriArk/OctoFox-OS/issues/299). |
| [ ] До следующего выпуска ОС · №71, №120, №123, №153–155 | [Установка отдельно от системы](ISOLATED_INSTALL_RU.md), подписанное OTA. Ранее на Odin был вход в KDE вместо OctoFox. | Воспроизвести обновление и два холодных запуска. Установить, почему выбирается другая сессия. Проверить восстановление выбранной сессии и ручной возврат через ярлык. Перенос иконки из локальной ветки сам по себе не исправляет автозапуск. |
| [ ] Desktop · №281, №284, PR №285, №286 | [Сессия Sway](evidence/2026-11-30-desktop-session/README.md), [45 референсов](design/desktop-ux-review/), отдельная реализация №286 | Переносить один раз с учётом [истории №284](BRANCHES_RU.md). Сначала свести изменения Apps и профиля, затем проверить окно, разные масштабы, фокус и клавиатуру, самостоятельную сессию с восстановлением. Сравнить портативный и ТВ с согласованным видом. |
| [ ] Лобби · №135, №187, №209–216, №251, №257 | [ПК и Flip на 15 платформах](evidence/2026-12-02-desktop-netplay-batch/README.md), [восстановление](LOBBY_RECOVERY.md), [локальная комната](OFFLINE_LOBBY.md) | Собрать одну таблицу подтверждённых сочетаний «игра, ядро, версия, хост, гости, ввод». Добрать пробелы для P2–P4, повторного входа и возврата в комнату. Отдельно проверить гостя без входа, отсутствие игры и разделение каталогов. |
| [ ] Установка · №288–289, №70–71, №118–125 | Работают разные способы установки. На срезе в main нет workflow GitHub Actions для сборки bootc по изменениям Armada. | Сначала обеспечить сохранность данных, повторную установку, аварийный вход и удаление в отдельной системе. Затем сборка на точной версии источника, тест загрузки и отката. Отдельно решить публикацию образа. |
| [ ] Библиотека · №69, №246–250, №290 | [Локальный импорт Steam](STEAM_LIBRARY.md), [интеграция ПК](../packaging/pc/steam.py) | Разделить локально установленные игры и добровольно подключённый каталог аккаунта. Проверить один AppID от обнаружения до установки, обновления, запуска, времени и достижений. При выходе чужие данные недоступны. |
| [ ] Базар, SDK и Crates · №144–152, №231, №235–245, №262–267 | [Каталог](CRATES77_CATALOGUE.md), [Базар](BAZAAR.md), [SDK и лобби](SDK_GROUP_LOBBY_HANDOFF.md) | Проверить получение, запуск, возврат и повтор операции на одном проекте. Затем раздельно проверить сделку, права клана, подтверждённые награды и доступ к функциям платформы. |
| [ ] Адаптеры · №92–97, №174–178, №207, №287 | [Граница адаптера](../src/adapters/README.md), [аудит](ADAPTER_AUDIT.md) | Выбрать одно точное издание из согласованного списка, показать режим чтения, отказ при несовпадении и обычный запуск без адаптера. Затем расширять семейства. |

## Как пользоваться

Перед очередным заходом сверить изменения в GitHub и нужный раздел. После работы записать результат, ограничения, что проверено и что делать дальше. Связанные работы перечислять в одной строке по сценарию. Закрытие issue, публикация и перенос из другой ветки — отдельные решения. Старые ссылки на Field Atlas и фиксированное число вкладок в архиве описывают прежние версии.

## Исторический срез от 28 ноября

[Конфедерация островов и очередь ручной проработки десяти основных центров](EGREGORE_SETTLEMENTS_INFRASTRUCTURE_RU.md#конфедерация-островов)

[Исследование Elite Dangerous и разбор рейса в Эгрегоре](ELITE_DANGEROUS_RESEARCH_RU.md) · [Исходники четырёх космических игр и план интеграции](EGREGORE_DONOR_AUDIT_RU.md) · [Очередь отложенных проверок Эгрегора](EGREGORE_DEFERRED_CHECKS_RU.md)

Срез на 28 ноября 2026 года. В GitHub 274 issue. После содержательной сверки открыты 234, закрыты как выполненные 15, закрыты с решением `not planned` 25. Пять pull request исключены из подсчёта. Основа первого среза — [дерево main на дату разбора](https://github.com/EriArk/OctoFox-OS/tree/8c0cfdf37a415cd7f09b81546c591ff3c7bfeb69). Публичная сборка — [Alpha 9](https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.9) от 22 ноября. Очередь ниже задаёт порядок разработки без обещания даты следующего релиза.

## Что изменилось после сверки с кодом

Из 264 открытых задач предыдущего среза 19 описывали заменённые решения, а для 11 нашлось подтверждение выполнения исходного объёма. Эти 30 задач закрыты в GitHub с объяснением. Ещё в 106 открытых задачах уточнены действующий маршрут, уже выполненная часть или недостающая приёмка. Исходные требования сохранены под датированным уточнением. Для 128 задач оснований менять постановку на этом проходе не установлено. Метка очереди указывает приоритет, а не готовность реализации. Сверка опирается на код и датированные отчёты на [ревизии аудита](https://github.com/EriArk/OctoFox-OS/tree/987e9852a67e4051769834df6a86458c323ec470).

| Область | Что снято или уже выполнено | Что осталось |
| --- | --- | --- |
| Оболочка | Старые маршруты Worlds/Multiverse, две версии Home, фиксированные пять вкладок и постоянный GameHub исключены из очереди. | Home, Games, Online и Apps видны всем. Дополнительная вкладка зависит от адаптера. Совместимые старые ссылки ведут в актуальные места. Проверять миграцию, фокус и возврат с реальными данными. [Маршрутизация](../src/core/navigation/ShellController.cpp#L681-L718) |
| Общение и лобби | Снята трёхвкладочная схема Social. Экран лобби доступен через Online. Для дефекта сброса прокрутки зафиксированы исправление и 133-секундный прогон на 160 играх. | В Chats есть раздельные Messages, Groups, Communities, Search и Friends. Для Lobby остаются вход/гостевой режим, права, сбои связи и разные сети. Закрепление предложений и доступность PC LAN/Remote Play имеют собственные критерии #253–255. [Chats](evidence/2026-11-10-online/README.md) · [Отчёт по пикеру](LOBBY.md) |
| Игровые данные | Закрыты однократная чистка личной коллекции, отбор каталога, сортировка по хронологии, сбор исходной графики и её проверка на Flip. | У арт-паков остаются формат, проверка в Settings и редактор. Оригинальные файлы и частные отчёты о чистке не нужны для разработки новых функций. [Каталог](CATALOGUE_CURATION.md) · [Графика на Flip](ARTWORK_BOOTSTRAP.md) |
| Архитектура | Первый ARM64 smoke, контракт запуска, проверка Fluxer на двух аккаунтах, аудит адаптеров и база проверенных знаний имеют результаты. | Сохраняются отдельные задачи по восстановлению процесса, голосу, новым играм, изоляции сохранений и проверке возможностей конкретных runtime. [Flip](ARMADA_DEVICE_BASELINE.md) · [Fluxer](FLUXER_SPIKE.md) · [Адаптеры](adapters/README.md) |
| Доставка, Apps и корабль | У OTA оболочки есть публичный прогон на обеих портативках. У PC-игр уже есть мастер установки. Из корабельного Market можно перейти к рецепту, напечатать комплект и забрать готовые вещи одной командой. | Для образа Armada, SteamOS/Bazzite, других инсталляторов PC нужны свои результаты. В очереди на корабле по-прежнему #271 и #276. [Alpha 9](evidence/2026-11-22-alpha9/README.md) · [PC](evidence/2026-11-14-pc-installer/README.md) · [Станции](evidence/2026-11-28-ship-workstations/README.md) |

## С чего начать

Приоритет с 29 ноября — новые игровые возможности. В корабельной кухне доступны восемь рецептов Mise. Порции хранятся в общем инвентаре. Крестовина вниз открывает их во время пешей вылазки. Еда восстанавливает здоровье, энергию или ману в зависимости от блюда. Прыжок, слайд, буллет-джамп и джетпак используют мотор и анимации SDK. [Показатели на корабле](evidence/2026-11-29-ship-suit/ship-hud.png) [Тамагояки на Odin](evidence/2026-11-29-ship-galley/tamagoyaki-odin.png) · [Кухня и рецепты, #275](https://github.com/EriArk/OctoFox-OS/issues/275)

Field Atlas открывается с корабельного компьютера. В пустом журнале есть подсказка о первом исследовании, а в записи вида — длина экземпляра, место улова и заметка. На Odin проверены оба состояния, явный выбор навигационной цели и возврат к выбранной записи. [Кадры журнала](evidence/2026-11-28-ship-workstations/README.md#field-atlas-journal)

На Odin пройден маршрут Lantern Station → Echo Orchard. Подтверждение региона открывает местную карту, подтверждение острова возвращает в кокпит, а название и дальность видны на навигационном приборе. После выхода из предпросмотра другой цели корабль сохранил курс и сел на выбранном острове. [Кадры карты и полёта](evidence/2026-11-28-ship-workstations/README.md#local-atlas-to-touchdown)

На обеих палубах мебель можно ставить на пол, стены и другие предметы. В рамку и постер можно вставить своё изображение. На Odin проверены выбор файла, размещение, поворот, отмена и сохранение картины после удаления оригинала. [Кадр из корабля](evidence/2026-11-28-ship-workstations/README.md#wall-art-and-free-placement)

В аквариуме рыбу можно выбрать крестовиной или касанием. Одна команда помещает её в аквариум или возвращает обратно. Для рыбы аккаунта положение сверяется с инвентарём после обрыва связи. [Снимок и границы проверки](evidence/2026-11-28-ship-workstations/README.md#aquarium)

Фабрикатор печатает комплект и выдаёт готовые вещи, а в примерочной работает блок картриджей. На Odin проверены предпросмотр, отмена, вставка после потери ответа и расход заряда на один канал. [Комплект](evidence/2026-11-28-ship-workstations/README.md#full-set-and-collection) · [Окраска на Odin](evidence/2026-11-28-ship-workstations/README.md#fitting-station-cartridge-block)

На Odin 2 на мобильном рендерере прошли шесть сценариев с событиями геймпада. Start вернул камеру из фоторежима, Select открыл десять станций, а выбранный в атласе маршрут довёл корабль до посадки на Echo Orchard. Исследовательский атлас сохранил улов и очистил журнал при смене профиля. Проверены все восемь рецептов, открытие полевого пайка, восстановление после потери ответа и повторная загрузка сохранения. Серверный расход проверен отдельно на PostgreSQL. [Кухня](evidence/2026-11-29-ship-cookbook/soup.jpg) · [Паёк](evidence/2026-11-29-ship-cookbook/rations.jpg) · [Станции](evidence/2026-11-29-ship-cookbook/stations.png) · [Выбор маршрута](evidence/2026-11-29-ship-cookbook/orchard-atlas.jpg) · [Возврат в кокпит](evidence/2026-11-29-ship-cookbook/orchard-flight.jpg) · [Полевой атлас](evidence/2026-11-29-ship-cookbook/specimen.jpg)

## Отложено до полировки

- [ ] SDK персонажа · после этапа Эгрегора и корабля. Добавить анимацию диалога, жесты рук и движения корпуса при эмоциональных реакциях. Привязать к общим событиям SDK и проверить в разговоре с пассажиром стоя и сидя. Сохранить захват предметов и приоритет управления игрока.

- [ ] Гардероб, #271. На портативке без сети впервые добавить в образ вещь, которой ещё нет в серверной версии образа. Продать именно этот экземпляр с другого устройства и подключить портативку. Проверить, что выбывшая вещь названа, а имя образа и остальные правки сохранились. Сценарий с вещью, уже входившей в сохранённый образ, пройден в [сборке 69](https://github.com/EriArk/OctoFox-OS/commit/ccb416dc).

| Шаг | Что сделать | Как принять |
| --- | --- | --- |
| 1. Общий гардероб | Проверить старые сохранённые образы и смену профиля между оболочкой, кораблём и Базаром. | Сохранённая отделка относится к экземпляру вещи. После смены аккаунта примерочная показывает вещи и заряды активного владельца. |
| 2. Приёмка станций | Остались проверка настоящей системной кнопки Home поверх станций и замеры времени кадра. | На одном устройстве пройти по действиям игрока, записать пути и кадры до/после, проверить возврат управления, читаемость и время кадра. Сетевые сценарии проверять отдельно на двух устройствах. |

Эти шаги объединяют [#276 — интерфейсы станций](https://github.com/EriArk/OctoFox-OS/issues/276) и [#271 — владение, блюпринты и гардероб](https://github.com/EriArk/OctoFox-OS/issues/271). Для трассировки ошибок уже есть [замеры транзита и примерочной](evidence/ship-wardrobe-20261127/README.md). В холодном прогоне максимальный разрыв между интерактивными кадрами составил 273 мс на Odin и 683 мс на Flip. Первый новый образ дал кадр до 100 и 269 мс соответственно. Это исходные точки для проверки исправлений в #268–270.

## Что идёт следом

| Очередь | Результат для игрока | Зависимость и условие готовности |
| --- | --- | --- |
| 1. Закончить повседневные действия на корабле | Из кресла понятны условия взлёта, стыковки и посадки. Select ведёт к станции, Start возвращает в прерванную сцену, фотографии попадают в альбом нужного игрока. | В main уже есть [подсказки кокпита и переход к станции](https://github.com/EriArk/OctoFox-OS/commit/23d07652), [пауза и камера](https://github.com/EriArk/OctoFox-OS/commit/1526b8ad) и [сохранение снимков](https://github.com/EriArk/OctoFox-OS/commit/9a537386). По #273, #274 и #277 пройти остаток критериев, включая блокировку команд под меню и восстановление состояния. |
| 2. Закрепить общий цикл занятий | Улов попадает в аквариум, образец занимает полку, добытый в игре трофей доступен через SDK. Потом кухня Mise превращает ингредиенты в блюдо с реальным эффектом. | Сначала проверить сохранение, перенос и принадлежность экспоната в #272. База [предметов и аквариума](https://github.com/EriArk/OctoFox-OS/commit/222b0e9c) и [трофеев SDK](https://github.com/EriArk/OctoFox-OS/commit/57ad4b3d) уже существует. В #275 проверены расход одной порции и восстановление показателей при повторной доставке ответа. Кафе подключать после проверки кухни, прав и сделки в контуре Базара. |
| 3. Проверить обычный мультиплеер | Из офлайн-состояния понятно, когда нужен вход. Два игрока находят комнату, принимают приглашение, запускают игру, оба управляют своими местами и возвращаются. | #135 служит короткой регрессией перед сетевой работой. Пройти локальную и онлайн-комнату, переподключение и PS1 Metal Slug X со вторым контроллером. На Software 62 этот матч уже прошли с Ren и Mika. В Super Homebrew War подтверждены четыре раздельных порта ввода при двух клиентах на каждом из двух устройств. Следующая отдельная проверка — разные сети и отдельные аккаунты для 3–4 участников. [Прогоны с границами проверки](evidence/2026-11-22-handheld-ux/README.md) · [Матрица по платформам](MULTIPLAYER_RELEASE_MATRIX_RU.md) |
| 4а. Живой регион в одиночной игре | В #279 один существующий грузовик получает задачу, летит между станциями, стыкуется и доставляет груз. Патруль или пират реагирует на реальное событие. | Проверить ревизии и лицензии кода и ассетов доноров. Сначала показать полный рейс при сохранении/загрузке и измерить стоимость дальней симуляции. Один владелец состояния региона и формат передачи состояния согласуются с #278 с самого начала. |
| 4б. Общий регион и экипаж | В #278 два игрока автоматически оказываются в одном регионе, принимают приглашение на корабль и видят один и тот же трафик. Следующий срез — пилот и стрелок на одном движущемся корабле. | После проверки входа, полномочий, голоса, выхода и потери хоста подключать события #279. Затем защита, повреждение и ремонт компонента, запуск и возврат одного истребителя. Приёмка на двух реальных аккаунтах, с замерами сети и кадров. |

4а и 4б можно начинать независимо после согласования состояния региона. Для первого рейса NPC достаточно локальной симуляции. Для общего рейса нужны и работающая симуляция, и синхронизация. Дальнейшее расширение экологии, новостей и контрактов имеет смысл после этого опыта. [Требования к Multi-Crew](https://github.com/EriArk/OctoFox-OS/issues/278) · [Требования к World Director](https://github.com/EriArk/OctoFox-OS/issues/279)

## Остальные направления

| Направление | Ближайший осмысленный результат и граница проверки |
| --- | --- |
| Оболочка и библиотека | На чистом профиле пройти вход, Games, импорт, запуск, Home, возврат и закрытие приложения. Проверить библиотеку после смены microSD, масштаб и фокус с геймпада. Для PC отдельно пройти мастер EXE/MSI, портативный импорт и выбор совместимости для одной игры. Для карточек памяти есть [исходная проверка Apps и библиотеки](evidence/2026-11-14-apps-storage/README.md). Физическая замена карты с возвратом прежней библиотеки остаётся отдельным сценарием. |
| Платформа и поставка | Сохранить независимые жизненные циклы Armada, оболочки и проектов Crates. Проверять повторную установку, восстановление и сохранность пользовательских данных. Alpha 9 уже имеет [отчёт Setup и OTA](evidence/2026-11-22-alpha9/README.md). Для SteamOS/Bazzite, ТВ и заводского первого запуска нужны свои испытания. Каналы beta и stable требуют отдельного решения о публикации. |
| Online, эмуляторы и SDK | Базовый сценарий лобби проверять отдельно от демонстрации новых транспортов. DS Local Wireless, нативный PS2 LAN и универсальный Remote Play получают каждый свою пару «игра + runtime» и границы поддержки. Для гостевого контента сначала проверить правила допуска, передачу, удаление временной копии и сохранность личных файлов. Поверх общих сервисов нужен минимальный внешний пример приложения. [Контракт SDK](PLATFORM_SDK.md) |
| Crates, Базар и экономика | Для Crates проверить реальный маршрут каталог → загрузка → обновление → запуск, включая отказ подписи. Для торговли и бонусов — владелец предмета, повторная доставка события, одно списание и одно зачисление. Для бонусов поддержки согласован Patreon. Изменения коммерции и кафе согласовывать с работой по Базару. [Актуальная спецификация экономики](ECONOMY_LIVING_SPEC_RU.md) |
| Игровые адаптеры, Pokémon и арт | Сначала доказать возможности одной конкретной версии игры на копии сохранения. Затем второй тайтл, общие адаптеры и дополнительные занятия. Сохранить происхождение и права иллюстраций. Извлечение ассетов из локальных игр идёт последним, после устойчивого формата адаптеров и арт-паков. |

## Как пользоваться трекером

У каждой открытой задачи две метки роадмапа. Метка `area` указывает основную подсистему. Метка `roadmap` отвечает на вопрос, что делать с задачей сейчас. Например, открытая #266 уже содержит реализацию ссылок в Credits, а автор явно оставил ручную проверку ввода и возврата без сети. Прежние #9, #111 и #130 закрыты после сверки с действующими кнопками и маршрутами. Метки подсистемы сохранены для поиска по истории. #186 и #255 похожи названием, но первое задаёт игровой сценарий Remote Play, а второе отвечает за общий механизм захвата и ввода. Обе задачи нужны.

**Порядок приёмки.** Сначала проверить сообщённые игроком дефекты #268–270 вместе с маршрутом изготовления. Затем #277 и #226–230 при переходе между игрой и оболочкой, #253–254 в составе прогона лобби с регрессией уже исправленной #252. #266 можно закрывать после оставшихся двух ручных проверок на устройстве. Общие эпики закрывать после проверки их самостоятельных критериев и связанных результатов. При передаче задачи менять её метку очереди, сохраняя подсистему.

| Живой фильтр GitHub | Задач в срезе | Действие |
| --- | ---: | --- |
| [roadmap: now](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22roadmap%3A%20now%22) | 2 | В работе первой очереди. |
| [roadmap: next](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22roadmap%3A%20next%22) | 7 | Следующие результаты из таблицы выше. Внутри больших эпиков двигаться по срезам. |
| [roadmap: verify](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22roadmap%3A%20verify%22) | 53 | Сопоставить по пунктам свидетельства, версию и оставшуюся приёмку. Вернуть конкретный обнаруженный дефект в работу. |
| [roadmap: later](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22roadmap%3A%20later%22) | 172 | Запланированный объём остальных направлений. Брать по зависимости или при переходе направления в работу. |
| [roadmap: reconcile](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22roadmap%3A%20reconcile%22) | 0 | Сверить исторические формулировки и родительские эпики с действующими решениями. Сохранять ещё актуальные дочерние требования. |

### Указатель всех 234 открытых issue

Каждая открытая задача встречается в указателе один раз. Ссылки слева открывают подсистему, номера справа — её актуальную постановку в GitHub.

| Подсистема | Объём | Issue |
| --- | --- | --- |
| [platform](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20platform%22) | Ядро оболочки, история прототипа и первый запуск на Armada | [#2](https://github.com/EriArk/OctoFox-OS/issues/2) |
| [platform](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20platform%22) | Установка, восстановление после обновления, независимые каналы образа и оболочки | [#41](https://github.com/EriArk/OctoFox-OS/issues/41), [#70](https://github.com/EriArk/OctoFox-OS/issues/70), [#71](https://github.com/EriArk/OctoFox-OS/issues/71), [#118](https://github.com/EriArk/OctoFox-OS/issues/118), [#119](https://github.com/EriArk/OctoFox-OS/issues/119), [#120](https://github.com/EriArk/OctoFox-OS/issues/120), [#121](https://github.com/EriArk/OctoFox-OS/issues/121), [#122](https://github.com/EriArk/OctoFox-OS/issues/122), [#123](https://github.com/EriArk/OctoFox-OS/issues/123), [#124](https://github.com/EriArk/OctoFox-OS/issues/124), [#125](https://github.com/EriArk/OctoFox-OS/issues/125), [#153](https://github.com/EriArk/OctoFox-OS/issues/153), [#154](https://github.com/EriArk/OctoFox-OS/issues/154), [#155](https://github.com/EriArk/OctoFox-OS/issues/155) |
| [platform](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20platform%22) | Геймпад, сон, диагностика, готовность BIOS и руководства | [#40](https://github.com/EriArk/OctoFox-OS/issues/40), [#77](https://github.com/EriArk/OctoFox-OS/issues/77), [#79](https://github.com/EriArk/OctoFox-OS/issues/79), [#80](https://github.com/EriArk/OctoFox-OS/issues/80), [#81](https://github.com/EriArk/OctoFox-OS/issues/81) |
| [platform](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20platform%22) | Док, внешний дисплей и полноценный интерфейс для ТВ | [#78](https://github.com/EriArk/OctoFox-OS/issues/78), [#156](https://github.com/EriArk/OctoFox-OS/issues/156), [#157](https://github.com/EriArk/OctoFox-OS/issues/157), [#158](https://github.com/EriArk/OctoFox-OS/issues/158), [#159](https://github.com/EriArk/OctoFox-OS/issues/159), [#160](https://github.com/EriArk/OctoFox-OS/issues/160) |
| [platform](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20platform%22) | Лицензия, права на распространение и воспроизводимость открытой сборки | [#115](https://github.com/EriArk/OctoFox-OS/issues/115), [#116](https://github.com/EriArk/OctoFox-OS/issues/116), [#117](https://github.com/EriArk/OctoFox-OS/issues/117) |
| [shell](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20shell%22) | Профили, вход, перенос данных и публичные ссылки | [#12](https://github.com/EriArk/OctoFox-OS/issues/12), [#19](https://github.com/EriArk/OctoFox-OS/issues/19), [#20](https://github.com/EriArk/OctoFox-OS/issues/20), [#72](https://github.com/EriArk/OctoFox-OS/issues/72), [#73](https://github.com/EriArk/OctoFox-OS/issues/73), [#266](https://github.com/EriArk/OctoFox-OS/issues/266) |
| [shell](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20shell%22) | Визуальная система, Start, питание, настройки, звук, свет и вибрация | [#26](https://github.com/EriArk/OctoFox-OS/issues/26), [#27](https://github.com/EriArk/OctoFox-OS/issues/27), [#34](https://github.com/EriArk/OctoFox-OS/issues/34), [#35](https://github.com/EriArk/OctoFox-OS/issues/35), [#36](https://github.com/EriArk/OctoFox-OS/issues/36), [#37](https://github.com/EriArk/OctoFox-OS/issues/37), [#38](https://github.com/EriArk/OctoFox-OS/issues/38), [#233](https://github.com/EriArk/OctoFox-OS/issues/233), [#234](https://github.com/EriArk/OctoFox-OS/issues/234) |
| [shell](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20shell%22) | История навигации, Home, контекстные действия и возврат в активную игру | [#15](https://github.com/EriArk/OctoFox-OS/issues/15), [#88](https://github.com/EriArk/OctoFox-OS/issues/88), [#112](https://github.com/EriArk/OctoFox-OS/issues/112), [#167](https://github.com/EriArk/OctoFox-OS/issues/167), [#168](https://github.com/EriArk/OctoFox-OS/issues/168), [#169](https://github.com/EriArk/OctoFox-OS/issues/169), [#170](https://github.com/EriArk/OctoFox-OS/issues/170), [#171](https://github.com/EriArk/OctoFox-OS/issues/171), [#188](https://github.com/EriArk/OctoFox-OS/issues/188), [#189](https://github.com/EriArk/OctoFox-OS/issues/189), [#190](https://github.com/EriArk/OctoFox-OS/issues/190), [#191](https://github.com/EriArk/OctoFox-OS/issues/191), [#192](https://github.com/EriArk/OctoFox-OS/issues/192), [#193](https://github.com/EriArk/OctoFox-OS/issues/193), [#194](https://github.com/EriArk/OctoFox-OS/issues/194) |
| [shell](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20shell%22) | Клавиатура, Apps, быстрый док, жизненный цикл приложений, Files и Browser | [#185](https://github.com/EriArk/OctoFox-OS/issues/185), [#224](https://github.com/EriArk/OctoFox-OS/issues/224), [#225](https://github.com/EriArk/OctoFox-OS/issues/225), [#226](https://github.com/EriArk/OctoFox-OS/issues/226), [#227](https://github.com/EriArk/OctoFox-OS/issues/227), [#228](https://github.com/EriArk/OctoFox-OS/issues/228), [#229](https://github.com/EriArk/OctoFox-OS/issues/229), [#230](https://github.com/EriArk/OctoFox-OS/issues/230), [#232](https://github.com/EriArk/OctoFox-OS/issues/232) |
| [library](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20library%22) | Медиаданные и ScreenScraper, библиотеки, коллекции и избранное | [#16](https://github.com/EriArk/OctoFox-OS/issues/16), [#17](https://github.com/EriArk/OctoFox-OS/issues/17), [#29](https://github.com/EriArk/OctoFox-OS/issues/29), [#65](https://github.com/EriArk/OctoFox-OS/issues/65), [#69](https://github.com/EriArk/OctoFox-OS/issues/69), [#87](https://github.com/EriArk/OctoFox-OS/issues/87), [#197](https://github.com/EriArk/OctoFox-OS/issues/197), [#198](https://github.com/EriArk/OctoFox-OS/issues/198), [#199](https://github.com/EriArk/OctoFox-OS/issues/199), [#200](https://github.com/EriArk/OctoFox-OS/issues/200) |
| [library](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20library%22) | Достижения, GameHub, история, галерея снимков и карточки наград | [#24](https://github.com/EriArk/OctoFox-OS/issues/24), [#25](https://github.com/EriArk/OctoFox-OS/issues/25), [#48](https://github.com/EriArk/OctoFox-OS/issues/48), [#202](https://github.com/EriArk/OctoFox-OS/issues/202), [#203](https://github.com/EriArk/OctoFox-OS/issues/203), [#204](https://github.com/EriArk/OctoFox-OS/issues/204), [#205](https://github.com/EriArk/OctoFox-OS/issues/205) |
| [library](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20library%22) | PC-игры, импорт, установка, Wine/Proton/FEX и порт AbyssME | [#246](https://github.com/EriArk/OctoFox-OS/issues/246), [#247](https://github.com/EriArk/OctoFox-OS/issues/247), [#248](https://github.com/EriArk/OctoFox-OS/issues/248), [#249](https://github.com/EriArk/OctoFox-OS/issues/249), [#250](https://github.com/EriArk/OctoFox-OS/issues/250), [#258](https://github.com/EriArk/OctoFox-OS/issues/258) |
| [adapters](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20adapters%22) | Игровые адаптеры, достоверность прогресса, изоляция сохранений, новые игры | [#4](https://github.com/EriArk/OctoFox-OS/issues/4), [#42](https://github.com/EriArk/OctoFox-OS/issues/42), [#49](https://github.com/EriArk/OctoFox-OS/issues/49), [#50](https://github.com/EriArk/OctoFox-OS/issues/50), [#74](https://github.com/EriArk/OctoFox-OS/issues/74), [#75](https://github.com/EriArk/OctoFox-OS/issues/75), [#76](https://github.com/EriArk/OctoFox-OS/issues/76), [#82](https://github.com/EriArk/OctoFox-OS/issues/82), [#90](https://github.com/EriArk/OctoFox-OS/issues/90), [#92](https://github.com/EriArk/OctoFox-OS/issues/92), [#93](https://github.com/EriArk/OctoFox-OS/issues/93), [#94](https://github.com/EriArk/OctoFox-OS/issues/94), [#174](https://github.com/EriArk/OctoFox-OS/issues/174), [#175](https://github.com/EriArk/OctoFox-OS/issues/175), [#176](https://github.com/EriArk/OctoFox-OS/issues/176), [#177](https://github.com/EriArk/OctoFox-OS/issues/177), [#178](https://github.com/EriArk/OctoFox-OS/issues/178), [#207](https://github.com/EriArk/OctoFox-OS/issues/207) |
| [adapters](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20adapters%22) | Pokémon, коллекции, история, услуги, playroom и торговцы | [#10](https://github.com/EriArk/OctoFox-OS/issues/10), [#14](https://github.com/EriArk/OctoFox-OS/issues/14), [#44](https://github.com/EriArk/OctoFox-OS/issues/44), [#45](https://github.com/EriArk/OctoFox-OS/issues/45), [#46](https://github.com/EriArk/OctoFox-OS/issues/46), [#47](https://github.com/EriArk/OctoFox-OS/issues/47), [#52](https://github.com/EriArk/OctoFox-OS/issues/52), [#53](https://github.com/EriArk/OctoFox-OS/issues/53), [#54](https://github.com/EriArk/OctoFox-OS/issues/54), [#55](https://github.com/EriArk/OctoFox-OS/issues/55), [#68](https://github.com/EriArk/OctoFox-OS/issues/68) |
| [adapters](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20adapters%22) | Арт-паки, атрибуция, источники, инструменты и извлечение из локальных игр | [#13](https://github.com/EriArk/OctoFox-OS/issues/13), [#51](https://github.com/EriArk/OctoFox-OS/issues/51), [#56](https://github.com/EriArk/OctoFox-OS/issues/56), [#57](https://github.com/EriArk/OctoFox-OS/issues/57), [#59](https://github.com/EriArk/OctoFox-OS/issues/59), [#61](https://github.com/EriArk/OctoFox-OS/issues/61), [#64](https://github.com/EriArk/OctoFox-OS/issues/64), [#95](https://github.com/EriArk/OctoFox-OS/issues/95), [#96](https://github.com/EriArk/OctoFox-OS/issues/96), [#97](https://github.com/EriArk/OctoFox-OS/issues/97), [#161](https://github.com/EriArk/OctoFox-OS/issues/161) |
| [online](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20online%22) | Fluxer, сообщения, профиль, присутствие, уведомления, звонки и интеграция Link | [#98](https://github.com/EriArk/OctoFox-OS/issues/98), [#100](https://github.com/EriArk/OctoFox-OS/issues/100), [#102](https://github.com/EriArk/OctoFox-OS/issues/102), [#103](https://github.com/EriArk/OctoFox-OS/issues/103), [#104](https://github.com/EriArk/OctoFox-OS/issues/104), [#105](https://github.com/EriArk/OctoFox-OS/issues/105), [#106](https://github.com/EriArk/OctoFox-OS/issues/106), [#107](https://github.com/EriArk/OctoFox-OS/issues/107), [#108](https://github.com/EriArk/OctoFox-OS/issues/108), [#109](https://github.com/EriArk/OctoFox-OS/issues/109), [#110](https://github.com/EriArk/OctoFox-OS/issues/110), [#127](https://github.com/EriArk/OctoFox-OS/issues/127), [#133](https://github.com/EriArk/OctoFox-OS/issues/133), [#134](https://github.com/EriArk/OctoFox-OS/issues/134), [#172](https://github.com/EriArk/OctoFox-OS/issues/172), [#173](https://github.com/EriArk/OctoFox-OS/issues/173), [#217](https://github.com/EriArk/OctoFox-OS/issues/217), [#218](https://github.com/EriArk/OctoFox-OS/issues/218), [#219](https://github.com/EriArk/OctoFox-OS/issues/219), [#220](https://github.com/EriArk/OctoFox-OS/issues/220), [#221](https://github.com/EriArk/OctoFox-OS/issues/221), [#222](https://github.com/EriArk/OctoFox-OS/issues/222), [#223](https://github.com/EriArk/OctoFox-OS/issues/223) |
| [online](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20online%22) | Комнаты, места, приглашения, выбор игры, локальная сеть и восстановление сессии | [#131](https://github.com/EriArk/OctoFox-OS/issues/131), [#132](https://github.com/EriArk/OctoFox-OS/issues/132), [#135](https://github.com/EriArk/OctoFox-OS/issues/135), [#179](https://github.com/EriArk/OctoFox-OS/issues/179), [#180](https://github.com/EriArk/OctoFox-OS/issues/180), [#209](https://github.com/EriArk/OctoFox-OS/issues/209), [#210](https://github.com/EriArk/OctoFox-OS/issues/210), [#211](https://github.com/EriArk/OctoFox-OS/issues/211), [#212](https://github.com/EriArk/OctoFox-OS/issues/212), [#213](https://github.com/EriArk/OctoFox-OS/issues/213), [#214](https://github.com/EriArk/OctoFox-OS/issues/214), [#216](https://github.com/EriArk/OctoFox-OS/issues/216), [#253](https://github.com/EriArk/OctoFox-OS/issues/253), [#254](https://github.com/EriArk/OctoFox-OS/issues/254), [#257](https://github.com/EriArk/OctoFox-OS/issues/257) |
| [online](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20online%22) | Временный гостевой контент, локальные права, изоляция и подписанные правила | [#136](https://github.com/EriArk/OctoFox-OS/issues/136), [#137](https://github.com/EriArk/OctoFox-OS/issues/137), [#138](https://github.com/EriArk/OctoFox-OS/issues/138), [#139](https://github.com/EriArk/OctoFox-OS/issues/139), [#140](https://github.com/EriArk/OctoFox-OS/issues/140), [#141](https://github.com/EriArk/OctoFox-OS/issues/141), [#142](https://github.com/EriArk/OctoFox-OS/issues/142), [#143](https://github.com/EriArk/OctoFox-OS/issues/143) |
| [online](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20online%22) | Зрители, голос и подсказки в игре, Hotseat, Remote Play и LAN по платформам | [#126](https://github.com/EriArk/OctoFox-OS/issues/126), [#181](https://github.com/EriArk/OctoFox-OS/issues/181), [#182](https://github.com/EriArk/OctoFox-OS/issues/182), [#183](https://github.com/EriArk/OctoFox-OS/issues/183), [#184](https://github.com/EriArk/OctoFox-OS/issues/184), [#186](https://github.com/EriArk/OctoFox-OS/issues/186), [#187](https://github.com/EriArk/OctoFox-OS/issues/187), [#195](https://github.com/EriArk/OctoFox-OS/issues/195), [#196](https://github.com/EriArk/OctoFox-OS/issues/196), [#215](https://github.com/EriArk/OctoFox-OS/issues/215), [#251](https://github.com/EriArk/OctoFox-OS/issues/251), [#255](https://github.com/EriArk/OctoFox-OS/issues/255), [#259](https://github.com/EriArk/OctoFox-OS/issues/259) |
| [online](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20online%22) | Отдельный путь melonDS Local Wireless и проверка на 2–4 игроках | [#162](https://github.com/EriArk/OctoFox-OS/issues/162), [#163](https://github.com/EriArk/OctoFox-OS/issues/163), [#164](https://github.com/EriArk/OctoFox-OS/issues/164), [#165](https://github.com/EriArk/OctoFox-OS/issues/165), [#166](https://github.com/EriArk/OctoFox-OS/issues/166) |
| [sdk](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20sdk%22) | Модули и SDK, Network Fabric, файлы, медиасессии, инструменты игр и микшер | [#231](https://github.com/EriArk/OctoFox-OS/issues/231), [#235](https://github.com/EriArk/OctoFox-OS/issues/235), [#236](https://github.com/EriArk/OctoFox-OS/issues/236), [#237](https://github.com/EriArk/OctoFox-OS/issues/237), [#238](https://github.com/EriArk/OctoFox-OS/issues/238), [#239](https://github.com/EriArk/OctoFox-OS/issues/239), [#240](https://github.com/EriArk/OctoFox-OS/issues/240), [#241](https://github.com/EriArk/OctoFox-OS/issues/241), [#242](https://github.com/EriArk/OctoFox-OS/issues/242), [#243](https://github.com/EriArk/OctoFox-OS/issues/243), [#244](https://github.com/EriArk/OctoFox-OS/issues/244), [#245](https://github.com/EriArk/OctoFox-OS/issues/245) |
| [crates](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20crates%22) | Crates, каталоги и обновления проектов, оценки и арт коллекций | [#113](https://github.com/EriArk/OctoFox-OS/issues/113), [#144](https://github.com/EriArk/OctoFox-OS/issues/144), [#145](https://github.com/EriArk/OctoFox-OS/issues/145), [#146](https://github.com/EriArk/OctoFox-OS/issues/146), [#147](https://github.com/EriArk/OctoFox-OS/issues/147), [#148](https://github.com/EriArk/OctoFox-OS/issues/148), [#149](https://github.com/EriArk/OctoFox-OS/issues/149), [#150](https://github.com/EriArk/OctoFox-OS/issues/150), [#151](https://github.com/EriArk/OctoFox-OS/issues/151), [#152](https://github.com/EriArk/OctoFox-OS/issues/152), [#267](https://github.com/EriArk/OctoFox-OS/issues/267) |
| [economy](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20economy%22) | Mastery, Sparks, Patreon, права, торговля и миры Базара | [#262](https://github.com/EriArk/OctoFox-OS/issues/262), [#263](https://github.com/EriArk/OctoFox-OS/issues/263), [#264](https://github.com/EriArk/OctoFox-OS/issues/264), [#265](https://github.com/EriArk/OctoFox-OS/issues/265) |
| [ship](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20ship%22) | Транзит, примерочная, каталог, блюпринты, общие предметы и экспозиции | [#268](https://github.com/EriArk/OctoFox-OS/issues/268), [#269](https://github.com/EriArk/OctoFox-OS/issues/269), [#270](https://github.com/EriArk/OctoFox-OS/issues/270), [#271](https://github.com/EriArk/OctoFox-OS/issues/271), [#272](https://github.com/EriArk/OctoFox-OS/issues/272) |
| [ship](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20ship%22) | Кокпит, станции, мебель, интерфейсы, пауза и фотографии | [#273](https://github.com/EriArk/OctoFox-OS/issues/273), [#274](https://github.com/EriArk/OctoFox-OS/issues/274), [#276](https://github.com/EriArk/OctoFox-OS/issues/276), [#277](https://github.com/EriArk/OctoFox-OS/issues/277) |
| [ship](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20ship%22) | Кухня Mise, эффекты еды и кафе игроков | [#275](https://github.com/EriArk/OctoFox-OS/issues/275) |
| [world](https://github.com/EriArk/OctoFox-OS/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22area%3A%20world%22) | Общий мир, экипаж и автономная симуляция регионов | [#278](https://github.com/EriArk/OctoFox-OS/issues/278), [#279](https://github.com/EriArk/OctoFox-OS/issues/279) |

### Закрытые решения

- Подтверждено в этом аудите — [#3](https://github.com/EriArk/OctoFox-OS/issues/3), [#5](https://github.com/EriArk/OctoFox-OS/issues/5), [#18](https://github.com/EriArk/OctoFox-OS/issues/18), [#30](https://github.com/EriArk/OctoFox-OS/issues/30), [#58](https://github.com/EriArk/OctoFox-OS/issues/58), [#60](https://github.com/EriArk/OctoFox-OS/issues/60), [#63](https://github.com/EriArk/OctoFox-OS/issues/63), [#89](https://github.com/EriArk/OctoFox-OS/issues/89), [#91](https://github.com/EriArk/OctoFox-OS/issues/91), [#99](https://github.com/EriArk/OctoFox-OS/issues/99), [#252](https://github.com/EriArk/OctoFox-OS/issues/252).
- Прежняя постановка заменена — [#1](https://github.com/EriArk/OctoFox-OS/issues/1), [#8](https://github.com/EriArk/OctoFox-OS/issues/8), [#9](https://github.com/EriArk/OctoFox-OS/issues/9), [#28](https://github.com/EriArk/OctoFox-OS/issues/28), [#31](https://github.com/EriArk/OctoFox-OS/issues/31), [#32](https://github.com/EriArk/OctoFox-OS/issues/32), [#43](https://github.com/EriArk/OctoFox-OS/issues/43), [#62](https://github.com/EriArk/OctoFox-OS/issues/62), [#83](https://github.com/EriArk/OctoFox-OS/issues/83), [#84](https://github.com/EriArk/OctoFox-OS/issues/84), [#85](https://github.com/EriArk/OctoFox-OS/issues/85), [#86](https://github.com/EriArk/OctoFox-OS/issues/86), [#101](https://github.com/EriArk/OctoFox-OS/issues/101), [#111](https://github.com/EriArk/OctoFox-OS/issues/111), [#114](https://github.com/EriArk/OctoFox-OS/issues/114), [#128](https://github.com/EriArk/OctoFox-OS/issues/128), [#130](https://github.com/EriArk/OctoFox-OS/issues/130), [#206](https://github.com/EriArk/OctoFox-OS/issues/206), [#208](https://github.com/EriArk/OctoFox-OS/issues/208).
- Закрыты ранее как выполненные — [#21](https://github.com/EriArk/OctoFox-OS/issues/21), [#22](https://github.com/EriArk/OctoFox-OS/issues/22), [#23](https://github.com/EriArk/OctoFox-OS/issues/23), [#33](https://github.com/EriArk/OctoFox-OS/issues/33).
- Закрыты ранее с решением «не планируется» — [#6](https://github.com/EriArk/OctoFox-OS/issues/6), [#7](https://github.com/EriArk/OctoFox-OS/issues/7), [#11](https://github.com/EriArk/OctoFox-OS/issues/11), [#39](https://github.com/EriArk/OctoFox-OS/issues/39), [#129](https://github.com/EriArk/OctoFox-OS/issues/129), [#201](https://github.com/EriArk/OctoFox-OS/issues/201).

В частности, #11 и #39 закрыты после решения сохранить Steam Gaming Mode, а #129 — после отказа от отдельного Social Together. При инвентаризации их не нужно возвращать в очередь реализации.

---

## Архив прежних решений

Записи ниже описывают положение дел на момент их написания. Текущая очередь приведена в начале документа.

<details>
<summary>Историческая версия ROADMAP</summary>

### Глобальный план снят

**4 ноября — Setup получает закреплённые оригинальные пакеты автоматически.**
Добавлены проверенные upstream AppImages, 10 точных Flathub commits и Vita3K
без перепаковки его runtime; наши мультиплеерные компоненты, PPSSPP и прежний
Dolphin сохранены в комплекте. Cemu закреплён на проверенной стабильной 2.6-4.
Исходники и тесты готовы; новый полный цикл на Flip и публикация ещё впереди.
Это не заменяет приёмку прежнего Software 9/runtime 16.
[Реальные загрузки, проверки и порядок выпуска](evidence/2026-11-04-upstream-installer/README.md).

**4 ноября — чистый цикл Setup пройден на Flip.** Production-signed Software 9 /
runtime 16 (`77d12791`) установлен одним процессом из пустого private root, без
ручного ремонта и повторного запуска. Кнопка Setup открыла standalone-сессию;
мастер → Home → NES Pong → штатный выход → Restart → автоматический Home пройдены.
76 cores, 6 Python environments и 12 private Flatpak refs проверены. До сброса
проверены обычный откат 8/15 → 7/14 и удаление; 36 личных файлов сохранились,
прежние профили отложены с проверенной копией. Odin не менялся.
Это приёмка установки, не физическая/сетевая сертификация всех игр.
Публичная загрузка GitHub и финальные source/notices ещё в работе; релиз не опубликован.
[Доказательства](evidence/2026-11-04-installer-final/README.md).


**4 ноября — Flip восстановлен, установка аватарного кандидата завершена; финальный установщик в работе.**
После перезагрузки действующие Software 7/runtime 14 сохранились. В промежуточных
Python-окружениях melonDS/RMG отсутствовали файлы при сохранённых отметках готовности;
они пересозданы из закреплённых offline-входов. Точная причина зависания не установлена.
Затем обычный GUI установил Software 8/runtime 15: оба аудита `ready`, 76 cores и
19 recovery blobs сверены, 31 личный файл из baseline после перезагрузки совпал.
Home отдельной сессии, профиль, гардероб и анимация аватара проверены.
**Этот проход с ручным восстановлением не является приёмкой чистой установки.**
В исходниках Setup добавлены ограниченное восстановление неактивированной подготовки
и переход прямо в отдельную сессию после установки; 59 Linux-проверок прошли.
По последнему поручению владельца следующий обязательный результат — финальный пакет,
чистый цикл «скачал → один запуск → установил → пользуйся» без ручного ремонта/крашей,
проверка восстановления и затем публикация GitHub/OTA. Личные данные сохраняются;
Odin не меняется. Публичного выпуска пока нет.
[Проверки и состояние](evidence/2026-11-04-avatar-resources/README.md).


**4 ноября, текущий этап:** [VirtualJaguar и вложенные исходники](evidence/2026-11-04-release-source-repair/README.md)
доставлены в sequence 14 через GUI на Flip; 76 core hashes и 31 личный файл
сверены, предыдущий набор сохранён, Home работает. Новый Jaguar имеет точные
исходники/patch и native state smoke; runtime сохраняет предыдущие 18 build/source
kits. Обе копии application source очищены от отдельных моделей. Далее:
incorporated avatar pack/cache и совместимость reader/SDK, внешние build/source
зависимости и notices, затем финальный публичный комплект и GitHub/OTA.
Полный каталог игр и все сетевые режимы не становятся gate альфы. Старый
VirtualJaguar dirty diff не восстановлен: вместо него установлена новая сборка.

## Текущий выбор владельца — пре-бета и отдельная сессия, 3 ноября 2026

Позднейшее уточнение: альфа выпускается с явно указанным неполным функционалом.
Завершение всех платформенных режимов не блокирует выпуск. Подготовка уже
работающих маршрутов в Setup и сохранение пользовательских данных обязательны.

Установщик размещает собственные эмуляторы рядом с пользовательскими и выбирает
отдельную сессию TrainerOS по умолчанию при первой системной интеграции. На Flip
проверены настоящая перезагрузка, возврат в Desktop и входы в сервисы; полный
кандидат собран, публичного выпуска пока нет. ScreenScraper application access
и hybrid Setup доставлены. Следующие оставшиеся пункты — завершение source/license
комплекта и GitHub release/OTA. [Текущее состояние и границы проверок](CURRENT_TASKS.md).
Транспорт большого Setup частями и три новых source capsules подготовлены;
[результат](evidence/2026-11-03-release-delivery/README.md) не означает публикацию.
Для 58/76 старых cores собраны inputs; для остальных 18 теперь [собраны отдельные
кандидаты с известными исходниками](evidence/2026-11-04-core-rebuild/README.md). Следующий
шаг — private RetroArch на Flip и продвижение проверенных замен в Setup, затем
оставшиеся материалы/модели и GitHub/OTA. Старый набор пока сохранён.

## Предыдущий выбор владельца — Emerald, 2 ноября 2026

3 ноября владелец выбрал исправление наложений в Home-карточке адаптера;
[текущий результат](evidence/2026-11-03-home-adapter/README.md).
Переключатели графических наборов сейчас не входят в работу.

Адаптер доставлен 3 ноября: категории GameHub, прямые входы/возвраты, темы и
компактная компоновка; [карта и evidence](evidence/2026-11-02-emerald-workspace/README.md).
Репрезентативный [образец кубических существ v1](design/cuboid-creatures-v1/README.md)
подготовлен 3 ноября. Владелец одобрил стиль и поручил сразу полный набор:
[покрытие, подключение, анимации и доставка](CUBOID_CREATURES.md).
Набор установлен на Flip/Odin, пройдены ARM/UI-проверки и изолированный просмотр
на устройствах; оценка владельцем полного набора и #116 остаются отдельными.
Ранее предложенная доработка выбора лобби сохраняется после этого блока.


<a id="current-execution-queue"></a>

**Решение владельца, 21 октября 2026:** глобальные планы, этапы и обязательная
очередь больше не используются. Работа временно ведётся по готовности функций.

Единая [карта готовности с галочками](FEATURE_READINESS.md) сохраняет сделанные,
недоделанные, несделанные и непроверенные части. Требования остаются в профильных
[issues](https://github.com/EriArk/TrainerOS/issues) и технических документах.
Порядок строк карты не является планом исполнения.

Прежние последовательности из ROADMAP, AGENTS, issues и датированных отчётов
не задают следующий этап. Сохраняются требования, реальные зависимости,
результаты проверок и ограничения реализации. Категории «отложено» нет.

Этот файл оставлен как указатель для существующих ссылок. История планов
доступна в Git; новый глобальный план без решения владельца не создавать.

</details>
