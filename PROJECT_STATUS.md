# OctoFox OS — Project status

## 13 декабря 2026 — рейс к точке Эгрегора

**Доделано.** Координата на локальной карте, полёт через соседние регионы, ручной перехват с сохранением цели, восстановление в другой сессии аккаунта и приоритет судна по заданию на радаре. В съёмке появился заход на первую незавершённую полосу. Атлас и компьютер читают загрузку и дефициты из симуляции. [Проверки на стенде и семь кадров](docs/evidence/2026-12-13-waypoints/README.md).

**Недоделано.** Рабочие сервисы и устройства не обновлялись. Для переноса точки сначала обновить мост API, затем сервер симуляции и клиенты. Проверка живого аккаунта с физическим контроллером внесена в [отдельную очередь](docs/EGREGORE_DEFERRED_CHECKS_RU.md). Следующий блок — связать отправления пассажиров с доступными местами у капитана и на пароме.

## 13 декабря 2026 — причёски и реакции SDK

Ревизия 20 содержит семь причёсок, 20 выражений лица и десять коротких реакций. В Qt и Godot используются две общие деформации волос. Проверены форма головы, слои глаз, пакет и сохранение профиля на изолированном PostgreSQL. [Кадры, проверки и границы](docs/evidence/2026-12-13-hairstyles-20/README.md)

До раздачи клиентам обновить серверную проверку профиля. Оболочку, пакет и presenter поставлять вместе. Рабочий сервер и устройства в этом заходе не обновлялись.

## 13 декабря 2026 — лицо, мимика и волосы персонажа

Ревизия 19 сохраняет исходную голову и все 14 вариантов глаз. Проверены 24 сочетания причёсок с головными уборами мастерской, переходы мимики и восстановление взгляда после моргания. Повторная сборка из ревизии 18 совпала побайтно. [Кадры и границы проверки на ПК](docs/evidence/2026-12-13-portraits-19/README.md). На портативки этот пакет не устанавливался.

## 13 декабря 2026 — пляжные и экспедиционные комплекты SDK

В ревизии 18 проверены 34 базовые вещи и 24 предмета мастерской. Три новых блюпринта прошли путь от покупки до выдачи 12 отдельных вещей на изолированном сервере. Для живых аккаунтов требуется обновить API и клиенты. Портативки и OTA не менялись. [Кадры и проверки](docs/evidence/2026-12-13-wardrobe-18/README.md).

## 13 декабря 2026 — общий гардероб SDK

Пакет персонажа обновлён до ревизии 17. Все 23 базовые вещи и 12 предметов Workshop, примерочная и фабрикатор используют обновлённые модели или их рендеры. На ПК проверены 11 образов и 234 поверхности. В глубоком приседе возможны пересечения ног с длинной тканью. На устройства и в OTA пакет в этом проходе не доставлялся. [Кадры и границы проверки](docs/evidence/2026-12-13-avatar-wardrobe/README.md).

## 12 декабря 2026 — движение плечевого пояса

Движение персонажа, опора стоп, поведение, привязка тела и движение плеч в Ship Home объединены в `main`. Общий SDK сохранил 54 кости, 46 корректирующих форм и рецепты внешности. На ПК пройдены тесты движения, поз и контакта с органами управления. Остались локальные складки в крайних позах и отдельный проход по крою одежды. [Сравнения и ограничения](docs/evidence/2026-12-12-avatar-shoulders/README.md).

## 12 декабря 2026 — общая привязка тела и экипировки

В `preview/ship-locomotion` нативный сборщик аватара применяет веса SDK при создании модели и предпросмотра. На Linux проверены 162 позы, все 63 набора поправок и присед со сканером в Ship Home. В верхней точке подъёма рук остаётся растяжение под мышкой. Портативки, основной клиент и OTA не обновлялись. [Методика и кадры](docs/evidence/2026-12-12-avatar-skin/README.md).

## 12 декабря 2026 — поведение аватара SDK в Ship Home

В ветке `preview/ship-locomotion` Ship Home использует позы и коррекции формы тела из Godot SDK. Сборка проверена в отдельном каталоге на Linux, включая повторную привязку экипировки. Портативки, основной клиент и OTA не обновлялись. [Проверки и кадры](docs/evidence/2026-12-12-avatar-behavior/README.md).

## 12 декабря 2026 — движение по рельефу в Ship Home

Ветка `preview/ship-locomotion` использует общий расчёт суставов SDK в кокпите и на поверхности. На ПК прошли 16 сценариев и чистая сборка в отдельном каталоге. Устройства и канал обновлений без изменений. [Замеры и ограничения](docs/evidence/2026-12-12-ship-terrain/README.md).

## 12 декабря 2026 — SDK персонажа и Ship Home

В ветке `preview/ship-locomotion` проходка, шаг со сканером и посадка на мебель проверены в Godot на Linux. Новый профиль шага включён в Ship Home. Проверка физического стика на портативке отложена. [Кадры, замеры и ограничения](docs/evidence/2026-12-12-ship-stride/README.md).

## 2 декабря 2026 — портативные системы на ПК

На ПК установлены сетевые ядра для GB, GBC и GBA и нативный PPSSPP. ПК и Flip проверены в обеих ролях по Wi-Fi. DS проходит синхронные контрольные точки в интерпретаторе на изолированном стенде; штатное смешанное DS-лобби ещё требует согласования режима. [Игры, сохранения и результаты](docs/evidence/2026-12-02-pocket-pc-flip/README.md).

## 2 декабря 2026 — 15 платформ RetroArch на ПК

На рабочем ПК установлены девять нативных ядер для 15 платформ. Для 11 добавленных платформ проверены 22 подключения ПК ↔ Flip 2 по Wi-Fi и подготовка запуска кодом лобби. [Результаты по платформам](docs/evidence/2026-12-02-desktop-netplay-batch/README.md).

## 2 декабря 2026 — мультиплеер ПК и портативок

На рабочем ПК установлен нативный RetroArch 1.22.2. ПК и Flip 2 подключались друг к другу в обеих ролях на четырёх платформах, проверены ввод игрока 2 и соответствие игровых кадров. [Игры и результаты](docs/evidence/2026-12-02-desktop-netplay/README.md).

## 2 декабря 2026 — Alpha 10

Канал Alpha раздаёт Software 77 по адресам OctoFox-OS и TrainerOS. На Flip 2 пройден переход с Software 76 в отдельной установке с проверкой первого кадра оболочки и сохранности данных. [Проверка релиза](docs/evidence/2026-12-02-alpha10/README.md).

## 29 ноября 2026 — подсказки о регионе добычи

Ship Home `46f1e7ec07793fee` установлен на обе портативки. На Odin с тестовым инвентарём проверены появление подписи при нехватке алюминия и её исчезновение у обеспеченной детали. Название зоны берётся из атласа по месторождениям руды. [Блюпринт с подписью региона на Odin](docs/evidence/ship-metal-recipes-20261129/ore-region-odin.png).

## 29 ноября 2026 — от металла к блюпринту

Ship Home `45c42e784193e5d5` установлен на Odin 2 и Flip 2. На Odin два сценария с тестовым инвентарём и программным вводом геймпада прошли в Vulkan. Проверены получение алюминия, выбор доступной детали, отмена подтверждения, исчезновение блюпринта после обновления инвентаря и переход к рецептам стали из Cargo с возвратом к картриджу. Два теста с изолированной PostgreSQL прошли для боксита и магнетита, включая переработку и печать. [Экран фабрикатора на Odin 2](docs/evidence/ship-metal-recipes-20261129/odin.png).

## 29 ноября 2026 — переход из переработчика в примерочную

Частная сборка Ship Home `cd7c2e034b552aa3` установлена на Odin 2 и Flip 2. На Odin в Vulkan прошли три сценария с программным вводом геймпада и тестовым инвентарём. Проверены сбор растения, получение пигмента, переход из переработчика и грузового терминала, примерка, вставка картриджа и окраска выбранного канала вещи. Серверные правила времени, владения и расхода отдельно проверены на изолированной PostgreSQL. [Примерка Aurora violet на тестовом манекене, Odin 2](docs/evidence/ship-pigment-preview-20261129/odin.png).

## 22 ноября 2026 — публичная Alpha 9

Установщик для Armada ARM64 и подписанное обновление Software 63 собраны из `dcdb2cba`. На Flip 2 прошли установка в пустой каталог через графический Setup, проверка эмуляторов и отдельный цикл OTA с откатом и сохранением тестовых данных. Odin 2 и Flip 2 показали уведомление и обновились с Software 62 до 63 через Settings → System. На обоих подтверждён запуск нового процесса, сохранены профиль, история игр и версия 62 для отката. После повторных прогонов прошли 126 из 132 наборов CTest. Шесть оставшихся сценариев также не прошли на контрольной Alpha 8. Публичный канал Alpha раздаёт Software 63. [Проверки и границы прогона](docs/evidence/2026-11-22-alpha9/README.md).

## 22 ноября 2026 — удобство на портативке

Odin 2 и Flip 2 загрузили частную Software 62 (`53287061`). Games → Emulators открывает сетку с крупными иконками. На устройствах проверены RPCS3, Vita3K, Dolphin и запуск Metal Slug X. Программы получают 1280×720 на встроенном экране 1080p. [Проверенные сценарии, снимки и оставшиеся проверки](docs/evidence/2026-11-22-handheld-ux/README.md).

## 22 ноября 2026 — геймпад в Crates и на фестивале

На Odin 2 и Flip 2 подтверждён запуск частной сборки Software 59 (`27305157`). Игры получают раскладку профиля. На Flip подтверждение справа, на Odin при выбранном профиле PlayStation — снизу. Подписанный каталог 51 содержит Bazaar 0.0.29 и Micro Rally 0.1.5. Штатное обновление обоих пакетов на каждой портативке сохранило данные игр.

Проверка на устройствах подавала события через виртуальный геймпад InputPlumber. В обеих установленных версиях Базара проверены Start, возврат, подтверждение, прицеливание крестовиной без смены фокуса, бросок и выстрел. Ответы сервиса билетов воспроизводились локально. На обоих устройствах проверены переход в раунд Pocket Golf, его меню и старт гонки Micro Rally. На Odin проверены также восемь аркад, Pocket Artillery, 2048, Hextris и Breakout. Сетевой матч и оплату реального билета этот прогон не проверял.

## 21 ноября 2026 — персонажи, корабль и эгрегор

На Odin 2 и Flip 2 установлены частная сборка 58 (`c73de009`) и корабль `2195e269d99dcb29`. На каждой портативке проверены открытие корабля из верхней панели, появление персонажа текущего профиля и возврат в Home через Save and exit. Постоянный кэш аватаров Odin после первого запуска сократился с 2,51 ГиБ до 382 МиБ.

Одинаковая сборка Godot Mobile, разрешение 1280×720 и один персонаж SDK. Для сравнения использованы прежний и новый корабль. При висении записаны 240 кадров после прогрева. В круизе записаны пять секунд разгона со стартовой точки в 60 метрах над уровнем причала. Меньшее время кадра лучше.

| Устройство | Сценарий | Медиана, мс, до → после | 95-й процентиль, мс, до → после |
|---|---|---:|---:|
| Odin 2 | Кокпит, висение | 16,6 → 16,7 | 18,6 → 17,2 |
| Odin 2 | Кокпит, круиз | 16,7 → 16,6 | 18,7 → 19,0 |
| Flip 2 | Кокпит, висение | 29,8 → 25,1 | 37,8 → 30,1 |
| Flip 2 | Кокпит, круиз | 30,8 → 26,6 | 39,1 → 35,3 |

На обоих устройствах прошли проверки кокпита, подсказок, авионики, полёта и посадки, географии регионов, трафика, лифта и реакции персонажа на станцию. 15 тестов аватара прошли с полным пакетом ресурсов. Длительный тепловой прогон и маршрут через все регионы отдельно не измерялись.

## 21 ноября 2026 — управление кораблём с портативки

Правая A отвечает за взаимодействие, нижняя B возвращает назад или поднимает пилота из кресла. Меню корабля открывает Start. Левый стик управляет направлением, правый — взглядом. RT даёт тягу, LT тормозит. Вблизи островной площадки A запускает посадку с автоматическим выравниванием. Корабль завершает посадку, даже если пилот уже встал. [Раскладка и посадка](experiences/ship-home/README.md#flying-the-egregore).

На Odin 2 и Flip 2 установлен корабль `b85d07baf8f59fc1`. В графической сессии каждого устройства проверены посадка в кресло, взлёт, выход в полёте, повторный вход, посадка на остров и Start/назад. Нажатия воспроизведены через виртуальный геймпад ядра. Полётный тест охватывает все десять открытых островов.

## 21 ноября 2026 — объединение корабля и фестиваля

Сведены ветки оболочки, SDK, фестиваля Bazaar и корабля. На Odin и Flip прошли 16 сценариев Ship Home. Переход с обеих прежних историй миграций проверяется по контрольным суммам. Серверный набор прошёл 233 проверки. Каталог Crates v2 имеет отдельный ключ, v1 продолжает обслуживать прежние сборки.

На Odin 2 и Flip 2 применена Software 54. В Crates доступны Bazaar 0.0.27, Pocket Golf 0.1.25 и Micro Rally 0.1.4. [Проверка на устройствах и снимки](docs/evidence/2026-11-21-main-integration/README.md).

## 21 ноября 2026 — портовые жители и региональные рейсы

На Odin 2 и Flip 2 выбран Ship Home `f7343d4bf4f50070`. На каждом прошли 16 сценариев Godot. Проверены передача позывного от трёх портовых жителей, сближение с кораблём, радиосвязь и перенос принятого пункта назначения в навигацию. Отдельно проверены приём голоса ската, предупреждение пирата, захват цели, попадание и перехват ответной ракеты. [Маршруты и снимки](docs/evidence/2026-11-21-regional-traffic/README.md).

## 21 ноября 2026 — региональные порты и островные маршруты

На Odin 2 и Flip 2 установлена версия корабля `04dc577f639caf7e`. На каждом прошли 15 сценариев, включая прокладку курса со станционного стола, выход через шлюз, перелёт к острову и возвращение с разрешением на стыковку. Открыты все десять островов. Старые сохранения по-прежнему указывают на прежний причал. [Маршруты и снимки](docs/evidence/2026-11-21-regional-ports/README.md).

## 21 ноября 2026 — экспедиция Lantern Reach

На Odin 2 выбран корабль `3dba77f65416bc94`. Прошли 14 сценариев Godot. Проверены межблокировка шлюзов, проход в дальние комнаты четырёх станций и смена препаратов в микроскопе. В тестовом профиле капитан получил задание на биостанции, слетал на Echo Orchard, поймал стеклопёра, вернулся через док и зарегистрировал экземпляр у биолога. Запись вида, табличка и живая рыба сохранились при повторной загрузке. [Управление, маршрут и кадры](docs/evidence/2026-11-21-lantern-survey/README.md).

## 21 ноября 2026 — оборудование нижней палубы и кормовые двигатели

На Odin 2 установлена версия корабля `21442dbb3c953db1`. Прошли 13 сценариев Godot. На устройстве проверены проход от лифта к грузовым полкам и гнёздам модулей, обновление отсека при разгрузке и смене профиля, выхлоп в полёте и его отключение. Flip разряжен. [Три кадра с Odin и условия проверки](docs/evidence/2026-11-21-service-deck/README.md).

## 21 ноября 2026 — бортовой ПК, переработчик и магазин

На Odin 2 установлен корабль `0c60371650fdf2d5`. Прошли 12 сценариев Godot, включая выбор рабочих станций, просмотр груза и состояния корабля. На тестовом сервере прошли 227 тестов, в том числе покупка блюпринта, печать пустого картриджа, параллельный заказ и установка комплекта модернизации. Действующая оболочка и публичная мастерская ещё требуют обновления для покупок и заказов с живого аккаунта. [Скриншоты и условия проверки](docs/evidence/2026-11-21-ship-computer/README.md).

## 21 ноября 2026 — добыча руды и переработка металла

На Odin 2 установлена версия корабля `14d541a616f569a1`. На устройстве прошли одиннадцать сценариев, включая добычу с сохранением в груз корабля. Все 226 тестов серверной части прошли в отдельном окружении. Проверены продажа обеих руд и печать одежды с полученным металлом. На действующем сервере переработка пока недоступна. [Проверки и кадры](docs/evidence/2026-11-21-island-mining/README.md).

## 21 ноября 2026 — островные растения и экстракция пигмента

На Odin 2 установлена версия корабля `32ed25fa1736a7f9`. Десять сценариев прошли на устройстве. Сбор цветов работает с локальным сохранением. На тестовом сервере прошли 224 теста, в том числе передача образца в инвентарь, торговля, часовой заказ и активация цвета покупателем. На действующем сервере ещё нет мастерской для обработки собранных образцов. [Скриншоты и границы проверки](docs/evidence/2026-11-21-island-botany/README.md).

## 21 ноября 2026 — рыбалка на Echo Orchard и Table Isle

На Odin 2 установлена версия корабля `3c7bb97e036302e3`. Девять сценариев Godot прошли на устройстве, в том числе ловля двух видов, сохранение живого улова и заселение аквариума. На тестовом сервере проверены передача в инвентарь, продажа рыбы и аквариум покупателя. Для публичного использования торговли понадобятся соответствующие версии оболочки и сервера. [Проверки и скриншоты](docs/evidence/2026-11-21-shore-fishing/README.md).

## 21 ноября 2026 — атлас кластеров и перелёты между островами

На Odin 2 установлен Ship Home `cb7e53363b826caf`. Прошли восемь проверок. От разгона над Echo Orchard до захода на Table Isle полётная модель прошла 174,5 секунды игрового времени. Прямой прыжок Lantern Reach → Cinder Drift отклонён. Два последовательных перехода через Prism Shoal обошлись в 44 единицы топлива и привели к выбранному острову. [Атлас из кресла капитана](docs/evidence/2026-11-21-egregore-atlas/README.md).

## 21 ноября 2026 — выбор места назначения на карте секторов

На Odin 2 установлен Ship Home `a439dfbc2e348d9a`. Прошли восемь проверок и рейс в мобильном рендерере с программным вводом геймпада и касаний. На карте выбран местный остров, проложен и отменён курс к маяку Prism relay. После повторной прокладки и прыжка маяк появился на приборе NAV. На обратном пути выбранный Echo Orchard стал местом посадки. Flip 2 разряжен. [Карта двух секторов и прибытие на Odin](docs/evidence/2026-11-21-sector-charts/README.md).

## 21 ноября 2026 — оружейная проекция в кокпите

На Odin 2 установлен Ship Home `51bbc8f39b8f138b`. Прошли восемь проверок и отдельный рейс в мобильном рендерере с программным вводом. По движущемуся Prism Warden неподвижная пушка промахнулась при наведении на корпус и попала при наведении на марку упреждения. Проверены попадание на подвесе, мгновенный луч, захват и расход ракеты, перехват ответной ракеты, сохранение боезапаса и пополнение на стоянке. Flip 2 разряжен. [Шесть кадров с Odin](docs/evidence/2026-11-21-fire-control/README.md).

## 21 ноября 2026 — проекция полётных приборов и питание

На Odin 2 установлен Ship Home `fdc793a49f3a2cad`. Прошли восемь проверок. В мобильном рендерере пройден рейс с крейсерским ходом, креном, прыжками и посадкой. Проверены проекция в полёте, её выключение при обращении к терминалу, перераспределение шести единиц на правом экране и сохранение распределения после посадки. Ввод подавался программно. Проверка на Flip 2 отложена до зарядки. [Стекло и распределитель на Odin](docs/evidence/2026-11-21-canopy/README.md).

## 21 ноября 2026 — выдвижные панели мостика

На Odin 2 установлен Ship Home `319eb26c1a091c22`. Прошли восемь проверок. В мобильном рендерере повторён рейс туда и обратно с запросом площадки и посадкой. Программно проверены касание клавиш NAV и SYS при убранных экранах, переключение сторон, работа с модулем и возврат вперёд коротким нажатием Y из вложенного меню. Flip 2 разряжен. [Обзор и выдвижение панели на Odin](docs/evidence/2026-11-21-helm-drawers/README.md).

## 21 ноября 2026 — свет и отделка жилой палубы

На Odin 2 установлен Ship Home `6be2a86e868111ee`. На устройстве прошли восемь проверок, включая управление приборами, полёт, лифты и мастерскую. Рассеянный свет жилой палубы дополнен направленными светильниками у кресла, постели и рабочих поверхностей. Для пола у аквариума использован локальный анимированный рисунок света. Flip 2 оказался недоступен по SSH через сервер. [Кадры с Odin и сравнение отделки](docs/evidence/2026-11-21-cabin-veneer/README.md).

## 21 ноября 2026 — рейс между секторами

На Odin 2 установлен Ship Home `ca59180edb907737`. Прошли восемь проверок, включая управление терминалами с программной подачей ввода, перераспределение энергии, крейсерский ход, захват патрульного контакта, выдачу площадки, посадку в Prism Shoal, повторный вход в профиль и обратный прыжок. Полный рейс прошёл также в мобильном рендерере с программным касанием стекла правой консоли. Проверки старого маршрута, лифтов, гардероба и мастерской также прошли. Flip 2 не ответил через SSH-сервер. [Виды с капитанского кресла](docs/evidence/2026-11-21-captains-bridge/README.md).

## 21 ноября 2026 — островные моря и граница атмосферы

На Odin 2 установлен Ship Home `3cd2eeff5f3391d2`. Семь проверок прошли на устройстве с программной подачей ввода. Полёт между станцией и островом проверен в обоих направлениях. Отдельно проверены порядок появления облаков и дневного неба при боковом и вертикальном входе, посадка, выход на палубном лифте и возврат. Flip 2 на SSH через сервер не ответил. [Кадры моря и перехода из кокпита](docs/evidence/2026-11-21-island-seas/README.md).

## 21 ноября 2026 — атмосфера открытых островов

На Odin 2 установлен Ship Home `140d9672b24dad7f`. На устройстве прошли семь проверок, включая оба направления маршрута между станцией и «Садом эха», смену неба при подлёте, паузу, спуск через лифт и возвращение на борт. Ввод подавался программно. Панорама, берег и каскады сняты на Adreno 740. Flip 2 оказался недоступен по SSH через сервер, установка этой сборки и проверка на нём остаются открытыми. [Кадры и анимация](docs/evidence/2026-11-21-open-islands/README.md).

## 21 ноября 2026 — интерьер на двух портативках

На Odin 2 и Flip 2 установлен Ship Home `539ac4879d90e807`. На каждой портативке прошли проверки расстановки мебели, кокпита, полёта, обоих лифтов, примерочной, мастерской и контекстных подсказок. Ввод подавался программно. Кадры каюты, спальной ниши, аквариума и палубы выхода сняты мобильным рендерером. Сравнительный кадр сделан на рабочей станции при одинаковой камере до и после. [Вид от персонажа](docs/evidence/2026-11-21-ship-cabin/odin-walk.jpg) · [Спальная ниша](docs/evidence/2026-11-21-ship-cabin/odin-berth.jpg) · [Аквариум](docs/evidence/2026-11-21-ship-cabin/flip-water.jpg) · [Лифт](docs/evidence/2026-11-21-ship-cabin/flip-service.jpg) · [Вид пилота](docs/evidence/2026-11-21-ship-cabin/flip-helm.jpg).

## 21 ноября 2026 — тарелка на гравитационной подвеске

На Odin 2 и Flip 2 установлен Ship Home `8e01be4b676b980f`. На обеих портативках программной подачей ввода проверены взлёт, тяга, торможение, посадка, пауза, спуск на площадку и возврат в каюту. Мобильный рендерер снял движение колец на стоянке и выхлоп при разгоне. Между соседними излучателями 7,84–7,96 м. Шахта лифта остаётся свободной. [Стоянка](docs/evidence/2026-11-21-ship-gravity/flip-hover.jpg) · [Полёт](docs/evidence/2026-11-21-ship-gravity/odin-flying.jpg).

## 21 ноября 2026 — тарелка снаружи и изнутри

На Odin 2 и Flip 2 установлен Ship Home `4835781ceab4d976`. На обеих портативках проверены маршруты через лифт на станции и острове, смена профиля в пути и независимость камер хозяина и наблюдателя. Мобильный рендерер снял каюту, вид с острова и внешний корпус после взлёта на Adreno 740 и 650. Внешнюю сцену можно создать отдельно от каюты и профиля. Совместная сетевая сессия Ship Home пока отсутствует. Управление в проверках подавалось программно. [Лифт на Flip](docs/evidence/2026-11-21-ship-exterior/flip-aboard.jpg) · [На острове](docs/evidence/2026-11-21-ship-exterior/flip-island.jpg) · [Корма в полёте на Odin](docs/evidence/2026-11-21-ship-exterior/odin-stern.jpg).

## 21 ноября 2026 — выход на обеих стоянках

На Odin 2 и Flip 2 установлен Ship Home `f57771e3466a2942`. На каждой портативке Godot с программной подачей ввода провёл персонажа с жилой палубы на техническую, через отдельный выходной лифт на станцию и обратно. Тот же маршрут прошёл на острове. Проверены пауза в пути, блокировка выхода во время полёта и возврат в жилую каюту при смене профиля. Снимки сделаны на рабочей станции. Ручной проход с геймпадом остаётся открытым. [Лифт](docs/evidence/2026-11-21-ship-boarding/service-lift.jpg) · [Станция](docs/evidence/2026-11-21-ship-boarding/station.jpg) · [Остров](docs/evidence/2026-11-21-ship-boarding/orchard.jpg).

## 21 ноября 2026 — кокпит и первый маршрут в эгрегоре

На Odin 2 и Flip 2 установлен Ship Home `acc1bfffdb5b84ae`. На обеих портативках Godot прошёл маршрут «станция → остров → станция» с программной подачей управления. Проверены отказ при слишком быстром заходе, торможение, посадка, сохранение стоянки, возврат на палубу, пауза и столкновение с площадкой. На общем риге тест проверяет контакт обеих ладоней с рукоятками при нейтральном и крайних отклонениях с допуском 1,6 см. На рабочей станции проверены виды вперёд, вбок и вниз, смена аватара в кресле и захваченная мышь. Снимки сделаны на рабочей станции. Ручная оценка стиков и обзора на экране портативки остаётся открытой. [Посадка сбоку](docs/evidence/2026-11-21-ship-flight/seat.jpg) · [Управление](experiences/ship-home/README.md#flying-the-first-egregore-route).

## 21 November 2026 — Island counter and festival collectibles

Odin 2 ran Mika and Ren against disposable wallets. Mika built a 500-Spark beach counter. Ren rented it with a keeper. In Festival Park, Mika won and listed Honey Bear, and Ren bought it for 25 while Mika was offline. Her latest sale and prize ribbon survived reconnect. The production economy remains gated.

## 20 November 2026 — Bazaar 0.0.18

The native Bazaar test host on Odin 2 presented the current offer and returned to the
counter on cancellation. The reviewed asking price survives a lost reply and replay.
Both device labs remain separate from production. [SDK contract](sdk/BAZAAR.md).

## 20 November 2026 — trade on two handhelds

Mika on Flip 2 and Ren on Odin 2 completed a profile-item sale through the
separate native test hosts and an isolated Backend. Both handhelds run Bazaar
0.0.16. The installed system shells still use the production configuration.
Game-save custody and production checkout delivery remain open. [Acceptance](docs/BAZAAR.md).


## 20 ноября 2026 — игровые модули Godot SDK

На Odin 2 и Flip 2 во временном автономном проекте прошли проверки расчёта урона, расхода ресурсов, смены предметов и крепления к кисти. Проверены слайд, слайд с переходом в буллетджамп, тяга джетпака, возврат к обычному движению и воспроизведение всех трёх клипов на скелете SDK. На каждом устройстве также прошли 20 прежних проверок мотора. Ввод и воспроизведение проверены без вывода на дисплей. На рабочей станции дополнительно прошёл полный тест семи прежних анимаций. Модули подключаются в коде игры. [Руководство](sdk/GAMEPLAY.md) · [Кадры с рабочей станции](docs/evidence/2026-11-20-sdk-gameplay/mobility.jpg).

## 20 ноября 2026 — контекстные подсказки корабля

На Odin 2 и Flip 2 установлена версия Ship Home `923658ae95ba5a37`. На обеих портативках Godot прошёл проверки подхода к станции, входа и выхода, смены устройства ввода, обоих направлений лифта и подсказки в кресле пилота. События ввода подавались программно, без вывода на дисплей. На рабочей станции отдельно проверены печать, получение детали и окраска с тестовым инвентарём. Снимки сделаны из игровой сцены на рабочей станции.

[Подход к станции](docs/evidence/2026-11-20-ship-prompts/interaction.jpg) · [Фабрикатор](docs/evidence/2026-11-20-ship-prompts/fabricator-actions.jpg) · [Образы](docs/evidence/2026-11-20-ship-prompts/looks.jpg) · [Палитра](docs/evidence/2026-11-20-ship-prompts/colour.jpg)

## 20 ноября 2026 — интерьер Ship Home на Odin 2 и Flip 2

Ярлык корабля на обеих портативках указывает на отдельную сборку Ship Home `ba42574543d2418b`. На каждой проверены допустимость всей стартовой расстановки, проходы, перенос старой стандартной обстановки, сохранение личной расстановки, посадка, обзор и возврат на свободное место. Проверки запускались в отдельном профиле Godot без вывода на дисплей. Скриншоты сделаны на рабочей станции из игровой сцены.

[Вид из кресла](docs/evidence/2026-11-20-ship-cockpit/pilot.jpg) · [Интерьер](docs/evidence/2026-11-20-ship-cockpit/salon.jpg)

## 20 ноября 2026 — гардероб SDK, ревизия 16

Пакет содержит 23 модульные вещи. Проверены выбор обоих вариантов бриджей в гардеробе, сохранение в профиле и четыре причёски под двумя гоночными шлемами. На Odin 2 и Flip 2 во временном каталоге Godot загрузил оба варианта бриджей и розовый шлем и проиграл шаг, присед и посадку. Рендеры для сравнения сняты на рабочей станции. Проверка корабельной примерочной `tests/workshop.gd` прошла.

[Бриджи в движении](docs/evidence/wardrobe-20261120/breeches.jpg) · [Шлемы и отделка](docs/evidence/wardrobe-20261120/wardrobe.jpg)

## 20 ноября 2026 — примерочная на корабле

Корабельная примерочная открывает образы профиля. На площадке можно повернуть персонажа, надеть сохранённый комплект или заменить в нём отдельную вещь. Для напечатанных деталей доступна сетка цветов с предпросмотром по зонам. Проверки интерфейса на Odin и Flip выполнены во временных копиях с тестовым инвентарём. Запись образа проверена отдельно через хранилище профиля в тестах Qt. [Экраны примерочной](docs/evidence/2026-11-20-ship-workshop/README.md#примерочная).

## 20 ноября 2026 — время печати деталей

Фабрикатор показывает длительность до списания материалов, оставшееся время и готовые детали. Заказы действуют для профиля на всех устройствах, включая время вне игры. Длительность рецептов — от часа до суток.

## 20 ноября 2026 — награды, печать и окраска

Игровые сессии и подтверждённые достижения пополняют профильный инвентарь.
Фабрикатор печатает отдельные детали из картриджей по многоразовому блюпринту.
В примерочной цвет открывается для аккаунта, а отделка сохраняется на экземпляре вещи при продаже.
[Правила, проверка обмена и снимок примерочной](docs/evidence/2026-11-20-ship-workshop/README.md).

## 20 ноября 2026 — каталог фабрикатора

На Odin 2 и Flip 2 обновлено приложение Ship Home до `14bdc4a97d024fd7`. На обеих установленных копиях в Godot без вывода окна прошли проверки входа в каталог, 12 деталей, карточек материалов, управления с джоя и указателем, возврата в игру, а также регрессии студии, кокпита и внимания аватара. [Экраны фабрикатора](docs/evidence/2026-11-20-ship-fabricator/README.md).

## 20 ноября 2026 — жилая студия на корабле

Приложение Ship Home обновлено на Odin 2 и Flip 2 до `ed187fee1105e161`. В установленной версии автоматическим игровым вводом проверены примерка на текущем SDK-аватаре, лифт в обе стороны, мебель, кокпит и реакции на фабрикатор. Кадры получены из настольного Vulkan-клиента. Блюпринты и выдача результата крафта предстоят. [Снимки студии](docs/evidence/2026-11-20-ship-studio/README.md).

## 20 ноября 2026 — щёки и виски аватара

Общий пакет аватара ревизии 15 установлен на Odin 2 и Flip 2. Оболочка и клиент SDK загрузили прежние профили Ren и Mika. Исправлена форма перехода от глазницы к щеке. Проверены геометрия головы, все 14 стилей глаз и вид персонажей на обеих портативках. [Сравнение до и после и кадры с устройств](docs/evidence/2026-11-20-avatar-eyelids/README.md#щёки-и-виски-ревизия-15).

## 20 ноября 2026 — посадка глаз в профиль

Общий пакет аватара обновлён до ревизии 14. Проверка геометрии для всех 14 стилей учитывает движение зрачка по диагонали и высоту слоёв над кожей. [Сравнение анфас и в профиль](docs/evidence/2026-11-20-avatar-eyelids/socket-profile.jpg).

## 20 ноября 2026 — Взгляд аватара на активный объект

В SDK Godot и Qt реализовано направление взгляда и поворот головы. Home и профиль передают активную кнопку, Ship Home — доступную станцию. У общей модели 14 форм глаз, 14 выражений лица, 9 положений рта и 4 временные реакции. На Odin 2 и Flip 2 установлена локальная сборка 53. [Кадры и результаты проверки](docs/evidence/2026-11-20-avatar-eyelids/README.md#ревизия-13-на-odin-2-и-flip-2).

## 20 ноября 2026 — общий пакет аватара, ревизия 12

Обновлены область глаз и веки общей модели. Использованы существующие 14
вариантов глаз и их текстуры. Ревизия 12 установлена в общий каталог SDK на Odin 2 и Flip 2.
Оболочка и отдельный Godot-клиент загрузили сохранённых персонажей. [Снимки и проверка моргания](docs/evidence/2026-11-20-avatar-eyelids/README.md).

## 15 ноября 2026 — обзор Alpha 8 и два исправления

Подготовлен полноценный обзор настоящей системы: оболочка, Steam, Lobby,
Pokémon, общий персонаж, Crates, Bazaar и Ship Home. В ветке обзора
восстановлены палитры и исправлено сетевое имя после переименования.
Проверочная сборка Software 51 отделена от опубликованной Alpha 8 / Software 49.
[Материал, результаты и оставшиеся ограничения](docs/evidence/alpha8-overview-20261115.md).

## 15 ноября 2026 — Alpha 8 опубликована, OTA на двух устройствах

[Alpha 8](https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.8),
Software **49**, опубликована из `2da283bd`. Все ветки исходников объединены в
`main`; подписанная лента остаётся в `updates`. Backend обновлён, прежние три
аккаунта сохранены. Один вход Fluxer создаёт профиль с временным ником либо
восстанавливает прежний; сохранённые сессии старых установок тоже подхватываются.
Визард нового игрока предлагает ник и аватар. Добавлено уведомление OTA.

После публикации Odin и Flip скачали публичное OTA, применили его через Settings
и запустили Software 49; откат 48 сохранён. Odin сначала переведён с ручной
установки **той же версии 48** на управляемую. На нём применение задержало старое
сканирование сетевой библиотеки; потребовался штатный перезапуск с временным
отключением сканирования. Исходная настройка затем возвращена.

На Odin отключённая OS-сессия автоматически восстановилась через сохранённый
Fluxer: тот же Ren, серверное имя, прежний аватар и баланс, без браузера и
дубликата аккаунта. На Flip Fluxer был отключён ещё до проверки. Обычный вход
Mika через официальный сайт и подтверждение кода Flip выполнены без участия
владельца; OctoFox OS автоматически восстановил тот же серверный аккаунт.
Сохранённая новая сессия Fluxer проверена, профиль/аватар и данные Flip сохранены.
Два автоматических входа подтверждены сервером, игроков по-прежнему три.
Временные файлы очищены на обоих.

Проверены 430 актуальных нативных тестов, 215 серверных случаев, 99 проверок
упаковки и неизменённые QML-сценарии. Новая чистая установка Alpha 8 и физические
кнопки/тач не объявляются проверенными.
[Подробности, скриншоты и границы приёмки](docs/evidence/2026-11-15-alpha8/README.md).

## 15 November 2026 — ship entry delivered in the upper header

Private Software **48** combines the current Software 47 Bazaar shell with the
Ship Home entry. The saucer replaces the upper bell on **both Odin and Flip**;
the footer inbox remains. Actual header launch, own avatar, Save and exit and
footer notification checks passed with remote keyboard/pointer. Ship/Bazaar
assets and personal state were retained; Software 47 is the rollback. Physical
controls, Home/minimize/Quick Apps and sustained performance remain separate.
[Device screenshots and delivery evidence](docs/evidence/2026-11-15-ship-header/README.md).

## 14 November 2026 — warm ship applied to Odin and Flip

Installed standalone preview `34aa5da8b7518ad3` on both handhelds after the owner
resumed access. The ship now defaults to Godot's Vulkan Mobile renderer: it
removed the camera-dependent black patches observed on Odin's Compatibility
path while retaining the lighting and shadows. No shell/Bazaar, kernel or system
package changes. Apps launch, own avatar, walking, pilot seat/look/stand and
Save and exit passed with remote keyboard/pointer. Physical controls, sustained
performance and Home/minimize/return acceptance remain separate.
[Native captures, installation and cleanup evidence](docs/evidence/2026-11-14-ship-warm-devices/README.md).

## 14 November 2026 — warmer ship interior and integrated lighting

Reworked the standalone ship with smoother hull/ceiling geometry, oval portholes,
rounded console shells, warm ivory surfaces, sage/terracotta upholstery and
restrained wood inserts. Replaced radial floor triangles with a matte deck and
fine inlays. Added ceiling halos, frosted bulkhead lamps, task lights and pilot
optics, retaining the existing room-light/shadow count. Static ceiling geometry
batches separately, preserving the roof cutaway.

This is a **host-only visual revision**, on the isolated ship branch. Neither
handheld was accessed or changed: the owner explicitly paused device work.
Geometry/storage/collision and pilot checks passed on Godot 4.7.2. These checks
are not a handheld performance claim; flight and room-provider integrations
remain outside this visual pass. No Bazaar changes, release or OTA.
[Captures and verification](docs/evidence/2026-11-14-ship-warm/README.md).

## 14 November 2026 — pilot view and shared SDK locomotion

Opened the bow into a panoramic canopy, removed cockpit-side partitions and
moved the technical-space concept below deck. Angular consoles now surround a
single pilot chair. Sitting switches to first person; standing restores the chase
camera at a checked free position. Idle/walk/run consume the common Godot SDK
locomotion from `c45675a5`, replacing Ship Home's procedural walking code.

Standalone preview `c941fe3279ae760e` is installed on both Odin and Flip. Apps
launch, shared avatar, walking, seat/look/stand and Save and exit passed using
remote keyboard/pointer; both Godot test suites passed on ARM64. Existing shell
and Bazaar builds were retained. Home/minimize/return, physical pad/touch and
sustained performance acceptance remain open. No release/OTA.
[Evidence, screenshots and limitations](docs/evidence/2026-11-14-ship-pilot/README.md).

## 14 November 2026 — compact saucer layout and cockpit

Replaced the rectangular room plan with a single oval pressure hull, a shallow
curved ceiling and rooms that narrow toward the rim. The original 372 m² deck
becomes an approximately 102 m² polygonal footprint, before partitions and
fittings. Small chamfered, tapered windows replace full-height glazing. A pilot
seat enclosed by side consoles and an overhead instrument pod replaces the broad
control desk. The home keeps a galley/dinette, workshop, archive, cabin and wardrobe.

Shortened the chase camera and hide the avatar only when wall retraction would
put the camera inside it. Placement now checks the curved hull and all compact
door routes. Earlier preview layouts are preserved in their original directory;
this development deck uses independent per-profile `saucer-v2` arrangements.

Godot checks cover all starter furniture, four walk-through hatches, curved hull
and cockpit collisions, camera retraction, and persistence. Engine architecture,
cutaway and shared-avatar camera captures are recorded separately from handheld
acceptance. No Odin/Flip access, Bazaar changes, release or deployment.
[Evidence and screenshots](docs/evidence/2026-11-14-ship-compact/README.md).

## 14 November 2026 — Ship Home interior redesign

Reworked the first layout into a spacecraft with curved pressure-hull ribs,
framed hatches and metal deck plates. The panoramic window now has a curved
helm and pilot chair. Ivory panels, brass bands, blue inset lights and a ringed
planet borrow ideas from the existing Orbit profile background. Built-in lounge
seating and cabin furniture preserve the home functions. Fixed mixed-mesh
batching that could hide sections of the interior.

Godot physics/storage and geometry regression checks passed; seven actual
engine views were captured on the development server. No handheld access,
Bazaar changes, deployment or release. Flight controls and the previously
unfinished room functions remain unimplemented; final art and handheld
performance acceptance are still open.
[Evidence and screenshots](docs/evidence/2026-11-14-ship-redesign/README.md).

## 14 November 2026 — Ship Home development preview

Added a separate Godot third-person home with a panoramic lounge, workshop,
gallery, cabin and wardrobe. Original geometry and a procedural space view keep
room assets independent of the shell. Furniture placement, rotation, moving,
removal and undo persist per local profile. The shared SDK supplies the character;
disconnection clears its identity. The upper notification bell becomes a ship
entry; the lower inbox remains. Launches reuse the existing Apps path.

Native build, 63 interaction checks, Home/Settings UI traversals, Godot
physics/storage checks and installed-process open/duplicate/close checks passed.
This is a source/development preview, not installed Software or a public release.
Crafting, wardrobe actions inside the room and owned reward displays remain
unfinished, as do final art, handheld performance and compositor acceptance.
**Neither handheld was accessed**, at the owner's request; Bazaar is untouched.
[Evidence](docs/evidence/2026-11-14-ship-home/README.md) ·
[Run and controls](experiences/ship-home/README.md).
## 14 November 2026 — playable personal Bazaar frames

Private **Software 47 / Bazaar 0.0.10** is installed on Flip 2 and Odin 2.
Mika's card opens a beach island; Ren's opens a circular orbital station under a
glass dome. Each has one empty square, the existing SDK avatar/motor and normal
menu/return. Covers show the actual worlds. Purchases and multiplayer stay closed.

Native/ARM builds, 10 Bazaar and 20 Apps tests, UI checks and source world physics
passed. Both handhelds passed remote entry/movement/Leave for all three worlds,
with correct profile avatars and clean game logs. Personal data/preferences were
preserved; staging was cleaned and Software 46 / game 0.0.9 rollback retained.
Physical pad/touch and sustained performance remain separate acceptance.
Separate branches, no merge or public release. Reserve **48+** next.
[Evidence](docs/evidence/2026-11-14-bazaar-personal-worlds/README.md).

## 14 November 2026 — Mika and Ren Bazaar catalogue previews

Private Software **46** is installed on Flip 2 and Odin 2. The official island
stays fixed on the left; the scrollable right list now has individual Mika and
Ren cards with cover, owner, description, favorite and clear test/development
labels. Each opens its own full-screen preview. These are local presentation
samples, without invented visitors, ownership records or Sparks charges.

Native/ARM builds, 9 Bazaar tests, 20 Apps tests and light/dark compact UI checks
passed. Both devices passed remote directional selection, scrolling, both
previews, Back and official island launch/Leave. Profiles and game preferences
were preserved; task staging was cleaned. Software 45 and game 0.0.8 remain for
rollback. Bazaar 0.0.9 includes the previously delivered SDK gait correction.
Physical-stick/touch acceptance remains separate; personal playable worlds and
commerce remain in development. Separate branches, no merge or public release.
[Evidence](docs/evidence/2026-11-14-bazaar-player-cards/README.md). Reserve 47+ next.

## 14 November 2026 — gait correction delivered to both handhelds

Bazaar 0.0.9 now embeds the SDK gait fixes and 20% outer left-stick zone on
Flip 2 and Odin 2. The existing shell Software 45 was not replaced or restarted;
the shared helpers are compiled into the game. Remote movement, crouch/jump,
normal launch/return and log checks passed. Preferences and profile data checks
passed. Game 0.0.8 remains for rollback. Physical-stick feel remains owner acceptance.
[Delivery record](https://github.com/EriArk/crates/blob/codex/bazaar-world-20261114/games/bazaar/docs/response-evidence/README.md#delivered-on-flip-2-and-odin-2).
No merge, public release or spending activation; sequence 46 remains unconsumed.

## 14 November 2026 — movement response correction prepared

The shared Godot motor maps the left stick linearly with a 20% outer dead zone:
80% travel reaches full normal running speed. Partial movement chooses walking
from actual collision-resolved speed. Jog/sprint preserve their flight phase,
fixing the old foot correction that pulled the pelvis down throughout the stride.
20 motor checks, seven complete animation-state checks and an OpenGL comparison
passed. [Evidence](docs/evidence/2026-11-14-bazaar-gait/README.md).
This is source preparation, not an install: the owner paused handheld work.

## 14 November 2026 — Bazaar movement and card delivered

Private Software 45 and Bazaar 0.0.8 are installed on Flip 2 and Odin 2. The
shared Godot SDK supplies walk/run/sprint/crouch/jump; the game uses corrected
visitor/NPC proportions, a compact HUD and festival stalls facing the aisle.
The official Festival Park card shows the actual island. Native/source checks
and real-device remote movement, menu and return passed. Physical pad/touch and
sustained performance remain separate acceptance; personal settings and rollback
are preserved. [Delivery evidence](docs/evidence/2026-11-14-bazaar-movement/README.md).
## 14 November 2026 — live Bazaar read services

The existing Backend now runs the Bazaar world/offer and private profile-loot
read services (23 migrations). Festival Park is bound to the verified owner of
the Lobby Directory application, with twelve stable places and no weekly prices
yet. Spending remains disabled. No test loot, wallet grants or purchases were
made. [Deployment, rollback and verification](docs/evidence/2026-11-14-bazaar-live-reads/README.md).
The game read client is prepared in its separate branch; installed handheld
shells still lack the read bridge. Devices are on hold by owner instruction.
Recoverable game/profile transfers and trusted in-world checkout remain pending.

## 14 November 2026 — Bazaar launches from its own tab

Corrected the Apps-only delivery: **Online → Bazaar → Official Bazaar** now opens
island 0.0.7 and returns to the same card. Private Software 43 is installed on both
Flip/Odin, preserving their newer shell features and rollback. The internal preview
shortcut is hidden from the Apps grid. Payments and online realms remain closed.
[Source, tests and device evidence](https://github.com/EriArk/OctoFox-OS/blob/codex/bazaar-catalogue-20261110/docs/evidence/2026-11-14-bazaar-entry/README.md).


## 14 November 2026 — Crates layout and categories

The owner rejected the installed 2+4 overview as uneven and too small. Crates
now uses a 3×2 grid, consistent centred titles, wider near-front model renders
and tightly packed images. Opening pulls back to keep the lid visible; controller
navigation follows the three columns. The six categories are now What's New,
Workshop, Games, Apps, Games Tools and Addons/Extensions, with matching emblems
and contents. Legacy signed catalogues are regrouped without changing project,
package or installation identities; refresh cannot restore obsolete labels.

Native/ARM builds, 28 Crates tests and 9 signed-catalogue tests passed, along
with light/dark/open/back and normal catalogue UI scenarios. Private sequence
**42** (`c97825ea`) is installed on both Odin and Flip. All six categories opened
and returned correctly with remote pointer/keyboard input; real screenshots
confirm the larger grid and dock clearance. Personal databases and the PC exit
fix remain intact. Task staging/captures and superseded rollback were cleaned,
retaining sequence 41 for recovery. Physical-pad/touch and sustained performance
acceptance remain separate. [Evidence and screenshots](docs/evidence/2026-11-14-crates-grid/README.md).

## 14 November 2026 — approved artwork integration (#267)

The approved style now covers 12 genre and 10 series collections, all six Crates
and 31 photographed platforms. Stable collection artwork URLs and catalogue
navigation are preserved. Crates use pre-rendered model frames, with no live 3D
or idle animation. Collection PNG storage falls from 54.49 MiB to 0.30 MiB;
photographs and chest renders together add 7.93 MiB. This is an asset-size result,
not a frame-rate claim.

Sources, regeneration tools and per-file licences are committed. Native and ARM
builds passed, with 27 Crates and 32 Series tests plus light/dark/open/back UI
checks. Private sequence **39** (`4c5c2c36`) is installed on both Odin and Flip;
real 1920 × 1080 captures confirm sharp collection masks, platform photographs
and working catalogue return. Personal state and one working rollback remain;
temporary device artifacts were cleaned. [Dated evidence](docs/evidence/2026-11-14-art-direction/README.md)
records measurements and acceptance limits. The initial prototype-only entry below
is historical. Public Alpha 7 and Bazaar implementation are unchanged.

## 14 ноября 2026 — художественные образцы #267

Подготовлены три SVG-эмблемы коллекций, три варианта настоящего low-poly сундука
на основе Kenney CC0 (с отдельной крышкой/анимацией) и четыре скачанные фотографии
консолей Evan-Amos в public domain. Новые растровые ИИ-иллюстрации не генерировались.
Есть сравнение с текущим видом, интерактивный preview, исходники, лицензии и хеши.
Blender отрендерил закрытое/открытое состояния; Chromium — светлый и тёмный варианты,
включая коллекции 96 px. Изображения просмотрены, GLB/SVG и хеши проверены.

Это образцы для выбора стиля, не изменение установленного интерфейса: обе
портативки остаются на sequence 37, public Alpha 7 не менялся. Массовая замена,
серийные коллекции, все шесть категорий Crates, интеграция QML и измерения на
устройствах впереди. [Материалы, аудит и ограничения](docs/design/art-direction-267/README.md).

## 14 November 2026 — official community links

Settings → System → Credits now offers **AbyssTail website** and **Join our
Discord**, using the existing external-browser/Apps lifecycle. The page and
selected row survive browser minimization and close; opening failures stay visible
in Settings. New action strings use Qt translation hooks. Until a stable redirect
is available (`/discord` returned 404), Discord opens the official site's contact
section; its invitation was observed to lead to **AbyssTail** without joining.

Private Software sequence 37 (`5991c2b5`) is installed on Odin and Flip. Both ran
ARM64 binary `6639746c248d79766541db37b70430f2b27a01ca442f37d34f8e8c944853e816`.
Flip's managed receipt confirmed the first frame and retains sequence 36 for
rollback; Odin used the existing legacy update path with a profile/binary backup.
Live website/contact opening, minimize/reopen on Flip and close/return on both
preserved Credits focus. Remote navigation/pointer input and an InputPlumber Home
lease were used; this is not physical-controller or disconnected-network acceptance.
The native host passed 61 InteractionTests and 19 AppsTests. The isolated
960×540 UI probe passed controller/touch link selection, light/dark rendering,
visible browser failure, retry and Back/focus return; production ARM was built
separately and observed on both devices.
Both profile databases passed quick_check and retained adventure counts. The
previous PC exit helper fix remains installed. Task archives/cache/captures and
Flip's superseded sequence 35 were removed; working rollback and user data remain. Final free space: Odin 9.82 GiB, Flip 22.74 GiB.

Issues #262–265 were reconciled with later accepted decisions, keeping their
original specifications as history and their remaining acceptance open. Bazaar,
trading and economy implementation belongs to the owner's other active
conversation; none of that code was changed or merged. No public release/feed
was changed. #266 tracks the remaining physical/offline acceptance and future
stable Discord redirect.

## 14 November 2026 — corrected Proton exit reporting

Fixed a confirmed OctoFox supervisor error: a failed adopted Wine child no longer
overrides a successful UMU/Proton result. Real runner failures remain visible;
driver output goes to one bounded private log instead of the normal UI.
The system PC helper from `c6728a74` is installed on Odin and Flip. Twenty-one
PC checks passed on each; Quill's actual Home → Exit on Odin now returns cleanly.
Temporary device files were removed. Software stays at sequence 36; no public
release. [Evidence](docs/evidence/2026-11-14-pc-installer/README.md#follow-up-bounded-exit-fix).

## 14 November 2026 — Windows installer and internal storage

Private sequence 36 (`f318474d`) is installed on Odin and Flip. Installer launch
now keeps the shell and Cancel reachable until an owned window exists; 21 Apps
helper tests passed. Quill installed through the Odin UI, launched from its new
library card, minimized and returned through Quick Apps. Esync/Fsync overrides
were verified in a fresh Proton/FEX process and restored. Closing releases the
session but still displays a raw driver-log error; clean close acceptance and
Flip standalone installation remain open. Temporary build/delivery files were
cleaned on both: final free space is 10.11 GiB on Odin and 22.74 GiB on Flip.
Profiles, games, required runtimes and rollback were retained. Public Alpha 7
is unchanged. [Evidence and limits](docs/evidence/2026-11-14-pc-installer/README.md).

## 14 ноября 2026 — Apps и смена карты памяти

В исходниках: Steam-ярлыки из Apps используют игровой запуск/Home; запущенные
PC/Crates-игры отражаются в Quick Apps. Исправлены обычное сворачивание окна,
восстановление после сбоя обработчика и сохранение актуальных окон/диалогов.
Смена подключённой карты запускает обновление доступности и фоновое обнаружение
игр; общий кэш сохраняет карточки других носителей и их метаданные.
Установлена private Software sequence 35 (`7b7050ec`) на Flip и Odin; проверены
совпадающие бинарники, обработчики Apps и целостность баз. Ark и KWrite прошли
запуск/Home/сворачивание/Quick Apps/возврат/закрытие на обоих устройствах;
несохранённый документ сохраняет штатный диалог. Dead Cells через Steam,
Proton ARM64 и FEX прошла этот цикл на Flip. Физическая смена microSD остаётся
непроверенной. Sacred 2 дошла до меню на Odin, но показала проблемы отображения
и передачи фокуса при сворачивании; владелец выберет другую бесплатную игру
для проверки Windows-установщика. Публичный релиз не менялся.
[Проверки и ограничения](docs/evidence/2026-11-14-apps-storage/README.md).

## 13 November 2026 — handheld validation and launch compatibility

Both handhelds now run private Software sequence 34 (`52aec748`), with verified
existing data and Alpha 7 recovery. Three real game/Home/minimize/return cycles
passed on each: shell RSS after returns was 600–642 MiB on Odin and 516–535 MiB
on Flip, versus the observed Alpha 7 game samples of 788 and 608 MiB.
Device validation resumed on both handhelds. The first renamed candidate exposed
an exact-config mismatch before game launch: the branding change altered a
persisted RetroArch v1 comment. The correction retains the stable v1 identity and
accepts the exact renamed header without rewriting settings or weakening save
protection. Device acceptance and resource measurements are recorded in the
[hardware follow-up](docs/evidence/2026-11-13-game-resources/README.md#handheld-follow-up).
Repeated real Home openings also exposed retained overlay graphics; delayed
cleanup now covers those independent windows, while visible menus remain live.
Public Alpha 7 assets/feed remain unchanged.

## 13 November 2026 — shell memory during games

Hidden shell graphics and 3D previews now release their memory while session
state, saves, networking and separate game overlays stay alive. Background browser
pages can discard only during games and only when Chromium permits it; shared
keyboard input has an additional preservation guard. The colorful Home is unchanged.

Native software-OpenGL measurements reduced median hidden-shell RSS from
724.6 to 450.2 MiB (37.9%). Returning to the profile rebuilds graphics; first-frame
latency was 223–285 ms on that host. These initial measurements were source/host verification. The later handheld
follow-up above supersedes the earlier no-install state; no emulator FPS claim
or public replacement release is implied.
[Measurements, checks and remaining limitations](docs/evidence/2026-11-13-game-resources/README.md).



## 13 November 2026 — application and Setup branding

The native shell, first-run wizard, accounts, settings, notifications, game
windows, desktop/session entries and Setup now display OctoFox OS. New Setup
archives and launchers use the new name; legacy archives and Crates download
URLs remain supported. The backend migration changes only first-party shop
publisher labels, preserving offer IDs, prices and purchases.

Existing profiles, credentials, saves, package signatures and multiplayer wire
identities retain their compatibility names. Published Alpha 7 files are not
replaced. [Compatibility boundaries](docs/BRANDING.md) and
[verification](docs/evidence/2026-11-13-octofox-internal/README.md).


## 13 November 2026 — public rename

Public name changed from TrainerOS to OctoFox OS. Repository: `EriArk/OctoFox-OS`. Existing Alpha 7 artifacts and runtime identities are preserved. Website and Discord publication results: [rename evidence](docs/evidence/2026-11-13-octofox-rename/README.md).

## 11 November 2026 — English public documentation

Public Alpha 7 documentation now defaults to English: release/installation notes,
recovery, tester entry links, screenshot captions and documentation indexes.
Russian release notes and captions remain available through explicit language
links. The website's existing full-instructions URL remains the Alpha 7 release;
its published body is updated separately from this source commit. `INSTALL-EN.txt`
is a supplemental documentation asset, not a new installer build.

Documentation and links were reviewed; release binaries, signatures, checksums,
update manifests and device installations are outside this correction. Historical
engineering records are still Russian or mixed-language and are labeled in the
English index. This is not a translation of the entire engineering archive.


## 11 ноября 2026 — объединённая Alpha 7 на обеих портативках

[Alpha 7 опубликована](https://github.com/EriArk/TrainerOS/releases/tag/v0.1.0-alpha.7). Публичный канал проверен кнопкой обновления на Flip; система распознала установленную последнюю версию.

Ветка Bazaar объединена; покупки и посещение будущих миров остаются отключены.
На Odin установлена итоговая сборка с сохранением профиля. На Flip исправленный
Setup 31 прошёл установку одним запуском, сам открыл TrainerOS; визард завершён,
профиль подключён через Fluxer OAuth, существующая SD-библиотека обнаружена.
Advance Wars запущена и штатно закрыта на обеих портативках. После обычной
перезагрузки Flip вернулся в Home, профиль и узкий UFS workaround сохранились.
Для постов подготовлены 27 снимков: 15 экранов Odin и 12 экранов визарда Flip.
Сетевой геймплей, полный OTA apply/rollback и старый Iris-патч не засчитаны.
[Проверка и оставшиеся ограничения](docs/evidence/2026-11-11-alpha-release/README.md).

## 10 ноября 2026 — убрана перепаковка runtime на портативке

Setup использует подписанные OSTree commits напрямую вместо локального сжатия
KDE/Flathub в bundle. Убраны дублирующие проходы проверки и повторное планирование
после согласия обновить helper; код копируется через reflink с fallback.
Настоящие Flatpak install/update/recovery/remove прошли в контейнере без сети,
включая старые bundle journals и отказ при повреждении/отсутствии подписи.
На Flip повторный GUI-проход завершён: все 12 Flatpak commits совпали, journals
закрыты, Setup автоматически открыл визард TrainerOS. Проверено с временным
отключением UFS clock scaling; новый подписанный комплект 27/28 + runtime 27
подготовлен отдельно, его чистая установка и device OTA ещё не засчитаны.
Подтверждено: старое ядро Iris сохранено для отката, но **не активно** после
обновления Armada; перенос патчей видеокодека остаётся отдельным незавершённым
исправлением. [Состояние проверки](docs/evidence/2026-11-10-device-validation/README.md).

## 10 ноября 2026 — завершение Setup и видимые ошибки

После успешной установки/восстановления Setup автоматически переключает сессию
на TrainerOS. Лишний завершающий вопрос убран; предупреждение о сохранении
работы перенесено в начальное подтверждение. При отказе переключения установка
остаётся завершённой, а сообщение объясняет, как открыть TrainerOS.
Ошибка сохраняет окно прогресса с причиной; приватный журнал пишет отдельный
процесс запуска, который также сообщает об аварийном завершении установщика.
После перезагрузки Flip владельцем доступ восстановлен: старый Setup не завершил
установку, оба receipt отсутствуют; последний этап — подготовка KDE 6.10 (30m).
Исправление применено к Setup на устройстве; обычная ошибка и аварийный выход
тестового worker проверены на его экране. Повторная установка дошла до RetroArch
и встретила UFS clock-scaling блокировку ядра (kernel stacks сохранены).
Запрошена перезагрузка для проверки временного обхода. Автоматический вход
и device OTA пока не засчитаны. Полный комплект Software 25/26, runtime 26 готов.
[Проверка и состояние](docs/evidence/2026-11-10-device-validation/README.md).

## 10 ноября 2026 — возобновление аппаратной проверки и Armada

Обе портативки обновлены до Armada 20261110.066ecdc и проверены после
штатной перезагрузки. На Odin выявлена гонка автозапуска с upstream fixups;
добавлено явное упорядочивание перед выбором TrainerOS. Собран новый полный ARM64 Release
с WebEngine и последними UI-изменениями; подписан закрытый комплект Software
21/22 и runtime 24; затем подготовлен комплект 23/24 + runtime 25 с исправлением
автозапуска, проверенным reboot на Odin. По отдельному поручению Odin затем
обновлён на месте до нового UI: сохранены профиль/542 записи библиотеки, проверены
Chats, профиль, Browser/Files и Settings. Это не managed OTA. Setup
на Flip дошёл до подготовки KDE; окно живо, но SSH-команды не отвечают.
Финальная приёмка установки, нового UI и OTA ещё не заявлена. [Состояние и доказательства](docs/evidence/2026-11-10-device-validation/README.md).

## 10 ноября 2026 — компактный визард и регистрация с телефона

Профиль встроен в общую композицию первого запуска; обязательный экзамен кнопок
убран. Comfort содержит только тему и размер. Следом идут три необязательных
входа с объяснениями и QR официальной регистрации на телефоне. Локальный путь
по-прежнему завершается без аккаунтов, старый прогресс/PIN восстанавливается.
Состояния общения Fluxer и подтверждённого TrainerOS профиля не смешиваются.
[Реализация и проверки](docs/evidence/2026-11-10-wizard/README.md).
На портативки этот проход не установлен; после сообщения о перезагрузке Odin
ответил по SSH с работающим TrainerOS, Flip через сервер пока недоступен.

## 10 ноября 2026 — компактные всплывающие окна

New Collection уменьшен под три пункта. Power и Select в Apps используют
спокойные строки действий. Вложенные экраны Start заменяют его видимую панель,
сохраняя возврат. По последней поправке владельца оформление Home сохранено.
Сборка, Apps/Start UI-сценарии и реальные кадры проверены; на устройства не
устанавливалось. [Доказательства](docs/evidence/2026-11-10-popup-polish/README.md).
## 14 ноября 2026 — Bazaar 0.0.7 установлен на Flip 2 и Odin 2

По разрешению владельца добавлен **Apps → Bazaar (Alpha 0.0.7)** на обе портативки.
Проверены запуск, остров со своим SDK-персонажем, короткое перемещение, меню и
возврат в Apps. Текущие оболочки сохранены; их SDK пока не предоставляет
`bazaar.read`, поэтому серверные экраны остаются недоступными предпросмотрами.
Искры не списываются. Физическое управление и длительная игра — следующий
пользовательский тест. [Установка и границы проверки](docs/evidence/2026-11-14-bazaar-handheld/README.md).


## 14 ноября 2026 — Bazaar 0.0.7: контора и подготовка сделок

Добавлены игровая контора аренды, выбор 12 лотков, просмотр 12 NPC, экраны товаров
и THREAD. Сервер подготовлен для продавца за **100 Искр на каждую аренду**,
выставления/снятия лута и атомарной покупки с передачей владельца и квитанцией.
Официальный базар имеет настоящего владельца, отдельно от его личного базара;
он задаёт недельную цену и получает аренду. Три новых костюма намечены по **50**.
[Контракт и недоделанное](services/backend/bazaar-trading.md).

Игровые платежи, перенос из сейвов и выдача костюмов **не подключены**; кнопки
оплаты закрыты. SDK предоставляет только чтение. Нет публичного деплоя,
слияния или установки на устройства. Блюпринты, крафт и личный дом — будущая работа.


## 14 ноября 2026 — Bazaar 0.0.6: внешность и проверка NPC

Добавлены три вида зверожителей и пять оттенков кожи для людей. Исходные меши,
скелеты и одежда сохранены; замедлено резкое исходное приветствие Wave.
[Проверки 13 моделей, 35 вариантов цвета и сборок](https://github.com/EriArk/crates/blob/codex/bazaar-world-20261114/games/bazaar/docs/RESIDENT_APPEARANCE.md).
Отдельные ветки, без слияния/установки и траты Искр; проверка на устройствах впереди.

## 14 ноября 2026 — Bazaar 0.0.5: смешанное население

Добавлены одиннадцать людей, четыре зверожителя и шесть птиц: торговцы,
прохожие, приветствия/реакции на игрока и ограниченная по расстоянию активность.
Исходные CC0-модели и собственные анимации Quaternius сохранены.
[Доказательства и границы](https://github.com/EriArk/crates/blob/codex/bazaar-world-20261114/games/bazaar/docs/POPULATION.md). Поведение/world/OpenGL и Linux-выход проверены;
Windows/ARM64 экспортированы. На устройства не установлено, ветки не слиты,
торговля/Искры и каталоговый запуск не включены.

## 14 ноября 2026 — исправление деформации персонажа в Bazaar

В 0.0.4 исправлен перенос анимаций: исходная T-поза пака ошибочно накладывалась
на персонажа с опущенными руками. Локти и кисти уходили сквозь корпус. Согласованы
исходные позы, восстановлен половинный поворот вспомогательных костей плеча,
подключены пальцы. Модель и общий SDK не изменены.
[Сравнение и проверка](https://github.com/EriArk/crates/blob/codex/bazaar-world-20261114/games/bazaar/docs/ANIMATION_REPAIR.md).
Старые проверки движения кости не подтверждали качество деформации; новая
проверка воспроизводит дефект старого кода. Отдельные ветки, без установки/слияния.

## 14 ноября 2026 — полировка Bazaar и камера от третьего лица

В локальном прототипе 0.0.3 улучшены вход в парк, лотки, вывески и разные
интерьеры магазинов. Камера приближена к персонажу, учитывает стены и помещения;
FOV 75–105° с исходными 90° по горизонтали на 16:9. Добавлены читаемые подложки
интерфейса и локальные настройки FOV/звука фонтана.
[Реализация и доказательства](https://github.com/EriArk/crates/blob/codex/bazaar-world-20261114/games/bazaar/docs/POLISH.md).
Установка на консоли, запуск из каталога, сеть и торговля ещё впереди.
Расходы Искр закрыты; отдельные ветки без слияния и публикации каталога.

## 14 ноября 2026 — остров Bazaar и разделение районов

Фестивальные лотки перенесены в парк без окружающих домов; магазины с вывесками
и входами — на отдельную площадь. Остров соединяет рынок, город, сад и берег,
с местом для следующих функций. Добавлены клумбы, струи фонтана, рябь воды,
фонари и бесплатные анимации Quaternius на персонаже SDK. Из Pocket Golf
перенесены подход к рельефу, трава участками, небо/облака и дальняя дымка.
[Текущий объём и ограничения](docs/BAZAAR.md). В Crates — локальный прототип;
запуск из каталога, сеть и торговля не подключены. Расходы Искр закрыты.
Без слияния, публикации каталога, обновления Backend и установки на устройства.

## 14 ноября 2026 — первая прогулочная площадь Bazaar

В отдельной ветке Crates подготовлен игровой 3D-прототип: фэнтези-площадь,
фонтан, дома и лотки из бесплатных CC0-ассетов Kenney, персонаж общего SDK,
движение, камера, коллизии, пауза и поясняющие таблички.
Пройдены локальные проверки Godot/OpenGL на 800×450 и подключение/отзыв
персонажа через тестовый SDK-сокет. Экспортированы Linux x86_64/ARM64 и Windows;
проверен запуск Linux x86_64, остальные целевые устройства ещё не проверены.
[Исходники и доказательства](https://github.com/EriArk/crates/tree/codex/bazaar-world-20261114/games/bazaar).
Каталог TrainerOS пока сохраняет заглушки: управляемый запуск/возврат, сетевые
реальности и торговля ещё не подключены. Расходы Искр закрыты.
Без слияния, публикации каталога, изменения публичного Backend и установки на устройства.

## 14 ноября 2026 — серверное чтение инвентаря профиля

Подготовлены приватный API лута и общая схема для разных игр, подключён нативный
инвентарь. Есть загрузка частями, обновление, повтор после ошибки и проверка
владельца/ревизии; поздние ответы не попадают в другой профиль. Сетка 6×5 и
постоянная панель сведений сохранены. Переносы и выдача лута ещё закрыты.
191 серверный тест, нативная сборка, 4 целевых набора CTest и OpenGL прошли.
[Контракт](docs/PROFILE_INVENTORY.md) · [Проверки и снимки](docs/evidence/2026-11-14-inventory-server/README.md).
Отдельная ветка, без слияния, обновления публичного Backend и установки на устройства.

## 14 ноября 2026 — главная адаптера со стикерами

Вместо постоянного меню разделов — главная с крупными новыми иллюстрациями.
После выбора открывается рабочий экран; L2/R2 переключают соседние разделы,
Back возвращает к последней кнопке. Состав и арты задаёт адаптер, общая оболочка
не зависит от Pokémon. [Контракт и проверка](docs/ADAPTER_HOME.md).
Ветка базара; без слияния, установки и включения переносов или оплаты.
Нативная сборка, 6 целевых наборов тестов и OpenGL прошли. Старый общий
`qml_smoke` не прошёл: сохранены устаревшие ожидания системных маршрутов;
[границы проверки](docs/evidence/2026-11-14-adapter-home/README.md).

## 14 ноября 2026 — плотный инвентарь без перехода в карточку

Инвентарь переработан в сетку 6×5 с постоянно видимыми характеристиками справа.
Выделение мышью, касанием или геймпадом сразу обновляет сведения; Back возвращает
в профиль. В одной строке — поиск через общую клавиатуру, фильтр и сортировка
с сохранением выбранной вещи. Большие заголовки и отдельный экран деталей убраны.
Перенос и торговля по-прежнему недоступны; тестовые вещи не выдаются профилю.
Отдельная ветка, без слияния и установки. [Контракт](docs/PROFILE_INVENTORY.md).
Нативная сборка и 5 наборов тестов прошли; экранные сценарии инвентаря и базара
без предупреждений QML. [Снимки и проверка](docs/evidence/2026-11-14-inventory-density/README.md).

## 13 ноября 2026 — инвентарь профиля, первый экран

Добавлен бесплатный вход «Inventory» рядом с гардеробом, сетка вещей и подробная
карточка, подготовленная для покемонов из Emerald. В обычном профиле — честное
пустое состояние с отметкой разработки; тестовые вещи доступны только изолированным
проверкам. Перенос из сохранения, серверное хранение лута и торговля ещё недоступны.
Расходы Искр на базар остаются отключены. Отдельная ветка, без слияния и установки
на устройства. [Контракт и оставшаяся работа](docs/PROFILE_INVENTORY.md).

## 10 ноября 2026 — заглушки миров Bazaar и отключение расходов

Вместо входа в отсутствующие игровые миры — отдельные полноэкранные красочные
заглушки официального и личного базара, крупные предупреждения и описание планов.
Покупки базара/лотков и новая платная аренда отключены в клиенте и на сервере;
старые права и чеки сохранены. Каталог, навигация и бесплатный просмотр доступны.
Это заменяет включение платной подготовки из предыдущих записей. Отдельная ветка,
без слияния и установки на устройства. [Проверки](docs/evidence/2026-11-10-bazaar-preview/README.md).

## 10 ноября 2026 — покупка лотков за 500 Искр

Владелец созданного базара покупает обычный лоток за 500 Искр разово, затем
назначает недельную аренду. Покупка атомарно создаёт одно постоянное место;
повтор/перезапуск восстанавливает его без второго списания. Несколько лотков
покупаются отдельными подтверждениями. Используются прежний магазин и журнал
Искр. Размещение в игровом мире и торговля ещё не подключены. Отдельная ветка,
без слияния и установки на устройства. [Проверки и поставка](docs/evidence/2026-11-10-bazaar-stalls/README.md).

## 10 ноября 2026 — меню и серверная основа недельной аренды

Добавлены список торговых мест, недельная цена хозяина, подтверждение оплаты,
срок занятости и восстановление платежа после обрыва/перезапуска. Списание и
доход хозяина проходят одной транзакцией через прежний журнал Искр. Через 7 дней
место освобождается без удаления инвентаря. Покупка самих лотков и торговля ещё
не подключены; бесплатные места не выдаются. Отдельная ветка, без слияния и
установки на устройства. [Проверки и поставка](docs/evidence/2026-11-10-bazaar-rentals/README.md).

## 10 ноября 2026 — согласованы правила недельной аренды

Хозяин назначает цену за неделю; игрок оплачивает свободное место, Искры получает
хозяин. Срок — 7 дней с оплаты, затем место освобождается, товары сохраняются.
Это фиксация решения, без изменения кода и развёртывания; аренда и торговля
ещё не реализованы. [Правила](docs/BAZAAR.md).

## 10 ноября 2026 — карточки базаров и правила доступа

Подготовлены бесплатный выбор обложки/значка с предпросмотром и раздельные
настройки видимости каталога/входа. Владелец управляет запретами через существующие
профили игроков и список заблокированных; сервер проверяет владельца и версию.
Покупка права и создание позже сохранены. Живое исключение посетителя и игровой
вход требуют будущих сессий Bazaar. [Проверки и поставка](docs/evidence/2026-11-10-bazaar-cards-access/README.md).

## 10 ноября 2026 — сначала покупка права, создание позже

Покупка за 5000 Искр теперь только закрепляет право на один личный базар.
После неё можно выбрать «Позже», вернуться после перезапуска и бесплатно
создать базар с именем/настройками. Покупка не публикует пустую карточку.
Повторы и конкурирующие запросы создания возвращают один существующий базар;
неудача создания сохраняет купленное право. Это заменяет объединённый путь ниже.
[Проверки и поставка](docs/evidence/2026-11-10-bazaar-later/README.md).

## 10 ноября 2026 — создание базаров и серверная основа

Один личный базар за 5000 Искр через прежний кошелёк/покупки. Подготовлены
Create / My bazaar, подтверждение цены, восстановление операции, имя/описание,
видимость, настройки посетителей, бесплатное редактирование и конфликт версий.
Серверный каталог использует постоянные записи и проверенные права владельца.
API/worker развёрнуты на существующем сервере; 169 серверных тестов, 4/4 CTest
и Bazaar/Chats UI smoke прошли. Нативная сборка остаётся в отдельной ветке,
без установки на устройства и слияния.
Игровой вход, хосты/миграция, лотки и аренда ещё не реализованы.
[Контракт](services/backend/bazaar.md),
[проверки и фактическая поставка](docs/evidence/2026-11-10-bazaar-foundation/README.md).

## 10 ноября 2026 — каталог Bazaar в отдельной ветке

Подготовлена выбранная композиция: большая неподвижная карточка официального
фэнтезийного базара слева, прокручиваемая сетка игроков справа. Поиск, избранное,
сохранение позиции и выбор реальности после Enter используют нативную оболочку.
Реальные пространства, сетевой вход и создание за Искры ещё не подключены.
Без слияния в main, установки на устройства и замены Setup.
[Решение владельца](docs/BAZAAR.md),
[проверки и оставшаяся работа](docs/evidence/2026-11-10-bazaar-catalogue/README.md).

## 10 ноября 2026 — Wardrobe в углу сцены персонажа

В исходниках Wardrobe стал крупной круглой кнопкой с рубашкой в правом
верхнем углу окна персонажа. Нижняя плашка «YOUR CHARACTER / Make it yours»
и отступ под неё убраны. Прежние вход/возврат и управление сохранены.
[Проверки и ограничения](docs/evidence/2026-11-10-profile-wardrobe/README.md).

## 10 ноября 2026 — Chats: левая панель разделов

В исходниках верхние вкладки заменены панелью Search / Messages / Groups /
Communities / Friends с разделителями, крупными иконками и счётчиками. Личные
переписки отделены от групп; Friends показывает контакты и заявки с явными
действиями. Список и разговор остаются рядом. ↑/↓ выбирает раздел, A/→ входит,
B возвращает. Без установки на устройства и слияния Bazaar.
[Проверки и ограничения](docs/evidence/2026-11-10-online/README.md).

## 10 ноября 2026 — Online: общий список переписок и разговор рядом

В исходниках добавлена общая доступная с джоя/touch строка создания группы,
защита от повторной команды, общий статус соединения, видимые ошибки Lobby
и остановка фонового обновления скрытого каталога. Списки переиспользуются
при изменениях фокуса. Выбранный вариант №1 реализован: личные и групповые
переписки вместе, разговор справа, сообщества отдельно. + открывает новый
разговор / группу / поиск по перепискам; друзья без диалога находятся в выборе
получателя. Маршруты уведомлений и provider-выбор группы обновлены.
Bazaar ведётся отдельно; слияния и установки не выполнялись.
[Проверки и ограничения](docs/evidence/2026-11-10-online/README.md).

## 10 ноября 2026 — Browser / Files: курсор и меньше фоновой работы

Левый стик двигает мышь, правый прокручивает страницу; Confirm кликает, R3
открывает контекстное меню. Исправлен клик на локальном старте. Веб-навигация
не обходит весь DOM на каждом шаге, опрос поля ввода замедлен в простое. Скрытая
страница может замораживаться при посторонней paused-загрузке. Files отменяет
устаревшее чтение и готовит отсортированные строки в рабочем потоке.
[Проверки и ограничения](docs/evidence/2026-11-10-browser-files/README.md).
Без установки на устройства; подготовленный Setup из `dc378c7b` не заменён.

## 10 ноября 2026 — Apps: Home, Quick Apps и возврат

В исходниках убрана постоянная угловая кнопка внешнего приложения. Home открывает
Return / Minimize / Close application; возврат сохраняет исходный экран оболочки.
Quick Apps удерживает все живые приложения, включая избранное сверх текущей
ёмкости панели, и показывает состояние. Исправлены повторное открытие файла
в принадлежащем Apps окне и видимость ошибок запуска из Crates. Встроенный Browser
больше не считает скрытое окно оболочки передним.
[Объём, проверки и ограничения](docs/evidence/2026-11-10-apps-lifecycle/README.md).
Изменения не установлены на устройства. Ранее подготовленный Setup из `dc378c7b`
остаётся прежним и этих исправлений ещё не содержит.

## 10 ноября 2026 — Settings переработаны, установки приостановлены владельцем

System/Updates и общие настройки получили спокойные строки, перенос пояснений,
видимую прокрутку и согласованный фокус. В Updates одно действие по состоянию;
обслуживание — отдельно, подтверждение перезапуска начинается с Cancel.
Проверены все 18 страниц в Light/Dark, виртуальный контроллер и touch,
проверки Software Update и interactions. Это серверные проверки исходников,
не новая установка, физические кнопки или оценка скорости Flip.
[Интерфейс и проверка](docs/evidence/2026-11-10-settings-ui/README.md).

Предыдущие ошибки artwork smoke устранены в сценарии текущего Adapter:
повтор прошёл, изображения действительно декодируются. Исправлены ранний отказ
Setup при конфликте с legacy launcher, явные HTTPS feeds полного Setup и
имя кандидата. [Подготовка без установок](docs/evidence/2026-11-10-alpha-preparation/README.md).
Полный кандидат с новым Settings подготовлен: Software 19 → 20, runtime 23.
Подписи, HTTPS resume и 91 файл проверены; оба Software имеют одинаковый код
для будущего контролируемого OTA-прохода. Пакет 1 821 450 240 байт, не опубликован.
До явного возобновления владельцем Odin/Flip не изменяются; старая аппаратная
приёмка ниже остаётся историей, а не результатом этого прохода.

## 10 ноября 2026 — Alpha подготовлена, установка ещё не выполнена

ARM64 Setup и закрытый HTTPS-канал подписаны. Штатный updater на сервере
проверил подписи, возобновил полный download и сверил 90 файлов. Это контрольная
пара версий с одинаковым кодом, не публичный релиз и не устройство с принятым OTA.
Профиль Odin и rollback сохранены; до переноса legacy-установки он пропал из
сети. Flip также недоступен по SSH. Уведомление/apply/restart на устройстве и
чистая установка остаются открыты; старая установка Odin не изменена.
Дополнительный artwork smoke завершился с 22 ошибками, тогда как 28 изменённых
ресурсов прошли точную проверку. [Детали и границы проверки](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — OTA проверено, но не готово к использованию.** Odin работает как
Development build без Software manager; Settings сообщает о недоступности
обновлений. Оба публичных канала Beta/Preview возвращают 404. Фоновые уведомления
реализованы, 20 Qt и 83 Python checks прошли в изолированной среде (Python с
umask 077; при 0002 выявлена зависимость прав создаваемых файлов). Реальная
доставка уведомления и применение OTA на устройстве не подтверждены.
Владелец ограничил проверку игр запуском, multiplayer оставил на позже.
[Подробности](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — аппаратный доступ к Flip ожидается.** SSH через сервер также
останавливается до приветствия; владелец вне дома, multiplayer перенесён на позже.
На Odin Advance Wars запускается до заставки/меню mGBA; Mario Kart имеет
повреждённый ROM. Чистая установка и полная игровая приёмка не завершены.
[Фактические проверки](docs/evidence/2026-11-10-handheld-acceptance/README.md).

## 10 ноября 2026 — первая фоновая проверка Alpha

После подключения установленной системы первая фоновая проверка запускается
через 15 секунд; включение фоновых проверок также проверяет обновление сразу.
Загрузка и установка остаются явными действиями. Ключ нового Setup создаётся
атомарно с правами 0600 независимо от umask. 87 Python и 23 Qt проверки прошли,
включая фактическое срабатывание начального таймера без загрузки и выключенный
фон. ARM-поставка и OTA-проход на Odin ещё выполняются.

## 10 ноября 2026 — Alpha / Beta / Stable

По решению владельца каналы TrainerOS — `alpha`, `beta`, `stable`; текущая
разработка и выпуск идут только через Alpha. Preview исключён из нового
контракта. Setup выбирает Alpha; Beta/Stable пока не доступны для проверки,
скачивания и публикации. Настройки показывают их как будущие каналы.
Старые подписанные feeds не переименовываются, доверие/anti-rollback не обходятся.
Реализовано в исходниках: 86 Python и 22 Qt проверки прошли, полная x86 Release
сборка приложения успешна. Установленный Odin и прежние архивы Setup этим не
обновлены. Публикация Alpha и аппаратный OTA-проход остаются открыты.

## 10 ноября 2026 — компактная геометрия аватара

Загрузчик сохраняет только вершины, участвующие в треугольниках каждой части,
с точным переносом skin/morph данных. Для текущего аватара Odin это 147431
вместо 269487 вершин; исходные модели и утверждённое лицо не меняются.
Компактная геометрия собрана и установлена на Odin: RSS ниже примерно на 47–48 MiB,
CPU Home остался около 46–47% одного ядра. Следующее изменение передаёт в QML
только изменившиеся позы узлов; 9 AvatarScene checks прошли, аппаратная поставка
этой части не завершена. Setup 15/22 на Flip не принят: при загрузке RetroArch
остановились операции системного накопителя; удалённая перезагрузка не подтверждена.
Причина пока не доказана. [Подробности](docs/evidence/2026-11-10-handheld-acceptance/README.md).

## 10 ноября 2026 — Python media: проверка гибридного Vita

Упаковщик сохраняет внешнюю upstream-часть Vita и проверяет полноту локальной
части отдельно. Исправлен сбой упаковки до создания Setup; 4 + 4 focused checks
прошли. Это ещё не чистая установка на устройстве.

**10 ноября — runtime для обновлённой Armada готовится.** Setup 14/21 прошёл
загрузку эмуляторов, но остановился до активации из-за Python 3.14.10 вместо
закреплённого 3.14.8. На Flip все шесть окружений из прежних offline wheels прошли
установку, pip check и импорт native-модулей. Новый build-time план обновляет точные
interpreter fingerprints и связанные манифесты без ослабления admission. Чистая
установка пока не принята. На Odin проверены обычная SNES-партия, ввод/пауза
и выход через RetroArch; замеры выявили сохраняющиеся задержки Home и переходов.
[Проверки и числа](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — чистый Setup выявил удалённый upstream-файл.** Первый запуск
кандидата 13/20 через Firefox → Ark → Dolphin остановился до активации с HTTP 404
ARMSX2. Закреплён стабильный 2.9.3 вместо удалённого asset; новый файл скачан
и проверен по размеру/SHA-256. Замена требует точной прежней идентичности,
автоперехода на latest нет. Ошибка называет runtime, окно подтверждения предупреждает
о дополнительных загрузках. Подготовка нового Setup продолжается; чистая установка
не принята. На Odin Super Bomberman 2 запущен из Games до титульного экрана.
[Подробности](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — исправления полного окна Vita и управления вводом.** Vita3K запускается
с Qt frontend: SDL требует выбранную игру и не подходит для внутренней установки.
Служба окон принимает дочерний процесс настройки эмулятора от оболочки; посторонние
процессы не принимаются. Общий выбор геймпада пропускает служебные устройства
InputPlumber, включая fastrpc-adsp. Подготовка игр восстанавливает остановившуюся
службу окон. На Odin показаны полное окно Vita, его штатный процесс управления
вводом и возврат после WM close; физический Home ещё не подтверждён. Чистый Setup
на Flip, вход/импорт, gameplay, multiplayer и итоговая производительность остаются
в работе. [Доказательства и ограничения](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — продолжение аппаратной проверки.** После перезагрузки обе портативки
доступны. На Odin RPCS3 открыт из Games → Emulators и штатно закрыт с возвратом
в TrainerOS. Проверка Vita выявила недостающие APPDIR/APPIMAGE при запуске
распакованного AppImage: команда исправлена, standalone/game_preparation проходят,
новая ARM Release собрана. Доставка исправления и чистый Setup ещё проверяются.

**10 ноября — запуск эмуляторов из Games и аппаратная проверка (в работе).**
В исходниках Games → Emulators (L3) открывает существующую подготовку платформ
даже без импортированной игры. Там Open emulator / L3 запускает штатный интерфейс
обнаруженного эмулятора через прежний контролируемый процесс; это подходит для
внутренней установки игр в Vita3K/RPCS3. Back возвращает в Games.
Companion больше не пересылает каждое изменение состояния всей оболочке;
диагностический режим дополняет замеры состоянием загрузчика и счётчиком сигналов.

Flip обновлена до Armada 20261109.3e75201 и загрузила установленный TrainerOS
после перезагрузки из Desktop. Проверенные копии профилей и загрузочных настроек
сохранены также вне устройства. ARM Release и подписанный Setup 11/18 готовы.
Прежний TrainerOS удалён штатно, профиль отложен. При загрузке нового архива через
Firefox Flip пропала из сети до запуска Setup; причина пока неизвестна. Чистая
установка, вход, импорт, игры, мультиплеер и итоговые замеры ещё не приняты.
Odin получила новую оболочку поверх старой установки с сохранением профиля;
Home и новый вход Emulators показаны. Её SD-карта задерживает сканирование
и завершение сессии, поэтому запуск эмуляторов и корректный reboot пока не приняты.
После утраты Windows создан новый ключ Software; старый публичный ключ сохранён
для прежнего комплекта восстановления. Автоматическая смена доверия старого OTA
не объявляется. [Ход проверки и ограничения](docs/evidence/2026-11-10-handheld-acceptance/README.md).

**10 ноября — проверка готовности ROM и переход к настройке (исходники).**
После импорта открывается Game setup: файл, выбранный runtime и описанные
обязательные BIOS проверяются без запуска игры. Доступны Play / исправление /
Check again / Done; после подготовки или выбора нового файла проверка повторяется.
Неописанные native-требования честно показываются как Setup needs review.
Онлайн-файлы Nintendo не блокируют обычную игру. Sega CD / Neo Geo CD используют
существующую проверку BIOS и направляют к подготовке, а не переустановке runtime.

В Game preparation добавлен Emulator setup для обнаруженных runtime: штатное
окно с существующим управлением Apps, личным окружением эмуляторов и возвратом
к проверке. Пользовательские команды не угадываются и не переписываются.
Новые импорты PS2 больше не принимают .elf/.ciso/.dump/.irx; старые записи и файлы
сохранены. PS3/Vita всё ещё требуют специальных входов; автоматического создания
.psvita и универсального импорта игровых пакетов нет.

Проверено на Linux x86_64 в изолированном серверном стенде: полная сборка,
7 CTest-наборов (emulator_refresh, standalone, collection, retroarch, interactions,
series, game_preparation), **317 успешных проверок, 0 ошибок, 5 явных пропусков**
(4 native package/game fixtures, 1 отдельный avatar pack). UI-импорт: 3/3,
светлая/тёмная тема, формы 912×354 и 752×280; три состояния результата и
прокрутка длинных требований на компактном экране. Снимки проверены визуально.
Тестируются реальные границы регистрации/проверки/дочернего процесса с
синтетическими файлами; это не проверка эмуляции коммерческих игр.

**Недоделано:** новая сборка не установлена на Flip/Odin; штатные окна настройки,
реальные игры и чистый путь Setup → Import → Prepare → Play → Home/Exit → relaunch
на устройствах ещё не приняты. Нативная готовность firmware не проверяется
универсально. [Текущее поведение и границы](docs/EMULATOR_DISCOVERY.md).


**10 ноября — Communication с контроллера и первоначальный аудит запуска ROM.**
Выявленные ниже ошибки форматов PS2 и переходов к настройке исправлены
последующим изменением выше; прежние результаты тестов сохранены как история.
B из основного списка Messages / Communities / Discover переводит фокус на вкладки;
←/→ переключают вкладки, A/↓ возвращают в содержимое. Диалог, каналы сообщества,
предпросмотр, меню и клавиатура сначала закрывают свой уровень. L2/R2 сохраняют
верхний слой Online; строка вкладок получила явную рамку фокуса и подсказку B.

Запуск после импорта использует существующие AdapterRouter и LaunchPreparation:
выбор установленного runtime, проверку файла/эмулятора и прежний процесс запуска.
Импорт не подтверждает готовность платформы. Выявлено несовпадение реестра PS2
с ARMSX2: .elf/.ciso/.dump/.irx можно зарегистрировать, но standalone их не принимает.
PS3 здесь принимает SELF/ELF, Vita — .psvita; универсальной установки игровых
пакетов этим импортом нет. BIOS/firmware импортируются в Settings → Library →
Game preparation, но общий мастер native firmware ещё не интегрирован для всех
standalone-эмуляторов; часть ошибок runtime ещё предлагает Desktop Mode.
Проверено на Linux x86_64: сборка и 6 CTest-наборов (social, interactions,
standalone, retroarch, emulator_refresh, game_preparation), 482 успешных проверки.
Сохранены 5 явных пропусков: 4 сценария с отдельными native packages/играми и
1 с avatar pack. Новый тест связывает реальный picker, регистрацию, router и
LaunchPreparation; эмуляция игры подменена приёмником команды, не заявлена как
проверенная игра на железе.
UI Communication проверен в полной оболочке на 1280×720 и 960×540; снимки
показывают фокус и подсказки. Полный Online smoke остановлен лимитом 110 секунд:
после разделов общения сценарий ждёт отсутствующий avatar pack на шаге 37.
Это не успешная приёмка всего Online/Profile smoke.
Приёмка новой сборки на устройствах и чистого Setup остаётся открытой.


**9 ноября — импорт ROM из Games и Crates в Apps.** На корневом экране Games
R3 и кнопка Import ROM открывают выбор файла → платформу/название → подтверждение.
Используется существующая библиотека: хранится ссылка на исходный файл, без
копирования; проверяются тип файла и повторное добавление. После импорта фокус
возвращается к платформе. Внутри списка игр R3 по-прежнему меняет вид.
Apps: Apps / Crates / Browser / Files; Online: Lobby / Bazaar / Chats.
Старые ссылки Online/Crates и сохранённая навигация переходят в Apps.
Проверено на Linux x86_64: сборка, CTest interactions/experience/crates_showcase/
collection/series (5/5), UI-импорт в светлой/тёмной теме 912×354 и 752×280,
полный Crates smoke в оболочке. Один прежний avatar-test пропущен без отдельного
asset pack; UI-стенд не включает часть ресурсных иконок.
Проверка новой сборки на портативках и повторный чистый цикл установки через
интерфейс ещё не выполнены.


**4 ноября — Setup получает закреплённые оригинальные пакеты автоматически.**
Добавлены проверенные upstream AppImages, 10 точных Flathub commits и Vita3K
без перепаковки его runtime; наши мультиплеерные компоненты, PPSSPP и прежний
Dolphin сохранены в комплекте. Cemu закреплён на проверенной стабильной 2.6-4.
Исходники и тесты готовы; новый полный цикл на Flip и публикация ещё впереди.
Это не заменяет приёмку прежнего Software 9/runtime 16.
[Реальные загрузки, проверки и порядок выпуска](docs/evidence/2026-11-04-upstream-installer/README.md).

**4 ноября — исправлена source-идентификация Eden.** Настоящий embedded build
`58c1e20ee5` совпадает с upstream v0.2.1; исходники собраны. Ранее принятый
40-значный hash оказался данными эмулируемой прошивки. Бинарники не менялись.
1668 Flatpak source archives проверены; Git/packaging dependencies ещё собираются.
[Доказательства и оставшееся](docs/evidence/2026-11-04-source-final/README.md).


**4 ноября — чистый цикл Setup пройден на Flip.** Production-signed Software 9 /
runtime 16 (`77d12791`) установлен одним процессом из пустого private root, без
ручного ремонта и повторного запуска. Кнопка Setup открыла standalone-сессию;
мастер → Home → NES Pong → штатный выход → Restart → автоматический Home пройдены.
76 cores, 6 Python environments и 12 private Flatpak refs проверены. До сброса
проверены обычный откат 8/15 → 7/14 и удаление; 36 личных файлов сохранились,
прежние профили отложены с проверенной копией. Odin не менялся.
Это приёмка установки, не физическая/сетевая сертификация всех игр.
Публичная загрузка GitHub и финальные source/notices ещё в работе; релиз не опубликован.
[Доказательства](docs/evidence/2026-11-04-installer-final/README.md).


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
[Проверки и состояние](docs/evidence/2026-11-04-avatar-resources/README.md).


**4 ноября — исправлены VirtualJaguar и вложенные исходники Setup.** Новый Jaguar
собран из точного upstream с сохранённым patch/build record, проверен на Flip,
включая загрузку состояния прежнего ядра. В runtime 14 заменено одно ядро;
предыдущие 18 замен и их source kits сохранены. Обе копии application source
проверяются Setup и больше не содержат отдельных файлов геометрии аватара.
54 теста прошли на Windows и Linux. Новый source bundle охватывает 76/76 cores;
это не закрывает внешние build dependencies/notices и runtime-упаковку моделей.
Runtime 13 → 14 установлен через GUI на Flip: 76 cores сверены, 31 контрольный
личный файл совпал, предыдущий набор и 19 старых core blobs сохранены. Оба аудита
`ready`, установленный Jaguar прошёл тестовый запуск, Home визуально подтверждён
и health — `first-frame-confirmed`. Odin не менялся; фактический rollback не
выполнялся. Полный Setup 3,45 ГБ собран и перечитан.
[Состав, проверки и границы](docs/evidence/2026-11-04-release-source-repair/README.md).
Изменения и доставка: [2f3ce380](https://github.com/EriArk/TrainerOS/commit/2f3ce380).

Предыдущая очередь «восстановить VirtualJaguar dirty diff» заменена новой сборкой;
исторические результаты ниже сохранены. **Следующий результат:** incorporated
pack/cache моделей с совместимыми потребителями, оставшиеся внешние source/notices,
затем публичный комплект GitHub/OTA. Публичного выпуска пока нет.

**4 ноября — новые cores включены в Setup и установлены на Flip.** Подписанный runtime
sequence 13 заменяет 18 ядер; остальные 58 и 72 файла описаний сохранены. Полный
Setup 3,70 ГБ собран/проверен. Новый source bundle связывает 76/76 upstream inputs
с фактическим компонентом; review всех build dependencies/notices ещё не закрыт.
Обновление 12 → 13 через GUI завершено: оба аудита `ready`, 31 личный файл совпал,
предыдущий набор и 18 старых core blobs сохранены. Установленный PCE загрузил
тестовое состояние прежнего ядра; возврат в standalone Home и first-frame health
подтверждены. Фактический rollback и повторная чистая установка не выполнялись.
27 тестов прошли на Windows и Linux. Публичного release/OTA пока нет; Odin не менялся.
[Артефакты, установка и ограничения](docs/evidence/2026-11-04-core-promotion/README.md).
Реализация и доставка: [`f2169729`](https://github.com/EriArk/TrainerOS/commit/f2169729).

Ниже сохранена история до продвижения: её утверждения «ещё не установлено» и
очередь native/упаковки заменены результатом выше. **Далее:** VirtualJaguar dirty
source, остальные зависимости/notices и упаковка моделей, затем финальный
публичный комплект/GitHub/OTA. Экспериментальные игровые маршруты не стали новым
блокером альфы; повторять уже пройденные проверки без причины не требуется.

**4 ноября — кандидаты проверены в RetroArch на Flip.** Native ABI пройден для
18/18; для 10 ядер дополнительно проверен запуск машины/игры/demo. Исправлен
реальный отказ AppleWin после переноса из build tree, собран новый бинарник и
пакет кандидатов. PCE/WASM-4 прошли тестовое state save/load, PCE — загрузку
состояния прежнего ядра и ограниченный loopback netplay с одинаковыми и разными
сборками. Vulkan AppleWin и GL Vircon32 проверены через GPU без вывода на экран.
11 guard-тестов прошли на Windows/Linux. Старые cores и личные настройки Flip
сохранены; это не установленное обновление и не доказательство интернет-игры.
Восемь оставшихся игровых маршрутов явно экспериментальны, без нового требования
проверить все игры до альфы. Далее — новый core component/source binding и
подписанный Setup с откатом, затем оставшиеся материалы выпуска.
[Проверки, найденная причина и обновлённый архив](docs/evidence/2026-11-04-core-native/README.md).

**4 ноября — собраны кандидаты для оставшихся 18 cores.** Все 18 имеют закреплённые
исходники, ARM64-бинарники и успешную проверку загрузки/ABI под QEMU. Добавлены
cross-build recipes, проверка входов/выходов и отдельный пакетировщик; устранены
ошибки build tools и неявного связывания math/udev. Комплект 158 МБ содержит
исходники, бинарники, журналы и toolchain inventories; все вложения прочитаны.
7 guard-тестов прошли на Windows и Linux. Это новые кандидаты, а не восстановленное
происхождение прежних файлов: установленный набор, Setup и 58/76 старых source
bindings сохранены. Следующий шаг — private RetroArch на Flip и продвижение
проверенных кандидатов в новый recoverable runtime generation.
[Артефакт, 18 результатов и границы](docs/evidence/2026-11-04-core-rebuild/README.md).

**4 ноября — дополнены исходники RetroArch.** Точные upstream inputs установлены
для 58 из 76 cores: добавлены MAME, ScummVM, Stella, Cemu, TIC-80, FBNeo, Fuse и
Game & Watch. Ещё 8 capsules собраны с Git-зависимостями; всего в реестре выпуска
78. Новый core-source комплект 1,87 ГБ содержит 55 уникальных архивов, наши патчи
и notices; все 121 вложение прочитано повторно. 21 проверка упаковщиков прошла
на Windows, реальный архив собран и сверен на Linux. 18 неизвестных inputs,
VirtualJaguar dirty diff и полный build/dependency review остаются открытыми.
Все бинарники/портативки сохранены; публичного выпуска пока нет.
[Артефакт, покрытие и точный остаток](docs/evidence/2026-11-03-core-sources-followup/README.md).

**3 ноября — доставка большого Setup и исходники.** Подготовлены GitHub-части с
закреплённой описью, докачкой, проверкой целого архива и переходом в обычный Setup.
Кандидат 3,55 ГБ сохраняет Software/runtime/подписи; заменён только source archive,
из которого исключена отдельная геометрия аватара. Оригиналы и внешний вид сохранены.
Добавлены точные upstream capsules Azahar/melonDS/RPCS3, всего 27. Прошли 88 Linux-
проверок и локальная серверная сборка/распаковка настоящего большого архива.
Это подготовка доставки: публикации GitHub/OTA и новой установки на портативки нет;
source/build зависимости и упаковка лицензируемых моделей ещё не завершены.
[Артефакты, проверки и ограничения](docs/evidence/2026-11-03-release-delivery/README.md).

**3 ноября — hybrid Setup установлен на Flip.** GUI-обновление активировало runtime
sequence 12 и действительно скачало закреплённый DuckStation с GitHub. Все семь
AppImage имеют правильные хеши и права запуска; Software/runtime audit без ошибок.
28 проверенных личных файлов сохранились побайтово, предыдущее поколение оставлено.
Flip возвращён в отдельную сессию: Home виден, private runtime-home и boot default
подтверждены. Проверен вход в выбор мультиплеера из игры, новый матч не проводился.
Владелец уточнил: неполный функционал допустим для альфы, завершение всех сетевых
режимов не является условием выпуска. Odin не менялся; публичного выпуска нет.
[Установка и границы](docs/evidence/2026-11-03-hybrid-runtime/README.md#доставка-на-flip--последующий-проход-3-ноября).

**3 ноября — закреплённые сетевые версии и hybrid runtime.** Добавлена автоматическая
загрузка точного официального DuckStation во время Setup: asset ID/размер/SHA-256,
продолжение обрыва, подготовка до транзакции. Реальная загрузка 87,9 МБ совпала с
текущей сборкой. PS1 netplay остаётся PCSX-ReARMed; 126 остальных файлов runtime
сохранили идентичность. Новый runtime archive 3 017 103 360 байт собран и проверен.
Исправлены executable permissions AppImage в сборщике и установке старых кандидатов;
на Flip чтением подтверждена проблема DuckStation/eden/rpcs3. 49 Linux-проверок
прошли. Полный Setup 3 947 827 200 байт собран с подписью; независимая проверка 72 bootstrap
файлов и вложенных архивов прошла. На момент сборки Setup/runtime ещё не был активирован
(последующая доставка на Flip описана выше);
все платформы не объявлены готовыми.
[Версии, маршруты и очередь](docs/MULTIPLAYER_RELEASE_MATRIX_RU.md),
[артефакты и проверки](docs/evidence/2026-11-03-hybrid-runtime/README.md).

**3 ноября — уточнено происхождение Cemu/ARMSX2 и ограничение DuckStation.**
В реальном Cemu найден `cee557d`, подтверждён upstream commit; ARMSX2 привязан
к `90126bdfea`. Собраны ещё две source capsules и отдельное проверенное дополнение
160 849 920 байт. Всего теперь 24 upstream-архива; старый комплект сохранён.
Лицензия/README точной версии DuckStation относит преднастроенные пакеты к
модификациям: состав публичной поставки требует решения владельца либо отдельного
разрешения. Ничего не исключено и не опубликовано; портативки не менялись.
[Подтверждения и варианты](docs/evidence/2026-11-03-appimage-provenance/README.md).

**3 ноября — исходный комплект для установщика.** На сервере собраны 22 архива
закреплённых upstream исходников с вложенными Git/LFS-зависимостями (286 деревьев),
а также 305-файловый Python/source/notices supplement. Единый исходный архив
2 024 867 840 байт собран с recipes из `369e4087`; все 48 вложений повторно сверены.
17 целевых проверок прошли
на Windows и Linux. Зафиксированы точные Flatpak manifest inputs и метаданные
семи AppImage; source/license вопросы Cemu, DuckStation, остальных готовых ядер,
библиотек и моделей остаются открытыми. Установленные оболочки/runtime не менялись.
[Результат и оставшиеся шаги](docs/RELEASE_SOURCE_BUNDLE_RU.md).

**3 ноября — все проекты Crates обозначены Alpha Preview.** Серверный подписанный
каталог 43 помечает все 18 игр, приложений и модулей в названиях и описаниях;
прежние «alpha/альфа» заменены единым обозначением. Обновлены также отображаемые
названия 81 записи пакетов. Версии, архивы, SHA-256, совместимость и состав
каталога сохранены. Публичные snapshot/delta и подпись проверены штатным клиентским
User-Agent. [Результат](docs/evidence/2026-11-03-crates-alpha-preview/publication.json).
Пометка приходит при синхронизации Crates; установки и проверки на портативках
не выполнялись. Исходный каталог и правила публикации сохраняют это обозначение.

## 3 ноября — ScreenScraper для чистой установки и опись выпуска

Подготовлено разделение поставляемого доступа приложения и личного аккаунта.
Упаковка отказывается принимать личные поля; публичный publisher требует доступ
ScreenScraper в подписанном Software. Сохранён приватный формат для отката оболочки.
Прошли 40 результатов QtTest ScreenScraper на ARM64 и 34 Python-проверки
упаковки/установщика. Production `2a6c9c9b` установлен через GUI Setup на Flip:
вход ScreenScraper с developer-полями только в пакете получил Connected и квоту.
Личный аккаунт сохранён, аудит Software ready, отдельная сессия/default сохранены.
Полный кандидат 08 собран; целиком с нуля он повторно не устанавливался.
Опись фактического автономного набора отделяет хеши бинарников от наличия полных
исходников и лицензий. Для всех 38 wheels скачаны точные sdist с проверкой хешей
PyPI; состав встроенных native-зависимостей проверяется отдельно. Публичной публикации нет.
[Контракт](docs/SCREENSCRAPER.md), [доставка](docs/evidence/2026-11-03-isolated-install/README.md).


## 3 ноября — отдельная сессия и вход в сервисы

TrainerOS теперь выбирается загрузочной сессией при первой системной интеграции
Setup, включая обновление прежнего управляемого кандидата. Повторные обновления
не навязывают выбор заново. Загрузочный override входит в журнал установщика;
удаление возвращает Desktop, если ещё выбран удаляемый TrainerOS. Изменённые
извне файлы сохраняются. Реализация: `51609aeb`, `6638face`.

На Flip обновлённые компоненты установлены через GUI Setup. Настоящая перезагрузка
подтвердила отдельный TrainerOS: Home без Plasma, первый кадр 19:15:01. Возврат
Start → Switch → Desktop завершился нормально, без оставшейся блокировки runtime.
Прежний перезапуск SDDM обрывал выход; теперь приложение и launcher завершаются
штатно. 43 Linux-проверки SessionDesktopTests/SoftwareInstallationTests прошли.

В отдельной сессии выполнен OAuth-вход в серверный аккаунт Mika через сохранённую
браузерную сессию Fluxer. Подтверждены автоматический возврат и прежний серверный
баланс 100000 тестовых Искр. Новый ввод пароля Fluxer этим не проверен.
Patreon остаётся непривязанным. Для проверки восстановления ScreenScraper и
RetroAchievements возвращены только прежние личные credentials/token из резервной
копии; они не входят в установщик или Git.

Вход в чаты выявил смену официальной пары discovery на `https://fluxer.com/api`
и `wss://gateway.fluxer.com`. Правка `6358643e` допускает обе проверенные пары,
сохраняя закреплённый API alias и отказ для посторонних адресов. `d67ef944` также
предотвращает переключение окружения при открытых приложениях: сначала их нужно
закрыть через Quick Apps, сохранив документы.

Правки собраны без тестового кода и установлены через GUI Setup на Flip
(`2434f41f`, Software `prebeta-isolated-validation.4`). Вход в чаты через браузерный
код прошёл и сохранился после штатного выхода в Desktop и возврата. С открытым
Firefox переход остановлен подсказкой; после закрытия браузера выход нормальный,
блокировка runtime снята. ScreenScraper подключился через Settings, восстановленный
токен RetroAchievements принят сервером, Steam восстановил онлайн-профиль.
Это проверка восстановления учётных записей, не нового ввода всех паролей.
Полный автономный кандидат 07 собран с теми же исходниками; повторная установка
всего архива с нуля не выполнялась. Odin не менялся. Публичного выпуска пока нет.
Далее: доставка developer-доступа ScreenScraper чистой установке, source/license
inventory и подготовка публикации GitHub/OTA. [Доказательства](docs/evidence/2026-11-03-isolated-install/README.md).


## 3 ноября: изолированный установщик — в работе

В исходниках реализованы собственные эмуляторы и отдельные данные рядом с EmuDeck.
Предыдущий кандидат с миграцией общих каталогов отменён. Прошли 24 проверки runtime,
ARM64 сборка, Qt-проверки и реальная проверка отдельного Flatpak HOME.
Production `3f8c0dbc` и новый автономный архив собраны. Полный стендовый цикл
прерывания/продолжения, повторной установки, обновления, отката и удаления прошёл;
личные данные и посторонняя установка Flatpak сохранились. Flip переведён в Armada
Desktop; копии сохранений на microSD и компьютере проверены. После перезагрузки
владельцем журнал подтвердил перенос библиотеки и очистку пользовательского ПО;
прежние системные helpers и эмуляторы также удалены. Первый GUI Setup выявил
ошибку определения диска при `composefs`. Исправление через точный `/sysroot`
прошло шесть Linux-проверок и реальный probe. Исправленный Setup установил
изолированные runtime и прошёл графическую системную авторизацию/продолжение. Затем
регистрация сессии выявила пропущенный `.service` в частном staging. Перенос исходников
заменён полным git archive, обязательный состав сессии проверяется до упаковки;
восемь Linux-проверок прошли. Полный кандидат 03 затем установлен с нуля через
рабочий стол: системная авторизация, регистрация сессии и первый кадр подтверждены.
Мастер создал локальный тестовый профиль и обнаружил microSD-библиотеку; NES Pong
запустился через отдельный RetroArch и штатно вернулся в оболочку. Физические кнопки,
звук и multiplayer этим не проверены. Выявленные скрытая кнопка мастера и отказ
читать Steam-игру со ссылкой на другой диск исправлены; итоговая доставка описана ниже. Аудиты Software/runtime и отображение BIOS проверены.
Повторный Setup выявил запрет смены bootstrap: теперь новый установщик предлагает
явное обновление служебной части с атомарной заменой полного дерева и сохранением
предыдущего. Журнал возобновляется после прерывания; активные игры, изменённые файлы
и незавершённая основная установка блокируют замену. 39 Linux-проверок прошли.


Полный кандидат 05 (`fb59fd3b` bootstrap / `1a184065` Software) обновил чистую
установку 03 через GUI и системную авторизацию. Профиль, первый запуск и база
сверены до открытия оболочки; Software/runtime — ready, первый кадр подтверждён,
прежние поколения сохранены, незавершённых операций нет. Перенесённая Steam-игра
обнаружена без предупреждений. При первом повторе защита места корректно отказала;
удаление только 334 устаревших ELF оболочки из development-кэшей освободило 20,7 ГиБ.
После обновления свободно около 25,8 ГиБ. Личные данные и бэкапы не удалялись.

Визуальная проверка обнаружила, что первая правка карточки не решила обрезание
Continue: минимальные 52 единицы строки больше доступной четверти списка.
Строки Name/Emblem/Favorite теперь показывают значение справа, позволяя высоту
от 44 единиц без тесных двухстрочных подписей; остальные списки сохраняют высоту
для двух строк и прокрутку. Правка `215f5eac` собрана и установлена через отдельный Software GUI update;
все четыре строки видны, Continue реагирует, черновик отменён без нового профиля.
Аудит новой оболочки ready, первый кадр подтверждён; незавершённых операций нет.
[Финальная проверка](docs/evidence/2026-11-03-isolated-install/installed-acceptance06.json).

Полный частный архив 06 с итоговой оболочкой также собран; публичных assets/feed ещё нет.
[Контракт и оставшаяся приёмка](docs/ISOLATED_INSTALL_RU.md).

**3 ноября — подготовка пре-беты, публичный выпуск ещё не состоялся.**

Дополнительно подготовлен автономный состав эмуляторов и сетевых помощников:
16 native-комплектов, 76 ядер RetroArch, обычные AppImages, закреплённые Flatpak
и Python-зависимости, source/patch recipes и опись параметров мультиплеера.
Setup получил локальную подписанную установку Software и недостающие голосовые
скрипты. Python-зависимости и реальный Software-пакет проверены без сети в
закреплённой Armada; 88 Python-проверок прошли. Собран проверенный архив 3,10 GB;
импортированы все 12 Flatpak refs с оговоркой о sandbox контейнера.
Единый Setup теперь связывает подписанный набор runtime с Software: устанавливает
code-only файлы, offline Flatpak и Python-окружения, сохраняет прежние файлы при
явной миграции, продолжает/отменяет прерванную операцию и возвращает предыдущий набор.
Личные настройки, игры и сохранения не входят в ownership. Новые 18 проверок
восстановления/подписи прошли на ARM64 Linux; полный цикл настоящих компонентов
в изолированной Armada проверяется отдельно. Привилегированная приёмка на чистой
системе остаётся открытой. Повторный запуск после отмены системной авторизации
завершает регистрацию без новой загрузки; 28 проверок Setup прошли.
[Подробности и оставшийся цикл](docs/FULL_BUNDLE_RU.md).

Исправлены состав Setup, ownership PC helpers, сохранение Preview и CMake install
prefix. Собран ARM64-кандидат с библиотеками Files, лицензиями и capture helper;
73 Python-проверки и 20 результатов QtTest прошли. В чистой официальной Armada
`20261102.d4f6880` пакет дошёл до первого кадра без ошибок. Подготовлен публичный
ключ OTA, закрытый ключ вне репозитория. Публичные assets/feed, приёмка единой установки
runtime/helpers, условия распространения части аватара и чистая установка ещё
не закрыты. ОС и данные личных портативок сохранены.
Дополнительно устранены пропуски Wi-Fi/Bluetooth/Nearby и клиентского комплекта
Crates в Setup: общая системная установка и ownership теперь охватывают их.
Проверка распакованного архива исполняет клиент Crates вне checkout, проверяет
radio policy через visudo и удаляет только учтённые файлы, сохраняя личную сеть.
Повторные 73 Linux-проверки прошли; это не физическая смена сессии.
Полный validation-пакет прошёл установку/аудит/повтор/удаление с отдельным тестовым
ключом. Сохранены кандидат Setup и комплект соответствующих исходников/лицензий;
GitHub release остаётся draft без assets/feed.
Владелец уточнил происхождение тела аватара: собственная генерация по изображению
ассистента. Получены и проверены ссылки на две причёски only3dstock, записана
CGTrader Royalty Free License (no AI). Недостающих ссылок больше нет; проверка
публичной упаковки моделей остаётся открытой. Модели и сборки не менялись.
[Проверки и точные хеши](docs/evidence/2026-11-03-prebeta/README.md).
[Результат, ограничения и подготовка выпуска](docs/PREBETA_RELEASE_RU.md).

**3 ноября — оригинальная графика применена во всём адаптере, установлено на Flip/Odin.**

По уточнению владельца старые частные пакеты больше не включаются автоматически.
Оригинальные существа обслуживают существующие профили через общие providers;
копии игровых значков заменены собственными абстрактными медальонами. Файлы
пользователя и игровые данные сохранены. В Care Center/магазине — собственные
роботы и кубические капсулы. ARM/UI-проверки прошли; production `0459f806…`
установлен на обоих устройствах. Настоящий профиль Flip и отдельный sample Odin
просмотрены, обычные Home восстановлены. Это визуальная поставка, не новая
приёмка записей сохранения или сетевых боёв.
[Текущее состояние](docs/evidence/2026-11-03-original-art-default/README.md).

**3 ноября — исправлена Home-карточка адаптера, установлено на Flip/Odin.**

Заголовок, компактный прогресс и полная команда отделены от нижнего ряда
достижений, скриншотов и запуска. Исправлен расчёт наклонённых рамок коллажа.
Пройдены 18 ARM UI-состояний; на Flip просмотрен настоящий Emerald с шестью
существами, на Odin — обычная карточка Celeste. Открытие альбома и возврат проверены
на обоих устройствах, профили/данные/пакеты сохранены. Переключатели графики
по решению владельца не добавлялись. [Компоновка и поставка](docs/evidence/2026-11-03-home-adapter/README.md).

**3 ноября — встроенные кубические существа доставлены на Flip/Odin.**

Владелец одобрил стиль и полный набор. Для 1 579 форм справочника добавлены
символические образы, покой/ходьба/сон и эмоции. Пользовательские изображения
сохраняют приоритет, сохранения и имена видов не меняются. Черновая растровая
проба заменена воспроизводимой геометрией. ARM-тесты и 48 UI-отрисовок прошли;
одинаковый production Release `a979ee14…` установлен на обеих портативках.
Home/команда/коробки/движение проверены в изолированном примере установленной сборки,
обычные профили восстановлены, частные пакеты и данные сохранены. Визуальная
оценка полного набора владельцем остаётся отдельной;
[точный статус](docs/CUBOID_CREATURES.md).

**3 ноября — подготовлен художественный образец кубических существ #161.**

Пять оригинальных силуэтов доступны в локальном просмотре 32/48/96/160 px;
отдельная проба моргания просмотрена на светлом и тёмном фоне. Это предложение стиля:
у черновой анимации была кайма и изменение контура. Этот результат сменился
одобренным стилем и поставкой геометрического набора выше; черновик не поставлялся.
#116 остаётся отдельным. [Образец, промпты и границы](docs/design/cuboid-creatures-v1/README.md).

**3 ноября — категории Emerald доставлены на Flip/Odin.**

Team / Field Guide / Center / Trainer заменили пустую промежуточную страницу и
боковой список. У игр без адаптера пустой вкладки нет; Select открывает выбранное
пространство без запуска игры. Исправлены тёмные поверхности, компактная вёрстка
и общий отступ под двумя ушками X/Y. ARM-проверки и отрисовки прошли; одинаковый
Release `43a5ccf5…` установлен с сохранением данных. Основной UI-путь с настоящим
Emerald проверен на Flip, обычный Home без адаптера — на Odin.
На момент этой поставки набор #161 отсутствовал; последующая доставка отмечена выше.
Физическая и полная игровая приёмка остаются отдельными.
[Поставка и ограничения](docs/evidence/2026-11-02-emerald-workspace/README.md).

**2 ноября — проверка выбранной игры, ручной мультиплеер и Select доставлены на Flip/Odin.**

Убран автоматический проход по содержимому всей библиотеки при старте:
кандидаты лобби показываются из каталога, точная проверка относится к выбранной
игре. Добавлены независимые от ScreenScraper ручная отметка и выбор режима;
Select оформлен как карточка игры с группами Game / Library / View.
Семь ARM-наборов, дополнительная проверка файловых зависимостей и UI-проверка
прошли. На обеих портативках установлен Release `499c01b6…`, данные сохранены.
На Flip проверены ручная настройка и возврат; в коротких замерах Home/Apps
не обнаружено чтения ROM, дисковое чтение оболочки — 0 байт. Полный игровой
цикл и физическая приёмка этим не объявляются завершёнными.
[Поведение, замеры и ограничения](docs/evidence/2026-11-02-demand-multiplayer/README.md).

**2 ноября — общая поставка профиля, подготовки игр и Companion 0.1.1 завершена.**

На Flip/Odin установлен одинаковый ARM Release с `7b95a1a0` и `5420614a`,
подписанный Companion 0.1.1 (каталог 42). Проверены реальные профили, иконки,
подсказки, автономное потягивание, закрытые створки под окнами, возврат на Home
и экран подготовки игр. Данные, настройки и пакеты аватаров сохранены.
[Итоговая поставка и ограничения](docs/evidence/2026-11-02-profile-polish/README.md#final-delivery).
Ранние записи ниже о запрете доступа/отсутствии установки описывают предыдущие этапы.

Производительность не объявляется принятой: после рестарта фоновая проверка
мультиплеера читает большие образы, поэтому короткие общие CPU-замеры не изолируют
Companion. Рендер в Apps почти спит; физическая приёмка, FPS/батарея и новая
настоящая игровая ачивка остаются открыты.

**2 ноября — игровая карточка профиля и подготовка игр установлены.**

Персонаж, уровень/XP, Искры, полка трофеев и последние приключения собраны в
общую композицию. Убраны отдельная шапка Player profile и View as player;
редактирование, приватность и закрытие представлены иконками возле имени.
Карточка сильнее скруглена. Исходники совмещены с исправлениями Companion
`252a2a44`; пакет Crates остаётся 0.1.0, обновляется оболочка.
После возобновления доступа общий ARM Release установлен на Flip/Odin.
27 проверок импорта и три QML-сценария прошли без предупреждений;
данные, настройки и аватары сохранены. Новые движения/шторки Companion
`5420614a`, появившиеся после этой сборки, включаются в следующую поставку.
[Изменения и проверки](docs/evidence/2026-11-02-profile-polish/README.md).

**2 ноября — Companion живёт самостоятельно, реагирует и закрывается створками.**

В коде добавлены семь крупных idle-занятий с паузами, уведомления с взмахом и
облачком «!», поднятие значка конкретной ачивки над головой. Общий Qt SDK получил
директор движений и плавную смену клипов; provider передаёт ID/иконки без поиска
по названиям. Перед выгрузкой окно закрывают раздвижные двери, открытие ждёт
готовности аватара. [Проверки и границы](docs/evidence/2026-11-02-companion-life/README.md).
Портативки не трогали, установка и аппаратные замеры отложены владельцем.
Опубликован [Companion (alpha) 0.1.1](https://github.com/EriArk/crates/releases/tag/home-companion-v0.1.1)
в каталоге 42; проверены публичные файлы, подпись/delta и обновление с 0.1.0
с сохранением данных. Для нового поведения нужна оболочка с коммитом `5420614a`;
пакет её не обновляет. Подготовка оболочки остаётся отдельной работой другого чата.

**2 ноября — Companion: исправления нагрузки, lifecycle и скругления подготовлены.**

Общий Qt SDK использует GPU skinning, сохраняя модель, костюмы и мимику.
Companion полностью выгружается вне активного Home и под панелями; Start его
не принимает. Маска обрезает весь виджет и учитывает экранный масштаб.
64 native-проверки прошли (1 прежний skip), HomeSmoke без QML warnings,
3D preview проверил обе темы/размера и три цикла освобождения объектов.
По указанию владельца портативки не трогаем: новая оболочка не установлена,
фактическое снижение CPU/GPU на них не заявляется. Crates-пакет остаётся 0.1.0.
[Реализация, проверки и следующая приёмка](docs/evidence/2026-11-02-companion-fixes/README.md).

**2 ноября — Companion установлен на Flip/Odin.** Совмещены текущий main и
подготовленная поддержка Home-виджетов; опубликованный пакет 0.1.0 установлен
и выбран у обоих профилей. Исправлены касания, циклические QML-привязки и Open
из Crates. Проверены свои образы, кормление/отдых, меню и сохранение выбора.
140 native проверок прошли (один внешний consumer пропущен); после исправлений
повторены 92 проверки и QML-сценарий без предупреждений. Данные/helpers сохранены.
Release-поставка не закрывает высокую нагрузку анимации: её снижение остаётся
открытым. Скругление не менялось, создано [Crates #2](https://github.com/EriArk/crates/issues/2).
[Доставка, ограничения и измерения](docs/evidence/2026-11-02-companion-delivery/README.md).

**2 ноября — подготовка игр и импорт BIOS-паков.** Платформы со статусами слева;
имена файлов, Import и Online-сервисы — в правой панели того же окна. Общий
импорт пака автоматически подбирает описанные компоненты и отправляет архив
в корзину только после полного успеха. 27 проверок импорта прошли. Экран установлен
и просмотрен на Flip/Odin; последняя правка отложенной прокрутки установлена
только на Flip. По решению владельца общая финальная сборка передана другому
чату, повторная UI-проверка ещё впереди. Native NAND/PUP и вход в сервисы не
завершены. [Покрытие](docs/GAME_PREPARATION.md),
[поставка и передача работы](docs/evidence/game-preparation-20261102/README.md).

**2 ноября — прямой Home и уведомления у двух колокольчиков.**

Без живой игры Home возвращает на главный экран; повторное нажатие не открывает
меню Now. Игровой Home сохраняет существующий путь в меню текущего процесса.
Верхний и новый нижний колокольчик открывают общий inbox возле нажатой иконки.
Нижний стоит справа от часов. Всплывашки всегда справа снизу. Входящий звонок
имеет «Ответить»/«Отклонить»; смахивание или Back скрывает только всплывашку,
а действия остаются в inbox. Это отменяет прежнее обычное меню без игры,
фиксированное положение inbox и часы на самом краю.
Установлено на Flip/Odin, включая исправленную плашку в цветах текущей темы
без жёлтой заливки. Проверены обе темы, 291 Windows-проверка и QML-сценарии;
после совмещения main повторены 267 проверок навигации/общения. Данные сохранены.
Ожидание публикации Companion завершено; последующая поставка описана выше.
Физическая приёмка звонка/кнопок остаётся отдельно.
[Проверки и границы](docs/evidence/2026-11-02-direct-home-calls/README.md).

**2 ноября — Home, шапка и нижняя панель установлены на Flip/Odin.** При свёрнутой игре Home сразу
открывает её существующее игровое меню; Continue возвращает тот же процесс без
промежуточной панели оболочки. Looks сохранён в общем игровом меню. Уровень
стоит после имени, Искры под именем. Подсказки в нижней панели перенесены влево,
часы, состояние сети и заряд — вправо. Ушки показывают кнопки выбранного
контроллера без круглых подложек; большая отдельная колонка уровня отменена.
82 Windows Qt проверки и QML-сценарии прошли; данные, настройки и helpers сохранены.
Физический цикл Home во время игры остаётся отдельной приёмкой.
Wi-Fi открывает общий поповер подключения над иконкой; часы стоят у правого края.
[Реализация и границы проверки](docs/evidence/2026-11-02-home-menu/README.md).

**2 ноября — R041/R045/R046, Nintendo native Online без портативок.**
Добавлены настройки Wiimmfi/WiiLink для Wii и Pretendo для 3DS/Wii U, локальная
проверка подготовки и отдельные режимы обычного Lobby с явным Start. Native
аккаунты и сохранения остаются у каждого игрока, без передачи консольных данных.
Одинаковый ARM/x86 бинарник не требуется; фильтра по проверенным названиям нет.
Консольную подготовку и патчи выполняет пользователь по ссылке провайдера.
Привязки оболочки включены в общую core-сборку на Flip/Odin 2 ноября.
Новые runtime-пакеты/console dumps не поставлялись; вход в сервис и матч
остаются непроверенными. Это не новая игровая приёмка этой ветки.
[Контракт и ограничения](docs/emulators/nintendo-online.md),
[проверки](docs/evidence/nintendo-online-preparation-20261102/README.md).

**2 ноября — DS Wireless 2–4 и ARM64 WFC подготовлены без портативок, R043.**
Групповой пакет открывает четыре места по возможностям runtime, без списка
проверенных игр; старый парный пакет сохраняет два. Приватные подключения по местам,
согласованный выход и собственный прогресс связаны с прежним Lobby/явным Start.
Собраны ARM64 frontend, offline-зависимости и WFC core; полные процессы Wireless
2/3/4 и WFC persistence проверены под QEMU. Исправлена гонка штатного закрытия
быстрого клиента. Новые пакеты **не установлены**; игровая совместимость и ресурсы
не объявляются подтверждёнными. [Evidence и поставка](docs/evidence/ds-groups-preparation-20261102/README.md).

**2 ноября — Companion (alpha) 0.1.0 опубликован в Crates, каталог 41.**
Добавлен общий контракт Home-contributions: проверенный пакет приносит декларацию
и ассеты, а оболочка предоставляет доверенный renderer и общие службы SDK.
Companion больше не предлагается без установки пакета; Open выбирает его в Home,
удаление скрывает виджет с сохранением состояния, обновление меняет каталог ассетов.
Старый формат `app` и подпись каталога сохранены. [Контракт SDK](sdk/HOME_WIDGETS.md).
Штатный Linux installer прошёл install/update/remove/reinstall. Последующая
аппаратная доставка описана выше; оптимизация измеренной нагрузки остаётся открытой.
Подпись публичного каталога, скачивание и установка опубликованных байтов проверены;
49 проверок Home/SDK прошли, внешний Godot consumer пропущен в тестовом образе.
[Релиз](https://github.com/EriArk/crates/releases/tag/home-companion-v0.1.0),
[доказательства и границы](docs/evidence/2026-11-02-home-companion-crates/README.md).

**2 ноября — питомец-помощник Home, исходная реализация.** Companion использует
аватар и одежду профиля, хранит мягкие потребности, умеет есть и отдыхать,
поздравляет с новыми ачивками и ведёт к общим уведомлениям. Внешность, скелет,
мимика и привязки предметов развиваются в общем Qt-компоненте SDK.
По коррекции владельца сетка кнопок заменена круговыми полупрозрачными
индикаторами с иконками и гамбургером. Play отменён: игровая шкала пополняется
от активного игрового времени, 60 минут дают 100 процентных пунктов.
Три фона, еда и кресло подключены; остальные подготовленные предметы и перенос
Quaternius-клипов не считаются готовыми сценами.
[Контракт](docs/HOME_COMPANION.md), [проверки и ограничения](docs/evidence/2026-11-02-home-companion/README.md).
Эта исходная ветка позднее вошла в общую поставку на Flip/Odin, описанную выше.
Физическое управление и снижение стоимости анимации остаются открытыми.

**2 ноября — пользовательский виджет Home, S04.** Левая область
больше не уменьшается при активном адаптере: его информация и достижения выбранной
игры остаются внутри карточки. Доступны Downloads, Storage, Clock и Battery,
с отдельным сохранением выбора для профиля, без изменения Start. При обычном
масштабе Flip/Odin помещается **4×4**, при логических 800×450 — компактный вариант.
Установлено на Flip/Odin: проверены сохранение выбора, открытие Downloads,
автоматическое получение Storage и колокольчик с равными отступами. Native/ARM
и UI-проверки прошли; физическая приёмка остаётся отдельно.
[Контракт](docs/CONTROLS78_HOME_START.md#home-widget-area),
[проверки и доставка](docs/evidence/2026-11-02-home-widget/README.md).

**2 ноября — колокольчик и повседневный Wi-Fi, S04/S15.** На Flip/Odin уведомления
перенесены из Home/меню Home в узкий поповер шапки. Уровень расположен на аватаре,
Искры под именем. Общий сетевой экран получил сведения, автоподключение, скрытые
сети и постоянную ошибку авторизации с повторным вводом пароля. Смена пароля
проверяется новым подключением и откатывается при отказе. На Flip подтверждены
видимая ошибка неверного пароля, повторный ввод и восстановление прежней сети;
Qt/Python и визуальные проверки разделены с аппаратной приёмкой
в [отчёте этого прохода](docs/evidence/2026-11-02-bell-wifi/README.md).
Общая сборка сохраняет опубликованный NGPC Link; отдельная приёмка его игр
и ремонт накопителя Odin этим изменением не заявляются.
Последующее исправление общей области Home описано выше; прежние 4×1 при активном
адаптере больше не являются принятой компоновкой.

**2 ноября — DS WFC реализован в исходниках, R043.** В Online Lobby добавлен
отдельный Nintendo WFC через готовый melonDS DS/Kaeru: автоматические AP/DNS,
собственная стабильная сетевая идентичность и отдельный постоянный WFC-прогресс.
Start остаётся явным, комнату/повторное подключение выбирают в игре; потеря лобби
не завершает работающую игру. Нет списка разрешённых названий. Исправлен upstream
недочёт регистрации собственного MAC. Обычный DS wireless сохранён.
Локально собран native core и проверены повторный запуск, firmware/network setup,
сохранения и Lobby/lifecycle. **На портативки не устанавливалось по текущему
решению владельца.** Сетевая игра через сервис и ARM64-поставка не заявляются
проверенными. [Реализация, сборка и границы](docs/emulators/melonds-wfc.md).

**2 ноября — NGPC Link установлен на Flip и Odin, R049.** Два игрока запускают
связанные Neo Geo Pocket/Color через обычное лобби и явный Start. У каждого
свои экран, звук, управление и постоянный linked progress; обычные solo saves
не переносятся и не перезаписываются. Используются готовый NgpCraft mirror
и прежний транспорт TrainerOS, без нового сервера и списка проверенных названий.

Проверены native обмен/зеркальные машины, разные собственные flash/RTC,
повторный запуск, обрыв связи, SDL ввод и профильные Lobby/lifecycle сценарии.
Общая сборка `5110839c…` сохраняет `51140203` другого чата с ускорением
библиотеки; данные и настройки обеих портативок сохранены. На Odin выполнены
установка и короткая проверка запуска. Широкая совместимость игр/HLE и другой
архитектуры остаётся отдельной границей. Прежняя запись «NGPC только исследован»
ниже заменена этой поставкой. [Реализация и доказательства](docs/evidence/ngpc-link-20261102/README.md).
Предложенный здесь DS WFC теперь реализован в source, см. запись выше; обычный DS wireless сохраняется.

**2 ноября — одноразовый каталог и отзывчивость, S02/S04/S13/S15.** ROM discovery
выполняется один раз при запуске либо вручную из Settings. Games/Home/Recent,
возврат фокуса и минутный runtime inventory не создают новый проход. Каталог,
оформление, избранное и последняя доступность сохраняются между запусками.
Проверка старых снимков вынесена после открытия профиля; скрытые панели перестали
собирать полные представления Home/Recent. Сборка установлена на Flip и Odin,
оба действительно открыли Home; прежнее ожидание подготовки профиля на Odin
в этом запуске не повторилось. Сохранность прежних записей, настроек, avatar pack
и интеграционных helpers проверена. 182 результата QtTest прошли, один сценарий
требует отсутствующего в контейнере avatar pack. На Flip после переходов между
вкладками по-прежнему один startup scan. Проверка ручного режима в живом Settings
ожидает освобождения устройства от параллельного NGPC-чата; логика покрыта тестами.
[Изменения, замеры и оставшиеся границы](docs/evidence/2026-11-02-catalogue-performance/README.md).

Следующий шаг этого прохода — завершить ручной scan/restart в Settings на Flip;
оставшиеся задержки multiplayer identity относятся к отдельному направлению.

**2 ноября — общий выбор файлов и диалоги сайтов Browser, S04/S15.**
Сайты используют общий picker для одного/нескольких файлов и папки с содержимым;
учитываются MIME/расширения. Текстовый Prompt работает с общей клавиатурой,
Alert/Confirm/BeforeUnload — с компактной карточкой. Ответ возвращается исходной
вкладке; уход, закрытие, смена вкладки/Trainer отменяют ожидание.
Установлено на Flip и Odin; 71 результат QtTest без ошибок и 44-шаговый
Chromium-сценарий на обеих портативках. Аккаунты и работа другого чата сохранены.
[Проверки, поставка и оставшаяся приёмка](docs/evidence/2026-11-02-browser-dialogs/README.md).
На Odin выход в Home задержан чтением ROM с microSD; полноценный запуск там
пока не подтверждён. По уточнению владельца основной стенд проверок — Flip.
Следующее предложение — независимый от медленного накопителя вход в Home,
затем сетевые папки и переход из Downloads в Files.

**2 ноября — сверка оставшегося core.** Сопоставлены исходники, действующие issues
и карта готовности: отделены отсутствующие функции от ожидающих физических проверок.
Следующий предложенный блок — общий выбор файлов и текстовые диалоги сайтов в Browser;
также зафиксированы остатки Files, Settings, диагностики, PC, TV и аккаунтов/экономики.
Это аудит и уточнение статуса, без новой сборки или установки.
[Конкретные остатки и границы чатов](docs/CURRENT_TASKS.md#сверка-незавершённого-core--2-ноября-2026).

**2 ноября — серверный профиль сохраняется без интернета, S01/S04.**
Установлено на Odin и Flip: проверенная учётная запись остаётся основной после
офлайн-перезапуска; имя, уровень и последний подтверждённый баланс не заменяются
локальным Trainer. Незавершённое обновление сессии повторяется безопасно, связь
восстанавливается автоматически. На обеих портативках проверены отключение сети,
перезапуск и возврат связи; аккаунты, Искры, покупки и образы сохранены.
Backend: 161 тест; клиент: 41, один платформенный пропуск. Многодневное удержание
входа и остальные границы Accounts остаются открыты.
[Реализация, доставка и точные проверки](docs/evidence/2026-11-02-session-recovery/README.md).

**2 ноября — Neo Geo CD Netplay, R049.** Два игрока используют обычное лобби
и существующий механизм RetroArch с выбором реле. Отдельное сетевое ядро
исправляет перенос/откат состояния; CUE/CHD допускаются по файлам, BIOS и
runtime, без списка проверенных названий. После первой остановленной установки
создана общая production-сборка с опубликованным восстановлением входа. Теперь
она и отдельное сетевое ядро установлены на Flip и Odin; обычный NeoCD,
настройки, профили и защищённые данные сохранены. Запущенная версия проверена.
Для NGPC проверен готовый native mirror-кандидат; связка с Lobby пока не
реализована и остаётся следующим шагом. [Контракт](docs/emulators/neogeo-multiplayer.md),
[проверки и поставка](docs/evidence/neogeo-multiplayer-20261102/README.md).

**2 ноября — очистка и восстановление файловой системы Odin подтверждены.**
Четыре согласованные игры и их локальные данные удалены; защищённая установка
сохранена, доступно 111,49 GiB. Журнал и счётчики ext4 исправлены, состояние `clean`.
Однако запись 1 MiB заняла 184 с, после отдельного сброса SD-контроллера — 13 с.
Обе пробы прочитались без искажений. Владелец уточнил, что карта всегда была
медленной, и попросил вернуть запись: штатное подключение восстановлено в `rw`,
TRIM/DISCARD с зафиксированными ошибками оставлен отключённым. TrainerOS на Home;
дополнительная аппаратная диагностика не является условием продолжения работы.
Выявленный на Flip и Odin старый `pending` устранён последующей поставкой выше.
[Результаты восстановления накопителя](docs/evidence/2026-11-01-account-identity/README.md).

**1 ноября — Doom через Odamex, R049.** Добавлен обычный путь Lobby на 2–4
участника: штатный сервер на устройстве хозяина, автоматическое подключение,
выход/потеря связи и защищённый отдельный одиночный прогресс. Наборы IWAD/WAD/
DeHackEd сверяются целиком и в порядке загрузки; списка разрешённых названий нет.
Исходники, production-сборка, общие и native проверки готовы; Flip обновлена
с сохранением свежих исправлений идентичности, данных и настроек. Odin оставлен
владельцу на время самостоятельной проверки карты.
[Контракт](docs/emulators/odamex.md), [проверки и поставка](docs/evidence/doom-native-20261101/README.md).

**1 ноября — приоритет серверной идентичности.** Плашка, игровой профиль и
Home-меню используют имя аккаунта, связанного с проверенным Fluxer ID;
локальное имя остаётся офлайн-подписью. Редактирование подключённого профиля
ведёт в существующий редактор Fluxer, с возвратом к персонажу.
32 ARM account tests прошли, один Windows-only тест пропущен.
Повторный OAuth на Odin/Flip вернул прежние балансы тестовых игроков:
по 100 000 Искр, без новых начислений. Протокол восстановления после потери
ответа на refresh ещё требует доработки. [Контракт](docs/PLAYER_PROFILE.md#primary-identity).

**Исправление идентичности установлено на Odin/Flip 1 ноября.** Общая сборка включает опубликованную работу Model 3; её пакет и помощник на Flip сохранены при этой доставке. На экранах тогда проверены Ren/Mika, прежние 100 000 Искр и переход Edit → Back. Базы, настройки и аватары сохранены. Последующая сборка другого потока на Flip не заменялась. Очистка Odin позже подтверждена; задержка записи и восстановление серверной сессии остаются открытыми. [Проверки и оставшаяся работа](docs/evidence/2026-11-01-account-identity/README.md).

**1 ноября — Model 3 Cabinet Link.** Добавлена интеграция связанных автоматов
Supermodel с существующим лобби: автоматическая сеть, отдельное управление и
свои настройки/прогресс каждого места. Игры допускаются штатным загрузчиком и
сетевой возможностью эмулятора, без ручного списка проверенных названий.
Нативные сетевые проверки для 2–4 участников и обрыва прошли; сборка установлена
на Flip. Доступ к Odin восстановился, но его microSD перешла в режим только чтения
после ошибок записи и аварийного отключения журнала ext4. Поставка на Odin пока
не выполнена; пакет и исходная установленная сборка сохранены, владелец самостоятельно проверяет карту, подключения остановлены.

не завершена: общий shell уже обновлён вместе с исправлением профиля, отдельный пакет Supermodel и его помощник ещё ожидают доставки. Причина сбоя накопителя уточняется.
[итоговые проверки и состояние установки](docs/evidence/model3-link-20261101/README.md),
[границы режима](docs/emulators/supermodel.md). Общий мультиплеер R049 остаётся
частичным: другие механизмы не объявляются выполненными этой поставкой.

**1 ноября — Steam-игры в Games и Home (#69).** Установленные игры Steam
обнаруживаются автоматически вместе с локальными обложками, логотипами и метаданными.
App ID сохраняет личную историю при переносе/отключении библиотеки. Запуск идёт
через настоящий Steam; магазин, обновления, Proton, Input и cloud остаются у него.
На Odin/Flip установлена одна production-сборка: Dead Cells на Flip и Celeste на Odin,
Game Options, завершение и возврат. На Flip дополнительно пройдены сворачивание/возврат в тот же
процесс; снимок выхода исправлен и повторно проверен. Физические кнопки, длинная
игра, другие игры и Flatpak ещё не приняты. [Контракт](docs/STEAM_LIBRARY.md),
[сборка, тесты и поставка](docs/evidence/steam-library-20261101/README.md).
Эта запись заменяет прежнее ожидание реализации Steam library ниже; R117 целиком
не закрывает, публичная упаковка прежнего host-патча остаётся отдельной работой.

**1 ноября — исправлены два дефекта перехода через Plasma.** Текущая яркость
переносится в KWin; возврат использует штатный выход настоящей KDE-сессии.
Падение Flip локализовано в позднем удалении аудиоданных PulseAudioQt и устранено
ограниченным патчем библиотеки. Он установлен на обе портативки: Plasma/KWin
завершились успешно, Flip показывает Home и отвечает, яркость сохраняется.
Первую финальную проверку Odin прервал обрыв связи. После перезагрузки владельцем
повторный Desktop → TrainerOS дал работающие Home и Start: 75%, громкость 0%,
база исправна, Plasma завершилась без падения. Визуальная проверка закрыта;
причина прошлого обрыва сети не установлена, повторно он не наблюдался.
По 19 Linux-проверок на устройстве, проверка stock/patched и 4 upstream теста,
6 проверок guard/ownership на Windows. Публичный image/OTA пока не включает
этот отдельный артефакт; Steam library и физическая приёмка открыты.
[Поставка, доказательства и ограничения](docs/evidence/session-polish-20261101/README.md).

**1 ноября — проверен круг TrainerOS → Steam → Plasma → TrainerOS на Odin и Flip.**
Оба Steam показывают библиотеку/меню с сохранённым входом; возврат выполнен через
«Перейти к рабочему столу» и Return to TrainerOS в приложениях Plasma.
После возврата видны прежние профили, Start реагирует; обе портативки оставлены
в TrainerOS. Ярлык возврата теперь входит в установку сессии, старые/изменённые
ярлыки сохраняются. По 12 Linux проверок прошли на каждом устройстве.
На Flip при завершении Plasma зарегистрирован SIGSEGV `plasmashell`, хотя возврат
успешен; также остаётся перенос яркости между окружениями. Исходная яркость
восстановлена, Odin оставлен с громкостью 0%. Это не исправление этих двух дефектов
и не завершение Steam library/R117. [Поставка и границы](docs/evidence/steam-return-20261101/README.md).

**29 октября — штатный выход и Steam Gaming Mode.** После исправления
[session helper](docs/evidence/steam-session-20261029/README.md) устранены
обращения к уничтоженным данным при завершении служб и окружения Main.
Итоговая ARM-сборка установлена на Odin/Flip; 4 набора / 69 Qt-проверок прошли.
На Odin прежнее аварийное закрытие под GDB теперь завершается нормально;
из свежего TrainerOS через Start открыт Steam, проверены главный экран,
меню и смена выбранной игры. Odin оставлен в Steam с прежним входом и громкостью 0%.
Flip обновлён без переключения среды. Обратный пользовательский маршрут,
физические кнопки и переход на Flip остаются непроверенными.
[Причины, поставка и ограничения](docs/evidence/shell-teardown-20261029/README.md).

**29 октября — тестовые Искры через сервер.** Ren и Mika получили по 100 000 Искр:
отдельная операторская квитанция, общий ledger и баланс, audit/outbox, защита
от повторной выдачи. XP и бонусы Patreon не начисляются на тестовую сумму.
Сервер и обе портативки обновлены; балансы показаны в обычных профилях.
152 backend / 30 ARM account tests прошли, один Windows-only тест пропущен.
[Поставка и границы проверки](docs/evidence/test-funding-20261029/README.md).
Личный Patreon по выбору владельца пока остаётся непривязанным.

**29 октября — единственный провайдер поддержки: Patreon.** По решению владельца
Ko-fi исключён из продукта, активных требований и черновых API-контрактов.
Прежние записи об ожидании Ko-fi ниже — история, не открытая задача.
Тарифы Patreon $3/×2 и $5/×3 сохранены; личная привязка и оплаченный цикл
остаются незавершёнными. Рабочий интерфейс уже использовал только Patreon,
поэтому повторная установка на устройства не требовалась.
Черновые OpenAPI/JSON Schema и 36 граничных примеров проверены;
существующие контракты аватара V1–V3 сохранены.

**29 октября — Patreon и экран поддержки.** Созданы утверждённые Spark
($3/месяц, ×2 Искр) и Supernova ($5/месяц, ×3). Из профиля доступны привязка
через браузер, проверка членства и подтверждаемое отключение. Backend проверяет
подписку через Patreon API, обновляет подтверждение в фоне и принимает webhook;
прежний журнал начисляет недостающий бонус без изменения XP и потери покупок.
Сервер и обе портативки обновлены. Accounts 29, Social 208, Apps/helper 23,
Backend 141 проверок прошли. На Flip проверены открытие настоящего Patreon,
возврат после закрытия браузера и отмена попытки; экран поддержки просмотрен
на обоих устройствах. Настройки и защищённые данные сохранены.
Odin также получил утверждённый pack 10: ожидание выхода из игры ниже завершено.
[Проверки, восстановление сессии и ограничения](docs/evidence/support-20261029/README.md).
Личная привязка, оплаченный цикл и живая доплата пока не приняты; перенос
привязки остаётся открытым. Весь R110 готовым не считается.

**29 октября — утверждённый эталон лица и контраст деталей.** Восстановлена
исходная форма из переданного владельцем `painted-face.glb`; отвергнутая
переносица revision 9 заменена revision 10. Геометрия головы закреплена
проверкой точного совпадения; устранено пересечение радужки и белка при прищуре.
Губы, брови и ресницы плавно темнеют вместе с кожей. Новая сборка включает
изменения профиля друга из `59211168`; все 22 вещи и сохранённые образы остаются.
[Эталон, проверки и состояние поставки](docs/evidence/avatar-face-reference-20261029/README.md).
Установлено и проверено на Odin и Flip. На Odin дополнительно пройдены гардероб,
SDK и 21 кадр мимики; новая сборка из другого чата сохранена.


**29 октября — профиль друга, приватность и большие компании.** В почти
полноэкранной карточке доступны персонаж, уровень, полка и разрешённая история;
добавлены просмотр себя со стороны и управление видимостью. Входы из разговоров
и лобби возвращают к источнику. Для больших лобби — две колонки, для игрового
голосового HUD — два говорящих и полный список по счётчику. Исправлены вывод
браузера входа вперёд, возврат в профиль и восстановление службы приложений.
Сервер обновлён, общая сборка установлена на Odin/Flip вместе с уже принятой
одеждой другого потока. Тестовые аккаунты авторизованы на обоих устройствах,
профили друг друга открываются; после перезапуска вход и личные данные сохранены.
[Проверки, поставка и границы](docs/evidence/friendprofile-20261028/README.md).
Это заменяет ожидание реализации профиля друга в записях 28 октября ниже.
Физическая приёмка и 16 живых игроков/голосов остаются открытыми; конкретные
призовые вещи, титулы и привязка Patreon/Ko-fi не добавлены этим блоком.

**29 октября — лицо и четыре костюма подключены к общему гардеробу.**
Владелец разрешил применить подготовленные правки. Пакет revision 9 содержит
выровненную переносицу, согласованные глаза/мимику и 22 вещи: прежний гольф,
сарафан, футболку с джинсовыми бриджами и два гоночных комплекта со шлемами.
Стартовая одежда доступна бесплатно каждому персонажу; цельные вещи закрывают
низ, перчатки следуют костюму, снятие шлема возвращает выбранную причёску.
Schema 3 и сохранённые сеты совместимы. Серверный валидатор обновлён.
[Интеграция и границы](docs/AVATAR_COLLECTION_DELIVERY_20261028.md),
[фактическая поставка и проверки](docs/evidence/avatar-collections-20261028/README.md).
Прежние записи об авторской примерке заменены этой интеграцией; назначение
вещей призами и полная игровая/физическая приёмка остаются отдельными.
Установлено на Odin/Flip; гардероб и сохранность профилей/настроек проверены.
В общем Godot SDK исправлено искажение тела при анимации в Compatibility;
пересборка игровых потребителей SDK остаётся отдельной поставкой.

**28 октября — вручение по играм и уровням.** Результаты одной игры объединены
в карточку; позднее мастерство дополняет её. Несколько уровней показываются
вместе. Из торжественной сцены доступны полка и гардероб с возвратом к награде;
после выхода из игры вручение ожидает свободный интерфейс. «Позже» и ошибки
сети сохраняют непоказанные права. [Проверки и поставка](docs/evidence/prizeflow-20261028/README.md).
Следом остаётся полный профиль друга с приватностью; Patreon — после него.

**28 октября — постоянные призы и собственная витрина.** Сервер выдаёт права
на одежду за новые уровни и рабочие бесплатные слоты каждые три уровня;
подтверждённые RA-прохождения дают трофеи, полный набор/hardcore различаются.
Старые награды восстанавливаются без новых XP/Искр. Добавлены собственная
коллекция, полка на пять трофеев и отложенное вручение. Backend обновлён,
клиент установлен на Odin/Flip; проверки сохранности данных прошли. Реальные призовые
вещи ещё не назначены; профиль друга остаётся открытым.
[Проверки, поставка и точные ограничения](docs/evidence/prizes-20261028/README.md).
Запись обсуждения ниже — предшествующее состояние, её граница «код не менялся»
заменена этим продолжением. Весь согласованный блок ещё не завершён.

**28 октября — согласованы награды и профиль друга.** Перед привязкой Patreon/Ko-fi
владелец выбрал награды за уровни и прохождения: одежда каждый новый уровень,
дополнительный слот образа каждые три уровня, памятные трофеи и особые носимые
вещи выбранных игр. Согласованы торжественное вручение, полка из пяти экспонатов
и просмотр профиля друга. [Контракт и границы](docs/PLAYER_PROFILE.md#согласованный-следующий-блок--награды-и-профиль-друга-28-октября).
Это обсуждение и документация; выдача, витрина и полный чужой профиль ещё
не реализованы. Новые модели призов пока не добавляются, устройства не менялись.

**28 октября — игровая гардеробная.** Сеты перенесены над персонажем, категории
стоят вертикально рядом с сеткой 3 × 3. В карточках — ракурсные рендеры вещей,
под сеткой — цвета надетого предмета. Equip / Unequip и изменения сохраняются
сразу, без «Применить»; добавлены поворот, приближение лица и короткое любование.
Купленные слоты и бесплатный образ сохранены, офлайн-правки синхронизируются
с обнаружением конфликтов. Schema 3 добавляет цвета носков/обуви/головного убора,
старые образы совместимы. [Проверки, доставка и открытая приёмка](docs/evidence/wardrobe-redesign-20261028/README.md).

**28 октября — утверждённые модели подключены к гардеробу и SDK.** Общий пакет
revision 7 объединяет обновлённые лица/мимику и десять вещей с исправленными
шортами. Добавлены пять независимых разделов одежды, совместимость старых
образов и обратимая посадка головных уборов для четырёх причёсок. Backend
принимает оба формата; 109 тестов прошли. Установлено на Odin/Flip: гардероб,
живой SDK и по 21 кадру мимики проверены, профили/настройки сохранены.
[Проверки и фактическая доставка](docs/AVATAR_WARDROBE_20261028.md).
Ниже записи об отдельных примерках сохраняют исторические границы.

**28 октября — убран валик на гольфовых шортах.** Край нижнего слоя исходного тела
больше не копируется на внешнюю ткань: добавлена отдельная поверхность примерки
с сохранением объёма и проверкой зазора. Регрессионная проверка отвергает прежний
экспорт с дефектом. Правило сохранено для следующих моделей одежды.
[Механизм и примерка](docs/AVATAR_GOLF_20261028.md); общий runtime pack не изменён.

**28 октября — слоты полных образов.** Добавлены серверное право на
слот, версионированное сохранение и гардероб с быстрым надеванием через общую
систему аватара. Текущий образ остаётся бесплатным; слот сохраняет и причёску.
Цена утверждена: **100 Искр** навсегда, запись и переключение бесплатны.
108 серверных тестов прошли; backend развёрнут, сборка установлена на Odin/Flip,
вход/возврат гардероба проверены. Accounts 23, Interaction 57 и выбранные Avatar/
PlatformHost 4/4 прошли; UI проверяет надевание, переименование, отмену и цену.
[Механизм и фактические границы](docs/PLAYER_PROFILE.md). После этого блока
владелец просил напомнить о реальной привязке Patreon/Ko-fi.

**28 октября — вторая примерка гольфовой одежды.** Исправлены низ шорт,
посадка юбки по талии/бёдрам, проймы женского поло и отложные воротники.
Кепка и козырёк уменьшены; подготовлено обратимое прижатие двух причёсок.
[Примерка и ограничения](docs/AVATAR_GOLF_20261028.md): принятие внешнего вида,
остальные причёски и подключение коллекции к SDK/устройствам ещё открыты.

**28 октября — реализован механизм доплат поддержки.** Сервер хранит связь
каждой выплаты с базовой наградой и выдаёт только ещё не полученную разницу.
Проверены переходы ×2/×3, отмена/возобновление, сроки, повторные/запоздавшие
события и конкурирующие покупки. Профиль показывает отдельные доплаты,
подтверждённый множитель и оставшийся расчёт; XP не умножается.
Backend развёрнут со схемой 0009, 104 server и 107 native tests прошли.
Оболочка обновлена на Odin/Flip: запуск и экран поддержки проверены,
настройки, защищённые данные и установленный аватар сохранены.
**Реальное подтверждение Patreon/Ko-fi и живая выплата пока не подключены**;
клиент не может назначить себе поддержку. [Механизм](services/backend/progression.md),
[проверки и поставка](docs/PLAYER_PROFILE.md). Вся экономика не объявляется готовой.

**28 октября — гольфовая одежда для примерки.** Подготовлены два комплекта,
десять отдельных моделей, включая носки, обувь, кепку и козырёк. Юбка использует
шорты исходного тела. Есть Blender-исходник, общий скелет, проверка экспортов,
импорт в Godot и обзор на персонажах. [Модели и границы](docs/AVATAR_GOLF_20261028.md).
Это подготовка коллекции, а не обновление системного гардероба: визуальное
принятие, новые слоты SDK, игровые движения и поставка на устройства остаются открыты.

**28 октября — сравнение поддержки ×2 и ×3.** Владелец выбрал два уровня.
Backend считает доплату по всему журналу проверенных наград; профиль показывает
текущий баланс и отдельные доплату/итог для каждого варианта. Траты не уменьшают
базу доплаты, XP не умножается. [Механизм](services/backend/progression.md),
[проверки и поставка](docs/PLAYER_PROFILE.md). Сервер развёрнут, 98 backend tests
прошли. Одинаковая оболочка установлена на Odin/Flip, экран и возврат проверены,
настройки/данные сохранены. Это расчёт: активация подписки, подтверждение провайдера и фактические
доплаты ещё не реализованы; цены не назначены.

**28 октября — уменьшенные радужки и карикатурные эмоции.** Общий пакет revision 6
содержит 14 выражений и 9 ртов: добавлены кошачья улыбка, опущенные веки,
закрытые дуги, зажмуривание, сердечки и шок. Открытые рты с зубами; все формы
рта увеличены на 15%. Брови сохраняются, не проваливаются в лоб и контрастны коже.
Старые `round`/`almond` переведены на отдельные части глаз с сохранением ID рецептов.
[Обзор](docs/evidence/avatar-cartoon-20261028/review.html),
[SDK и проверки](docs/AVATAR_CARTOON_20261028.md). Все 14 пар проверены в
Compatibility, Mobile отдельно; реальный host/demo и ARM64-сцена на Odin/Flip
пройдены. Профили сохранены. Системный пакет портативок и игровые привязки
этим проходом не обновлялись; художественное принятие владельцем остаётся открытым.

**28 октября — первые покупки за Искры и игровые сцены профиля.** Aurora, Dusk и
Orbit — отдельные иллюстрированные миры с 3D-персонажем. Каждая новая сцена стоит
250 Искр по решению владельца, Classic остаётся бесплатной. Реализованы предпросмотр,
явное подтверждение, атомарное списание с постоянным владением, применение и
восстановление после потери ответа/повторного входа. XP не тратится.
[Контракт](services/backend/purchases.md), [поставка и проверки](docs/PLAYER_PROFILE.md).
Backend и оболочка обновлены на Odin/Flip; сцены, фокус и возвраты проверены,
настройки и защищённые таблицы базы сохранены.
Реальная первая награда/покупка владельца ещё не подтверждена. Поддержка,
игровой потребитель прав, возвраты и торговля остаются открыты: это часть основы
профиля, а не объявление всей экономики готовой.

**28 октября — выражения лица для игр.** Общий пакет revision 5 и SDK получили
восемь форм рта, девять выражений и четыре реакции с плавными переходами.
Все 14 пар глаз сохранены; выражение временное и не меняет профиль. Есть
[пример и инструкция](sdk/AVATAR_EXPRESSIONS.md),
[обзор моделей и проверки](docs/AVATAR_EXPRESSIONS_20261028.md).
Отдельная SDK-сцена проверена на Odin/Flip; исправлен обнаруженный в кадрах
сбой лицевых morphs в Compatibility. Системный пакет/бинарник портативок пока
не обновлялись до revision 5. Привязки реакций в играх и слоговые рты не добавлены.

**28 октября — реализована основа начисления опыта и Искр.** Backend хранит
награды и прогресс на TrainerOS ID, проверяет RA и не выдаёт одну награду дважды.
Профиль и шапка читают XP/уровень/баланс; доступны последние начисления и настройка
привязки. Выбран первый баланс по поручению владельца. Backend и оболочка на
Odin/Flip обновлены; переходы профиля проверены, настройки и данные сохранены;
живая привязка RA и настоящее начисление владельцу пока не подтверждены.
Поддержка, покупки и торговля остаются открытыми — весь профиль не завершён.
[Механизм и границы](services/backend/progression.md), [поставка/проверки профиля](docs/PLAYER_PROFILE.md#начисление-опыта-и-искр--28-октября).

**28 октября — прежняя сверка, до реализации начисления выше.** Персонаж и перенос
экранов не завершают согласованный профиль: опыт, уровни, начисление и хранение
Искр, поддержка и постоянные покупки ещё не реализованы. В исходниках профиль
всегда показывает неизвестные уровень/баланс; Backend Accounts/Play не содержит
экономической реализации. Переход к следующей функции был преждевременным.
[Фактическая сверка и незавершённые цепочки](docs/PLAYER_PROFILE.md#функциональная-незавершённость--коррекция-28-октября).
Это исправление учёта требований; новой runtime-поставки или проверки устройств нет.

**28 октября — Online собран в общий раздел оболочки.** Lobby, Bazaar, Crates
и Chats получили общий вход; внутри чатов сохранены сообщения, сообщества и
поиск. История, снимки и RetroAchievements находятся в модальном профиле,
а Apps содержит приложения, браузер и файлы. Старые адреса мигрируют, возврат
сохраняет разговор и карточку проекта. Bazaar пока без миров и торговли;
серверная экономика не входит в этот перенос. [Подробности](docs/PLAYER_PROFILE.md#online-навигация-28-октября).
Сборка установлена на Odin/Flip, удалённые переходы и возврат из 3D-профиля
проверены; данные и настройки сохранены. Проверки нового маршрута прошли,
три расхождения расширенных Home/Lobby-тестов записаны отдельно.

**28 октября — общий аватар проверен в Godot и Pocket Golf.**
Исправлен цвет лица в Godot Compatibility; Mobile сохраняет прежний путь.
Новый запускаемый пример и [инструкция разработчику](sdk/AVATAR_QUICKSTART.md)
объясняют подключение, обновления, отзыв профиля и образы соперников.
Настоящий SDK host → Godot → игровая сцена подтвердили загрузку revision 4,
смену внешности после удара и немедленный отзыв личности. Физический ввод и
разные сети остаются отдельной приёмкой. [Проверки](docs/AVATAR_IMPORT_20261027.md#godot-sdk-followup).
Golf 0.1.24 установлен на Odin/Flip: в игре проверены персонаж, портреты и
подключение SDK, затем управляемое завершение. Оболочка и пакет моделей сохранены.

**27 октября — утверждённые модели импортированы в SDK и систему.**
Общий пакет revision 4 содержит исправленное тело с уменьшенной головой,
отдельную майку, четыре принятые причёски и 12 новых пар глаз; старые две пары
сохранены. Гардероб, SDK и серверный рецепт используют общий набор. Установлено
на Odin/Flip: проверены живое отображение, выбор новых глаз, отмена и возврат,
выдача GLB через SDK и совпадение хешей. Профили и настройки сохранены.
Исправленный оригинал тела и авторские компоненты остаются отдельными файлами.
6 avatar + 14 platform + 23 backend теста прошли, UI smoke без ошибок;
внешний Godot-тест пропущен, физическая приёмка отдельно.
[Реализация, поставка и доказательства](docs/AVATAR_IMPORT_20261027.md).

**27 октября — 3D-профиль на портативках и освобождение внутреннего раздела Odin.**
На Odin/Flip установлен общий 3D-персонаж; проверены профиль, гардероб,
изменение причёски, отмена и возврат в Home. Настройки и проверенные таблицы
пользовательских данных сохранены. Обычная сборка требует 3D-зависимости,
вместо скрытого перехода к эмблеме; пять native проверок аватара прошли.
[Поставка и ограничения](docs/PLAYER_PROFILE.md#сборка-3d-профиля-27-октября).
На Odin сборки, кэши и контейнерное хранилище перенесены на microSD с проверкой
копий; на внутреннем разделе свободно более 20 ГиБ вместо считаных мегабайт.
[Правило хранения](docs/ARMADA_PLATFORM.md#build-storage--26-october-2026).
Ограничение эмблемы в предыдущей записи ниже устранено. Экономика, Online и
физическая приёмка остаются открытыми.

**26 октября — рабочий профиль A и Искры / Sparks.**
Профиль открывается почти на весь экран поверх оболочки с затемнением фона.
В core подключены общий 3D-аватар/гардероб, реальная история и последние
подтверждённые RA-достижения с переходами к существующим полным экранам и
возвратом. Плашка имени расширена; рядом размещены уровень и Искры. Валюта
получила общий знак золотой искры в стеклянной монетке. Установлено на Odin/Flip;
проверены реальные окна и переходы, 55 interaction + 9 scoped experience проверок
прошли. [Реализация и проверки](docs/PLAYER_PROFILE.md). Первоначальная ARM64-сборка
показывала эмблему без Qt Quick3D; последующая поставка выше это исправила.
Живые Mastery/баланс/preview поддержки ещё не подключены: интерфейс показывает
отсутствие данных. Объединение Online и удаление прежних входов из GameHub
остаются следующим блоком. Предыдущие записи о макете ниже — исторические.
**27 октября — исправленная основа аватара сохранена отдельно.**
По уточнению владельца из одобренной сборки извлечено само тело с головой,
без майки, обуви и волос. Сохранены уменьшение головы на 8%, правка 92 вершин
у шва шорт, полная сетка, текстуры, скелет, корректирующие формы и анимации.
Добавлены отдельные GLB/Blender, воспроизводимое извлечение и проверка точного
сохранения данных; GLB повторно импортирован и просмотрен в Blender.
[Основная модель и доказательства](assets/avatar/approved/base-body/README.md).
Импорт в SDK/систему остаётся отдельным этапом.

**27 октября — сохранены 12 одобренных вариантов чиби-глаз.**
После изучения игровых референсов пересобрана вторая версия: шесть характеров,
каждый в базовом и более женственном исполнении. Владелец положительно оценил
результат; сохранены отдельные GLB, подготовленное лицо, Blender-сцена и сравнение.
Локальные проверки охватывают 12 вариантов и 24 позы из 8 клипов. Область старых
век локально подготовлена под сменные глаза; прежние одобренные исходники сохранены.
[Файлы, атрибуции и границы](assets/avatar/approved/2026-10-26/chibi-eyes/README.md).
Импорт в SDK/систему, палитры, моргание и движения взгляда ещё не выполнены.

**26 октября — утверждены исправленные анимешные причёски.**
Пересобраны боковые пряди у ушей с сохранением острых пучков; отмеченные
просветы закрыты на проверенных ракурсах. Сохранены Blender-исходник, общий
и отдельные GLB, крупные планы и проверки 24 поз из 8 клипов. Майка, тело,
голова, обувь и анимации сохранены точно. [Файлы и доказательства](assets/avatar/approved/2026-10-26/anime-hair/README.md).
Внешность принята; runtime-пакет и устройства ещё не обновлены.

**26 октября — утверждены майка и новые пропорции аватара.**
В Git сохранены новая отдельная спортивная майка с тонкими лямками,
редактируемый Blender-исходник и голова со всеми причёсками на 8% меньше.
Проверены импорт GLB, 72 отсчёта восьми анимаций майки, сохранение скелета,
весов, UV и неизменённых участков тела. [Файлы и границы проверки](assets/avatar/approved/2026-10-26/README.md).
Это одобренная авторская версия; общий runtime-пакет и устройства ещё не
обновлены. Последующая пересборка причёсок также принята владельцем (см. выше).

**26 октября — выбран профиль A, исправлен состав информации.**
После сверки #262/#263/#178/#202/#205/#206 в макете появились Mastery/уровень,
текущий и потенциальный баланс Coins с отдельной ретродоплатой. RA и игровой
путь размещены информационными блоками с переходами к полным экранам, вместо
вкладок. Проверены семь Qt-рендеров, включая компактный вид, обе темы и состояния
аккаунта. [Контракт и точные границы](docs/PLAYER_PROFILE.md): данные демонстрационные,
серверный кошелёк и перенос runtime этим изменением не реализованы; поставки нет.
Это уточнение заменяет первоначальный состав вкладок макета ниже.

**26 октября — профиль и объединённая Online: новое направление core.**
Подготовлены два изолированных QML-варианта: карточка Trainer и сцена с общим
3D-персонажем. Владелец перенёс My Story/снимки/RetroAchievements в личный профиль,
а Lobby, Bazaar, каталог Crates и чаты — в общую Online вместо Social.
[Состав, входы/возвраты и границы](docs/PLAYER_PROFILE.md). Это макеты и контракт:
новая навигация ещё не реализована и не установлена, цифры/награды демонстрационные.
Предложение «сначала GameHub Bazaar» ниже заменено приоритетом профиля.

**26 октября — разобраны новые требования Economy v2 и Bazaar (#262–264).**
Обновлены [экономика](docs/TRAINEROS_ACCOUNT_ECONOMY_RU.md),
[карта входа/возврата Bazaar](docs/BAZAAR.md) и готовность R108–110/R146–148.
Mastery отделён от Coins; разрешены постоянный игровой контент и недостающие
ретродоплаты поддержки, Crates-игры не создают Coins. Предлагаемый core-блок —
GameHub Bazaar через существующие Lobby/Crates/SDK. Это документация и разбор
исходников, не реализация кошелька/торговли/3D-мира и не новая поставка на устройства.

**26 октября — оптимизации интерфейса установлены на обе портативки.**
Общая production-сборка `9310653d…` включает core `23fa1a21` и завершённые
изменения 3DS/Xbox из `5a7bca7d`. Проверены работающие процессы, переходы
Home/Games/GameHub/Apps и возврат к выбранной игре; ошибок QML в новых процессах нет.
Сверены 2222/1593 защищённых файла, 20 runtime-манифестов на каждом устройстве
и полные записи библиотеки/истории — изменений нет. Игры не запускались;
резервные копии сохранены, перезагрузка не понадобилась. Это ограниченная
проверка доставки, не физическая приёмка или измерение FPS/задержки.
[Состав, доказательства и откат](docs/PERFORMANCE72.md#26-октября-2026--повторная-работа-при-навигации).

**26 октября — ускорена повторная навигация core/main.** Коллекции повторно
используют текущий список, Home — карточки достижений; Games сохраняет текущую
раскладку при уходе на другую вкладку. Оформление сохранено. В сценарии 400 игр /
100 переходов число чтений метаданных снижено с 200 000 до 100, повторные snapshot
достижений — со 100 до 0. ARM64: series 31 и interaction 53 passed, UI-сценарий
Home ↔ Games прошёл. Experience: 25 passed и 3 прежних сбоя, воспроизведённых
до изменений. Последующая общая доставка описана выше и сохраняет работу других
чатов. [Механизм, проверки и границы](docs/PERFORMANCE72.md#26-октября-2026--повторная-работа-при-навигации).
Глубокая/физическая приёмка остаётся на потом; следующий функциональный блок
владелец уточнит отдельным issue.

**26 октября — core: сначала недостающий функционал.** По решению владельца
глубокая/физическая приёмка и полировка выполняются позже. Живые issues сверены
с исходниками: предложены общие браузерные file/prompt диалоги, авторизация
сетевых папок Files, отдельные поля ScreenScraper и результаты System health
по играм. [Точный объём и существующие владельцы](docs/CURRENT_TASKS.md#coremain-функционал-перед-приёмкой--26-октября-2026).
Это планирование core/main, без новой реализации, сборки или установки; другие
рабочие направления и незавершённая приёмка сохраняются.

**26 октября — Xbox System Link:** реализован общий запуск 2–4 независимых Xbox
из Lobby через штатный xemu и существующий ICE/DTLS Ethernet. Свои HDD/EEPROM,
графика и управление сохраняются; сетевой обрыв не закрывает игру. Проверены
групповой транспорт и фактическое подключение native NIC на Flip/Odin;
установлено на Flip/Odin из `7220e65b`, shell `207bc511…`. Сверены живые
процессы, личные файлы, история и остальные 19 пакетных записей; изменений нет. [Контракт и доказательства](docs/emulators/xemu.md).
По решению владельца работа переключена с расширения DS на отсутствующие платформы;
DS на двоих сохранён, группа 3–4 не реализована.

**26 октября — группы 3DS через Lobby:** реализованы 2–4 независимые консоли
через штатную комнату Azahar, отдельные защищённые каналы и адресные приглашения.
Исправлено затянутое завершение комнаты при выходе гостя через интернет-реле.
Проверены native Room/RoomMember, broadcast/unicast и повторное создание группы;
свежая навигация `38cb8947` включена в production-сборку. Установлено и проверено на Flip/Odin: `531e9af1`,
shell `3317a810…`; личные данные, история и 18 других пакетов сохранены.
DS остаётся на проверенном режиме для двоих: общий обмен состояниями/контрольными
точками для 3–4 участников ещё не реализован. [Доказательства](docs/evidence/azahar-groups-20261026/README.md).

**26 октября — завершён разбор навигации Home / Start / Games.**
Исправлены восстановление контекста галереи GameHub и выход из старого локального
профиля Trainer. Полные core/interactions/hall прошли на Windows и ARM64
(7/53/20 passed, 0 failed); два ранее незелёных набора теперь закрыты.
Production установлен на Odin/Flip. Проверены текущий профиль по аватару,
возврат Games ↔ GameHub и фокус Start после Downloads. Сохранения и прежняя
история сохранены; на Odin добавилась одна штатно завершённая сессия после
непреднамеренного запуска при UI-проверке.
[Проверки, хеши, точные изменения данных и границы](docs/evidence/navigation-20261026/README.md).

**26 октября — общая сборка установлена на Odin 2 и Flip 2.**
Сведены main, актуальные SDK/Crates/multiplayer, first-run/OTA и Backend ветки;
старый незавершённый WIP сохранён отдельно. Исправлены возврат CPU governor/GPU mode
после игрового профиля, owner-aware настройки библиотеки и падение пустой библиотеки.
37 suites прошли; проверены WebEngine/клавиатура, реальный power helper на обоих
устройствах и managed запуск/выход Golf с подключением SDK. Личные данные в
проверенном наборе и прежняя история сохранены. Два старых полных набора
навигации ещё требуют разбора; физическая/gameplay/Wine-FEX/внешняя сеть не
объявляются пройденными. [Состав, точные результаты и ограничения](docs/evidence/combined-handheld-20261026/README.md).
Эта доставка заменяет ниже «устройства не подключались» для core/per-game;
публичный OTA feed и новая версия Armada этим проходом не доставлялись.

**26 октября — per-game Performance и загрузка runtime в main.**
Подготовлена компактная панель для PC и эмуляторов: host power presets, GPU MHz,
CPU governor, наследование/сброс и отдельные Proton renderer/sync overrides.
Профиль применяется при реальном запуске и через Apply & save во время игры;
power/GPU/governor меняются без перезапуска, Compatibility — при следующем запуске.
Последовательный канал той же сессии исключает позднее применение к другой игре;
Reset возвращает исходные системные настройки. Временные host-настройки возвращаются
при завершении/ошибке/EOF оболочки, с журналом восстановления. GE-Proton и UMU
скачиваются через задачу Downloads в проверяемый общий кеш, без автосмены pin.
[Механизм, upstream и границы проверки](docs/GAME_PERFORMANCE.md).
Устройства не подключались. Аппаратная приёмка горячего применения, ручные CPU MHz/TDP/fan curves,
полная FEX-матрица и реальная Linux/Armada-приёмка остаются открытыми.
Первый SteamRT bootstrap пока исполняется самим UMU и требует сети;
Proton-кеш не равен полностью готовому offline-первому запуску.
Ниже прежнее отсутствие runtime-downloads относится к предыдущему проходу.

**26 октября — настройки PC-игр и оформление импорта в main.**
Добавлены обложка и необязательный Steam-ярлык, компактные Game settings с
исполняемым файлом, рабочей папкой, аргументами, выбором установленного Wine/Proton,
компонентами и запуском патча в окружении игры. Смена runtime подготавливает
отдельную копию prefix и сохраняет предыдущую; Steam-ярлык использует актуальную
регистрацию и общий жизненный цикл, с единственным владельцем ремаппинга.
[Реализация, проверки и ограничения](packaging/pc/README.md#pc-game-settings--26-october-2026).
Это локальная подготовка: Odin/Flip не подключались и не обновлялись.
Загрузка новых runtime, расширенная FEX-матрица и реальная Steam/Wine/SD-приёмка
остаются открытыми. Предыдущее отсутствие artwork/Steam ниже относится к первому
проходу 26 октября, а не к текущим исходникам. #247–250 целиком не закрыты.

**26 октября — подготовка PC import/install в main без устройств.**
Добавлены два входа: установка EXE/MSI/Linux и импорт готовой папки,
ZIP/7Z/RAR либо папки выбранного executable. Общая очередь Files/Downloads
показывает распаковку и отмену; регистрация требует выбора игрового файла,
названия и рабочей папки. Установщик использует отдельный prefix, существующий
процессный supervisor, окна Apps и маппер контроллера. Журнал сохраняет
незавершённый импорт; удаление требует подтверждения и проверки владения папкой.
[Механизм, проверки и точные остатки](packaging/pc/README.md#pc-import-and-installer-preparation--26-october-2026).
Это исходники и локальные проверки, не установленная сборка: Odin/Flip заняты
другим чатом и не использовались. Backup/Restore ведётся отдельно.
Home+X вызывает/скрывает общую клавиатуру; одиночный Home срабатывает при
отпускании. Подготовлен ввод в принадлежащие запущенной игре/приложению окна
X11/Xwayland с проверкой фокуса и возвратом управления после отпускания кнопок.
Реальный ввод в Armada, artwork/Steam и менеджер runtime остаются открытыми;
#248/#249 целиком не закрыты.
## 26 октября — группы PS2 LAN и GameCube BBA

Добавлены 2–4 независимые консоли через обычный Lobby: отдельные соединения
гостей, общая LAN identity и пересылка между гостями. Обрыв сохраняет игру;
PS2 карты, Dolphin временный прогресс и новая Crates recovery сохранены.
[Контракт, проверки и доставка](docs/emulators/native-lan-groups.md).
`8751ae05` установлен на Flip/Odin: production `102adeb3…`, группы 2/3/4 и
обрывы прошли с установленными helpers. Личные данные/история и 17 других пакетов
сохранены. В общем library suite остаются 3 прежних несоответствия тестов;
целевые multiplayer/Crates проверки прошли.
[Подробные результаты](docs/evidence/native-lan-groups-20261026/README.md).


**26 октября — native multiplayer группой:** снят парный предел запуска Dreamcast
Online, добавлены 2–4 Naomi кабинета с пересылкой через портативку хозяина, ожиданием
полного состава и сохранением игры при обрыве. Исправлены cabinet session marker
для Home и изоляция путей без скрытия Vulkan ICD. [Контракт и статус](docs/emulators/flycast-groups.md).
Групповая реализация не означает четыре места в каждом игровом режиме; serial/GGPO
сохраняют собственные ограничения. `ac71fc83` установлен на Flip/Odin: production
`53027e6b…`, 4/4 shell suites, 2/2 transport suites и маршрутизация 2/3/4 кабинетов
прошли; личные данные и остальные 18 пакетов сохранены.
[Точная поставка](docs/evidence/native-groups-20261026/README.md).

## 26 октября 2026 — Dreamcast Online с собственными VMU

Владелец принял отдельный **Online (in-game)**: Lobby подготавливает сеть и запускает
игру после Ready/Start, затем участники выбирают комнату внутри игры. Реализованы
распознавание дисков по внутреннему коду, собственные постоянные VMU/flash с защитой
возврата и общий Home/exit. Потеря Lobby не закрывает игру и не вызывает автозапуск.
Прежние GGPO/cabinet и свежие изменения Crates `8354cc75` сохранены.
Реализация `62e97022` доставлена на обе портативки: production `83cceb33…` и native
`993dbf4d…`. Подтверждены Vulkan startup, общий Home/exit и возврат/reopen VMU/flash;
проверенные личные файлы, история и другие пакеты сохранены.
[Точные результаты](docs/evidence/dcnet-20261026/README.md).

[Проверки, точная поставка и оставшиеся границы](docs/emulators/flycast-dcnet.md).
Исследовательская отметка ниже «решение ожидается / интеграция не выполнена» заменена
этой реализацией. Реальный совместный матч через внешний сервис ещё не подтверждён.

## 26 октября 2026 — исследование родного Online Dreamcast

На Flip/Odin подтверждён установленный Flycast 2.7 с DCNet; найден и проверен
способ передать отдельное окружение внутри Flatpak. DCNet обслуживает игровые
сервисы, но не выбирает общую комнату друзей автоматически. Предложен отдельный
Lobby-режим с ручным входом в матч; решение владельца ещё ожидается.
[Конкретный путь и границы](docs/emulators/flycast-dcnet.md).
Интеграция, постоянные VMU и запуск ещё не выполнены; новой поставки нет.
Более свежая параллельная оболочка Crates на обеих машинах сохранена.

## 26 октября 2026 — отдельные arcade-кабинеты

Для поддерживаемых native Flycast игр Naomi / Naomi 2 / Atomiswave добавлен
двухместный LAN-режим через общий GameHub Lobby. У каждого свой автомат и экран;
соединение готовится через существующий ICE/DTLS. Совместимость проверяет native
ROM decoder; личные EEPROM/NVRAM не подключаются. GGPO сохранён отдельным режимом.

[Контракт и оставшиеся возможности](docs/emulators/flycast-cabinet.md),
[проверки и состояние поставки](docs/evidence/cabinet-link-20261026/README.md).
Native Dreamcast Online/DCNet и 3–4 кабинета этим не реализованы.
Перед доставкой обнаружено параллельное обновление Crates: его исходный коммит
`b92e48a8` объединён, Update и автоматические обновления сохранены; 23 теста Crates
и повторная проверка multiplayer lifecycle прошли.
Совмещённая версия `776bbb25` установлена на **Flip и Odin**: shell/package
сверены, ошибок QML нет; история, проверенные личные файлы, Crates active/data
и остальные 17 пакетов эмуляторов сохранены. Предыдущая оболочка оставлена для отката.

## 26 октября 2026 — NetPlay для Naomi / Naomi 2 / Atomiswave

К существующему Lobby подключён общий Flycast Dojo GGPO для трёх аркадных семейств:
Nearby/Online, ручной Start, проверка ZIP/7z/parent/BIOS/GD-ROM и отдельный временный
прогресс. Нет списка избранных названий; используются определения самого эмулятора.
Helper/native suites прошли, Dolphin Blue достиг общей native-сессии на Flip/Odin.
[Реализация и ограничения](docs/emulators/flycast.md#naomi--naomi-2--atomiswave--26-october-2026),
[состояние доставки](docs/evidence/arcade-netplay-20261026/README.md).
Реализация `f8b90298` установлена на **Flip/Odin**: обе оболочки работают,
история и проверенные личные файлы сохранены, другие emulator packages не изменены.
Cabinet link и native Dreamcast services этим не реализованы. Пять нечитаемых
Atomiswave архивов записаны отдельно; исходные ROM сохранены.

**26 октября — оставшиеся multiplayer-форматы объединены в один проход.**
На Flip/Odin установлены native CIA/ZCIA установка с отменой/восстановлением
и учётом update/DLC, Dolphin ELF/DOL/NFS и списки дисков PS2/Dolphin.
Личные сохранения и стабильные библиотечные карточки отделены от заменяемого
content; запуск остаётся явным. Сохранена новая поставка SDK/Crates через merge
`a6c1518e`; реализация `a21d9a50`, production shell `45b97fc1…`. Native проверки
прошли, история и проверенные личные файлы сохранены. [Проверки, доставка и настоящие границы](docs/MULTIPLAYER_CONTENT_FORMATS.md#единый-проход-оставшихся-форматов--26-октября-2026).
## 26 октября 2026 — восстановление Crates после прерывания

Установщик получил журнал и восстановление без сети: до фиксации остаётся
прежняя версия, после неё завершаются ярлык и очистка. Downloads распознаёт
уже выполненную операцию, сохраняет очередь/паузы и позволяет повторить очистку
после удаления записи пакета. Переустановка возвращает ту же игру в библиотеку;
данные разных владельцев остаются. Оболочка и helper установлены на Odin/Flip:
26 тестов Crates, проверки библиотеки/SDK и по 13 проверок установленного helper
прошли, включая SIGKILL в первой установке, обновлении и удалении. Личные игры
не удалялись; сохранены 882/1463 файла Crates и история. Физический сбой питания,
ввод и полный цикл произвольного внешнего пакета остаются открыты.
[Изменения, проверки и доставка](docs/evidence/crates-recovery-20261026/README.md).

## 26 октября 2026 — корзина вместо Manage в Crates

У установленного проекта красная корзина сразу открывает подтверждение удаления,
без промежуточного меню. Select делает то же с контроллера; исходный выбор —
Cancel, данные и сохранения остаются. Update остаётся основной кнопкой. Новая
оболочка установлена на Odin/Flip; открытие подтверждения и отмена проверены
программным вводом на обоих устройствах, 23 теста и UI-сценарий прошли.
[Проверки и доставка](docs/evidence/crates-remove-20261026/README.md).

## 26 октября 2026 — простое обновление Crates

Выбор версий удалён из карточки и управления контроллером. При новом релизе
Update заменяет Play/Open; после установки возвращается запуск. Добавлена
сохраняемая настройка Automatic Crates updates в Installed software: фоновая
проверка и обновление установленных совместимых пакетов через общую очередь,
с ожиданием завершения игры. Отмена/пауза/ошибки не запускают бесконечный повтор;
более новая локальная сборка не понижается до старой из каталога. Указание
Versions в прежних записях относится к историческому интерфейсу. Оболочка установлена
на Odin 2 и Flip 2; пакеты и игровые данные сохранены. 23 профильных теста и UI-сценарий
прошли. Автоматика исходно Off; физическая приёмка и обновление следующего публичного
пакета остаются открыты, два прежних падения общих CoreTests отдельно зафиксированы.
[Проверки и фактическая доставка](docs/evidence/crates-updates-20261026/README.md).

## 26 октября 2026 — общий SDK и Crates доставлены на Odin/Flip

Обе портативки получили совмещённую оболочку с group SDK, Backend account и Play
scorecards; сохранены актуальные изменения Local Lobby, форматов и интерфейса.
Установлены Golf 0.1.23, Artillery 0.1.4 и восемь аркад 0.1.3. Проверены реальные
SDK capabilities, перезапуск оболочки и запуск/управляемое закрытие всех десяти
игр на каждом устройстве. Сохранены игровые данные, история и резервные копии.
ARM64: Account/Platform прошли, SDK подключил 16 TLS peers; аркады 43/43,
Artillery 10/10. Это не физическая или different-network приёмка.
[Происхождение и доказательства](docs/evidence/crates-devices-20261026/README.md).

**26 октября — исправленный PS1 reader установлен на Flip/Odin.**
Оболочка `fcff5356` и отдельный пакет CBN/CBIN доставлены на обе портативки.
Native проверки reader прошли на каждой; оболочки запущены без ошибок QML,
история и проверенные личные файлы сохранены. Предыдущие сборки оставлены для
отката. [Хеши и границы поставки](docs/MULTIPLAYER_CONTENT_FORMATS.md#cbncbin-исправленный-native-reader).

**25 октября — устранён native-дефект сжатых PS1-образов.** В исходниках
подключён отдельный исправленный PCSX-ReARMed для CBN/CBIN и содержащих их M3U:
библиотека, обычный запуск и NetPlay используют проверяемый пакет. Исправлены
последний индекс, границы чтения и поиск sidecars; остальные PS1-форматы сохраняют
прежнее ядро. Native reader (139 случаев) и ARM64 проверки запуска/RetroArch
прошли. Доставка записывается отдельно в [таблице форматов](docs/MULTIPLAYER_CONTENT_FORMATS.md#cbncbin-исправленный-native-reader).
CIA/ZCIA остаются незавершённой цепочкой установки/идентификации;
[штатный путь Azahar изучен](docs/emulators/azahar.md#ciazcia-installation-boundary--25-october-2026).

**25 октября — общий multiplayer-проход доставлен на Flip и Odin.**
Перед доставкой объединены новые изменения core/main, включая Touch/PC-клавиатуру,
браузер, загрузки и системные панели; собрана production ARM64-оболочка `1307170e`.
Установлены PSP reader, Dolphin NetPlay/BBA и обновлённый PS2 reader/каталог.
Обе оболочки запущены, пакеты сверены; история и проверенные личные файлы сохранены,
ошибок QML нет. Шесть native suites и проверки helpers на каждой портативке прошли.
[Точная поставка, хеши, откат и границы](docs/MULTIPLAYER_CONTENT_FORMATS.md#доставка-на-flip-и-odin--25-октября-2026).
Прежние отметки «не установлено» для этого набора ниже теперь исторические.

**25 октября — общий проход по форматам мультиплеера, исходники и пакеты.**
Подготовлены PS1 CCD/TOC/MDS и raw-образы, PS2 CSO/ZSO/GZ/BIN/IMG/MDF/NRG,
PSP CHD, Dreamcast GDI/CDI/CUE/M3U, Dolphin TGC/split-образы/WAD каналов,
DS ZIP/7z и дополнительные native форматы 3DS. Учитывается полный состав
образа; личные сейвы DS сохраняют привязку к ROM внутри архива. Существующие
сетевые режимы и ручной Start сохранены. Проверки семи профильных наборов,
целевые проверки библиотеки/PS2 helpers, ARM64 native readers и Windows
production-сборка прошли. ARM64 PSP/Dolphin пакеты собраны; портативки
не подключались и не обновлялись. [Общая таблица, артефакты и настоящие
оставшиеся ограничения](docs/MULTIPLAYER_CONTENT_FORMATS.md) заменяют прежние
предложения расширять контейнеры по одной консоли за проход.

**25 октября — автоматическое обновление доступности мультиплеера, исходники.**
Lobby учитывает изменения зависимых дисков, дорожек, дополнительных данных PS1
и проверяемых BIOS, включая восстановление отсутствующего файла. Фоновая проверка
метаданных не читает ROM целиком; неизменившиеся результаты RetroArch сохраняются.
Пересчёт каталога не завершает текущую игровую пати. Сборка Windows и три
затронутых набора проверок пройдены. Устройства не подключались.
[Механизм и границы](docs/RETROARCH_MULTIPLAYER_PROFILES.md#dependency-aware-lobby-refresh--25-october-2026).

**25 октября — PS1 PBP/M3U/ISO в NetPlay, исходники.** Расширен общий механизм
без списка названий: сравниваются контейнер PBP, все диски M3U и sidecar-файлы.
ISO больше не отсекается регистрацией PS1. Сеанс запускается с первого диска
и временными картами; личные настройки не меняются. Устройства не подключались
и не обновлялись. Сборка Windows, проверки RetroArch/Standalone и интеграция
runtime_multiplayer пройдены. [Реализация и ограничения](docs/emulators/pcsx-rearmed.md#pbp-m3u-and-iso-admission--25-october-2026).

**25 октября — ZIP/7z в мультиплеере GB/GBC/GBA/N64, исходники.** Общий читатель
извлекает один подходящий картридж для прежнего сетевого режима. Одинаковый ROM
совпадает в архиве и без него; несколько игр в одном архиве не выбираются наугад.
Сохранены привязки личных сейвов, защита возврата и очистка временных файлов.
Проверены ZIP/7z на Windows и ARM64/QEMU, подготовка RMG и возврат GB/GBA SRAM.
Устройства не подключались и не обновлялись. [Реализация и границы](docs/HANDHELD_MULTIPLAYER.md#zip7z-cartridges--25-october-2026).

**25 октября — PSP CSO/PBP в мультиплеере, исходники и ARM64-пакет.**
Общий Ad Hoc теперь получает идентичность этих форматов через штатные читатели
PPSSPP; PS1 EBOOT отклоняется. Сохраняются точное совпадение файлов, существующая
сетевая сборка и обычные сохранения. Проверены чтение сжатых блоков, повреждённые
контейнеры, проверка утилиты и запуск по исходному пути. Портативки не подключались;
для доступности новых форматов потребуется доставка оболочки и helper-пакета.
[Сборка, проверки, ограничения и откат](docs/emulators/ppsspp.md#csopbp-multiplayer-identity--25-october-2026).

**25 октября — сняты лишние фильтры игр в Lobby, исходники.** Метаданные
«1 локальный игрок» больше не скрывают самостоятельные Link/wireless/LAN машины
GB/GBC/GBA, PSP, DS/3DS и PS2/GameCube/Vita. GameCube NetPlay принимает также
RVZ/WIA/GCZ/CISO через родной reader; добавлены WIA в библиотеке, DS SRL и 3DS
`.3ds` во всей цепочке запуска. BBA допускает LAN-семейства без прежнего списка
отдельных регионов. Обычный Dolphin NetPlay не привязан к трём названиям.
Лимита количества доступных игр в picker нет; оставшиеся форматы/механизмы
перечислены в [аудите](docs/EMULATOR_MULTIPLAYER_MATRIX.md#аудит-доступности-игр-в-lobby--25-октября-2026).
Целевые проверки запуска/Lobby/сейвов прошли, DS/3DS admission дополнительно
проверен в Linux ARM64 через QEMU. В полном LibraryTests остаются три сбоя
Settings/World editing, записанные в аудите. Портативки недоступны, установка
не выполнялась.

**25 октября — GameCube LAN/BBA, реализация в исходниках.** В дополнение к
существующему Dolphin NetPlay добавлен режим двух независимых консолей со своими
экранами. Lobby предлагает LAN для трёх семейств игр при наличии проверенного
пакета; Start ручной, соединение готовится автоматически. Используется штатный
Dolphin TAP server и общий ICE/DTLS без нового сервера/VPN/TAP-интерфейса.
Карты памяти временные, личные сохранения не подключаются. Исправлен upstream
цикл чтения BBA после обрыва. Полные ARM64-пакеты Dolphin и LAN-транспорта уже
собраны без портативок; запуск/зависимости проверены через QEMU, транспорт прошёл
16 сетевых сценариев. Рецепт кросс-сборки и проверка упаковки сохранены в репозитории.
Linux-транспорт, изменённый TAP-класс, интерфейс и тесты оболочки проверены;
ARM64-сборка обновлённой оболочки и установка ещё не выполнены.
[Механизм, доказательства и ограничения](docs/emulators/dolphin.md).


**25 октября — Local Lobby без аккаунта, реализация в исходниках.** В GameHub
добавлен локальный каталог и неизменяемый тип комнаты Local/Online. Устройства
в общей сети находят комнаты автоматически; вход подтверждает хозяин. Сохранены
общие выбор игры/голосование, места, Ready, явный Start и защищённый возврат.
Смена аккаунта Fluxer не меняет Local-комнату; разрыв восстанавливает членство
без автоматического запуска игры. Локальные ключи, TLS и журналы отделены от
провайдера; облачные чат/голос/трансляции в Local отсутствуют. Общий PC LAN #251
остаётся отдельной незавершённой связкой. Поставка на занятые портативки не
выполнялась. Четыре профильных CTest-набора, 38 проверок Social/Lobby и Local QML-сценарий пройдены. [Механизм, проверки и границы](docs/OFFLINE_LOBBY.md).

**25 октября — снят допуск только Battlefront II для PS2 LAN.** По просьбе
владельца в исходниках доступны все 56 названий сохранённого LAN-списка через
общий транспорт; каталог сопоставляет 164 serial изданий. CRC-список одной игры
снят, но фактический образ/CRC/runtime между участниками по-прежнему сравниваются.
Региональные ограничения сохранены; это доступность для проб, а не отметка
совместимости всех игр. Шесть новых проверок (включая 164 синтетических ISO) и
24 существующие проверки PS2 пройдены. Установка пока не выполнена: портативки
заняты другим чатом, обращений к ним не было. [Доказательства](docs/emulators/armsx2-lan.md).

**25 октября — подготовка PS2 LAN без обращений к портативкам.** Исправлена
подготовка приватных настроек: ошибки копирования не оставляют готового сеанса,
повторная попытка допустима; смена соединения, runtime, личного каталога настроек,
запроса или копий INI до старта блокирует запуск. Пройдены 12 локальных проверок
launcher, 7 конфигурации и 5 чтения дисков. Изменение исходников ещё не установлено.
Владелец отдельно подтвердил LAN Battlefront II после завершения настройки сети.
Потеря ввода и графические искажения в системной утилите остаются открытыми;
Battlefront отложена по его решению. [Доказательства](docs/emulators/armsx2-lan.md),
[таблица игр](docs/MULTIPLAYER_TESTED_GAMES.md#ps2).
**25 октября — лёгкое окно Downloads, установлено на Flip/Odin.** Очередь занимает
ширину панели, команды выбранной задачи открываются отдельно. Back возвращает
к списку; исчезновение команды при обновлении не подменяет выбор. Сохранены общие
провайдеры, порядок, пауза/отмена и работа очереди после закрытия. Пройдены
профильные unit/QML-проверки и ARM64 build, просмотрены реальные списки на обеих
портативках. Физический ввод остаётся открытым. Полный ScreenScraper-набор имеет
отдельный незакрытый отказ таблицы платформ на Xbox.
[Проверки и границы](docs/CONTROLS78_HOME_START.md#downloads-20261025).

**25 октября — браузер и общая клавиатура: мобильное поведение ввода.**
Ввод сайта идёт непосредственно в Chromium с сохранением фокуса/выделения,
без копирования всего поля и пароля в отдельный редактор. Добавлены Tab/Enter,
Hide без отмены текста и уменьшение страницы над клавиатурой. Обычные формы
получили курсор/выделение, редактирование в середине, Paste, Shift/Caps Lock,
повтор удаления и свайп курсора по пробелу. По последнему решению владельца
добавлен отдельный Touch-режим с четырьмя рядами по образцу iPhone/iPad:
ввод при отпускании, скольжение к соседней клавише, акценты по удержанию,
трекпад на удерживаемом пробеле, двойной пробел и быстрый Shift/123 со скольжением.
Стандартная полноразмерная PC-раскладка с настоящим numpad сохранена.
Layout выбирает Touch/PC и независимо отключает в PC F-ряд, навигацию, системные клавиши и numpad;
освободившееся место используется оставшимися клавишами. Выбор сохраняется
для Trainer. Работают Ctrl-сочетания и отдельные коды клавиш; передача
экранной клавиатуры в DOS/PC-игры пока не подключена.
Production-сборка установлена на Odin и Flip; ввод и переключение Layout проверены
в обычной оболочке обоих устройств, включая Touch → PC → Touch и повторный вход.
Сенсорный 50-шаговый сценарий прошёл в светлой/тёмной темах, прежний PC-сценарий сохранён.
Реальный Chromium на Odin прошёл изолированный сценарий с iframe другого origin,
shadow DOM, паролем и textarea; профильные и Settings/Downloads UI-проверки проходят.
Автокоррекция, предиктивный словарь и набор слов свайпом не добавлены.
Полный старый `interactions` имеет описанные отдельно отказы. Физическая приёмка,
разнообразные авторизации и полный #230 остаются открытыми.
[Механизм, воспроизведение и доказательства](docs/BROWSER71_IMPLEMENTATION.md#мобильный-ввод--25-октября-2026).

**25 октября — core: медиа, микшер с микрофонами, коллекции и System health на Odin/Flip.**
Добавлены ранний missing-only и безопасное обновление полей ScreenScraper,
исправление сопоставления игры, локальные видео по умолчанию и настройки превью.
Start → Sound объединяет реальные аудиопотоки, микрофоны и выходы. Коллекции
получили вложенные условия, preview и ручные исключения. Settings → System —
проверку setup через адаптеры и локальный архив диагностики по белому списку.
[Объём, текущие проверки и остающаяся приёмка](docs/CORE_POLISH_20261025.md).
Подтверждены работающие бинарники, БД, UI, независимость беззвучных потоков,
управление входом Odin и локальный TAR. У Flip гарнитурный вход сейчас недоступен.
Физическая приёмка, полные #65/#80/#81 и устаревший комплексный smoke-тест
диагностики остаются открытыми; профильные и новые UI-проверки проходят.

**25 октября — Downloads с правой панелью сведений и отдельный ScreenScraper.**
Прежний широкий список с отдельным окном команд отклонён владельцем. Теперь
слева очередь с Pause/Cancel/Download first и перетаскиванием, справа описание,
действия и настоящая байтовая телеметрия. Browser/Crates исполняют собственные
последовательные очереди; обычным файлам Browser/Social можно заранее назначить
папку и перенести после завершения через Files. Crates устанавливается штатно,
без выбора папки. ScreenScraper показывает текущую игру/остаток и карточки выбора
в своём информационном виджете; сильные совпадения названия на той же платформе
принимаются автоматически, ручной выбор сохраняется отдельно от медиа-профиля.
Полный #65, физическая приёмка и известный отказ таблицы платформ Xbox остаются
открытыми. [Реализация, проверки и поставка](docs/CONTROLS78_HOME_START.md#downloads-details-20261025),
[границы ScreenScraper](docs/SCREENSCRAPER.md).

**25 октября — Armada обновлена на обеих портативках.** Flip/Odin загружены на
`20261025.1ed5b2b` / Linux `7.2.6` официального канала testing. На Flip ADSP и
встроенная звуковая карта восстановились после обновления без отдельного патча.
На обеих проверен беззвучный поток до аппаратного PCM; Flip оставлен на 20%,
Odin на 0%. TrainerOS запускается автоматически, базы/проверенные настройки
сохранены, прежние deployments закреплены для отката. Физическое прослушивание
остаётся открытым. Обновление заменило локальное ядро Iris; прежние проверки
геометрии/IDR не подтверждают новый модуль. [Поставка и границы](docs/ARMADA_UPDATE_20261025.md).

**25 октября — аудиовыход из Volume, установлено на Odin/Flip.** Нажатие значения
громкости со стрелкой или `Y Audio output` открывает компактный список системных
выходов. Ползунок/mute сохранены; недоступный разъём помечается, выбор проверяется
повторным чтением. Используется DeviceService; отдельный выбор устройства звонка
не переписывается. Пройдены профильные native/QML-тесты, просмотрены оба устройства.
На Odin реальный default и беззвучный поток переключены через UI туда/обратно;
временный выход удалён, громкость 0%. [Доказательства](docs/CONTROLS78_HOME_START.md#audio-20261025).
Физические наушники, прослушивание и работа всех игр/хостов ещё не проверены.
На Flip первоначально не было звуковой карты из-за раннего отказа загрузки ADSP.
Уточнение: сжатая firmware на rootfs присутствовала. После последующего
[обновления Armada](docs/ARMADA_UPDATE_20261025.md) встроенные выходы восстановились;
проверены экран выбора и беззвучный поток до аппаратного PCM.

**25 октября — Bluetooth в Start, установлено на Odin/Flip.** Виджет открывает
лёгкий список устройств с поиском, сопряжением/кодом, подключением, отключением
и подтверждаемым Forget. Радио переключается отдельно внутри окна. Закрытие
отменяет незавершённую операцию; быстрый повторный вход не принимает старые
списки/коды. Используется общая служба Settings, новый backend не создавался.
Пройдены тесты контроллера и QML, на Odin проверены реальный список, поиск и
возврат в Start, на Flip — пустое состояние. [Доказательства](docs/CONTROLS78_HOME_START.md#bluetooth-20261025).
Физическое сопряжение, звук гарнитуры и ввод Bluetooth-контроллера ещё не проверены.

**25 октября — ремонт Start и редактора виджетов.** Панель получила плоское
оформление обеих тем, CRT-фон в Dark, читаемые состояния и строку с полным
названием выбранного виджета. Страницы доступны и при редактировании; есть
сенсорные Move/Place/Cancel, перенос за край, обмен одинаковых виджетов и свайп.
Отмена возвращает всю раскладку и страницу; размер сначала меняется на месте.
По уточнению владельца Wi-Fi/Bluetooth/Airplane занимают по 1×1, Downloads
и Storage — по 4×4; Downloads показывает несколько задач с прогрессом. Сохранены
скрытие и прочие размеры, пересечения перенесены на соседние страницы. [Изменения и доказательства](docs/CONTROLS78_HOME_START.md#start-20261025).
Установлено на Odin/Flip; проверены интерфейс, перелистывание и отмена переноса.
Физическое управление владелец отложил. Полный R116/#233 и все сценарии встроенных
виджетов не закрыты; SDK, OTA и игровые сетевые механизмы не расширялись.

**25 октября — Settings, контроллеры и Light/Dark на Odin/Flip.** Сохранён лёгкий
экран настроек с тонкими разделителями. Добавлены калибровка стиков/триггеров
с живой схемой, захват кнопки и сочетаний клавиш, tap/hold/double, копирование
раскладок и подписанные кольца с готовыми наборами и preview. Light/Dark хранится
отдельно для каждого Trainer; Dark получил почти чёрный фон, графитовую рамку
и статичную CRT-текстуру под содержимым. [Контракты и проверка](docs/INPUT_PROFILES.md).
Оболочка и помощники установлены на обе портативки; проверены хеши работающих
бинарников. На устройствах проверены переключение темы и Settings; на Odin —
живые оси, сохранение временного профиля Pong, запуск, Home/Continue/Exit и
освобождение InputPlumber. Физическое качество калибровки/жестов, hotplug,
управление PC-играми и все хосты остаются открытыми. R011/R013/R019 и полный
аналог Steam Input не объявляются завершёнными. Installer/OTA, SDK и multiplayer
в этой работе не расширялись.
## Публичные игровые профили — 26 октября 2026

Accounts хранит подтверждённое имя Fluxer и ограниченный рецепт общего SDK-аватара. Таблицы возвращают карточки участников без внешних привязок и секретов; изменение внешности не меняет зачёт. Пройдены 68 серверных тестов, native account/SDK и реальный четырёхместный Golf. Имя обновляется при следующем OAuth-входе; полный lifecycle удаления аккаунта не реализован. [Контракт](services/backend/profiles.md).


**25 октября — реальный Golf подключён к общим результатам.** Объединены
подготовленный групповой SDK и Backend play (`e6824106`). В Crates подготовлен
Golf 0.1.22: состав/вступление каждого, Start, карточки всех участников, общее
решение/таблицы и отдельный матч реванша. 2/4 индивидуально, 4–8 командами по 2–3;
журнал и повтор сохраняют Player/operation identity. Соло/боты вне зачёта.
Неизменные правила острова зарегистрированы на работающем Backend; четыре
production таблицы пустые. [Приёмка](docs/evidence/backend-golf-20261025/README.md):
полная Linux-сборка, SDK/TLS-16, настоящие игровые процессы → HTTP/DB/worker
на 2/4/5/8, casual fallback, игровой рендер, три экспорта и Linux-пакет.
Портативки/GitHub не трогали. Это заменяет прежнее «реальные игры не подключены»
ниже для Golf; public profile names/avatars, более сильная проверка физики,
рейтинг/турниры/экономика и остальная приёмка остаются открытыми.

**25 октября — SDK, серверные матчи, результаты и общие таблицы.** Установлен
Backend `play-20261025` с миграцией 0005. Общий scorecard preview принимает 2–16
участников; каждый вступает сам, Start фиксирует состав. Поддержаны команды 2/3,
включая 2 против 3, общий счёт стороны, receipts/retries и ограниченные grants,
которые host не передаёт игре. Worker проверяет карточки; согласие всех участников
даёт peer_confirmed, противоречие снимает результат из общих records/wins/statistics.
Есть ничьи 1,1,3, история, уникальные побеждённые, revision pagination/around и
операторский void без удаления исходных решений. S01/S10/S14 используют прежние
account, queue, receipt и outbox, не отдельную систему Lobby.
[Приёмка](docs/evidence/backend-play-20261025/README.md): 57 серверных тестов,
полная Linux-сборка и account/SDK/Settings checks; пять настоящих native hosts →
SDK → HTTP → PostgreSQL/worker, личный матч и 2 против 3, спор/replay/таблицы.
Публичные проверки и изолированный restore прошли; live Lobby сохранён.
В реестре включена только явно названная SDK-демонстрация, production-результаты
не создавались. **Не сделаны:** подключение реальных игр/экранов, точные Golf rules
и проверка физики, trusted-build admission, Elo/статус, турниры, экономика и
оставшаяся эксплуатационная приёмка. Портативки не подключались, GitHub push нет.
Это уточняет прежние «scoped grants/results не реализованы» ниже только в рамках
[нового контракта](sdk/PLAY.md), не объявляет весь Backend завершённым.

**25 октября — вход без ручного кода и привязка оболочки/SDK.** На сервере установлен
`native-return-20261025`: проверенный Fluxer callback возвращает одноразовое
подтверждение на локальный listener, а host получает и хранит сессию отдельно.
Settings получили вход/отмену/выход с общими touch/controller действиями;
безопасное хранилище и refresh изолированы по local Trainer, поздние callbacks
старого владельца не принимаются. Открытие браузера использует существующий
Apps launch guard. SDK `account.identity:1` выдаёт только Player UUID/состояние,
смена аккаунта отзывает старое соединение. Локальный Trainer и Social token независимы.
[Приёмка](docs/evidence/backend-native-return-20261025/README.md): 43 Backend,
12 клиентских checks, 13 SDK passed (1 прежний Godot test skipped), Settings QML
без warnings, полная x86_64-сборка, живой native return/refresh/revoke и restore БД.
На портативки не устанавливалось; целевой vault/foreground/физический ввод,
cleanup при удалении Trainer, scoped grants, push revocation и recovery ещё открыты.
Это заменяет прежнее состояние «native return/SDK не подключены» ниже;
R089 и полный Backend не объявляются завершёнными. GitHub push не выполнялся.

**25 октября — серверный вход через Fluxer включён и проверен.** Секрет отдельного
приложения владельца сохранён на сервере, callback зарегистрирован, OAuth overlay
включён. Живые отмена/consent/повторный вход, выдача сессии, refresh и отзыв прошли;
повторный вход сохранил Player UUID, временные серверные сессии отозваны.
Исправлена политика страницы, из-за которой браузер не передавал Origin формы;
проверки Origin/cookie сохранены. 34 серверных теста и 7 публичных проверок прошли.
[Установленная версия и приёмка](docs/evidence/backend-oauth-live-20261025/README.md).
На этом этапе native return, хранение сессии оболочкой и SDK binding ещё
отсутствовали; они реализованы следующим проходом выше. R089/recovery остаются
открытыми. Портативки не проверялись.

**25 октября — приложение владельца и HTTPS для Backend.** Отдельное OAuth-приложение
**TrainerOS** создано в постоянном аккаунте владельца. Подключён
`https://traineros-api.abysstail.art` через собственный tunnel: `/v1/*` и health/live,
без внешних readiness/OpenAPI и без изменений Lobby/Crates. Семь read-only
проверок публичных маршрутов прошли. На этом этапе секрет/callback/live OAuth
ещё ожидали подтверждения владельца; эта зависимость закрыта следующим проходом выше.
Принят обычный вход с возвратом в TrainerOS без обязательного ручного кода;
native return и shell/SDK binding остаются реализацией, а не готовой функцией.
[Условия и проверка](services/backend/accounts.md),
[свидетельство](docs/evidence/backend-oauth-setup-20261025/README.md).

**25 октября — серверный модуль аккаунтов через Fluxer.** Реализованы постоянный
TrainerOS ID по подтверждённому subject Fluxer, одноразовые попытки входа с PKCE,
подтверждение кодом с устройства, отдельные access/refresh, ротация/отзыв сессий
и событие отзыва в outbox. [Контракт и условия активации](services/backend/accounts.md).
Код и миграции установлены на сервере. Первоначальная поставка была с выключенным
входом; регистрация приложения, HTTPS и живая активация доставлены последующими проходами выше.
Имеющийся Lobby Directory не менялся. Проверки с
изолированной PostgreSQL и контролируемым OAuth-провайдером не означают живой
вход в Fluxer. [Свидетельство](docs/evidence/backend-accounts-20261025/README.md).
R089 остаётся открытым: shell/SDK binding и recovery не приняты; live OAuth принят выше.

**25 октября — общий Backend установлен на сервере.** По новому указанию владельца
сборка и runtime-проверки перенесены на существующий сервер; прежний запрет на
серверную установку в этом чате отменён для Backend. [Серверный каркас](services/backend/README.md)
включает API состояния, PostgreSQL с явной миграцией и ограниченной runtime-ролью,
транзакционные квитанции команд, очередь с lease/fencing и outbox/dedup.
17 интеграционных проверок прошли в отдельном серверном контейнере с настоящей БД.
Установлены отдельные API/worker/PostgreSQL, без публичного ingress и изменения
Lobby-бота. В capabilities пока нет входа, рейтингов, покупок и других продуктовых
функций. SDK/аватар/игры/портативки не менялись. [Приёмка и ограничения](docs/evidence/backend-foundation-20261025/README.md).
Это заменяет прежнее состояние «только проект» для инфраструктуры; R089/R107–R115
остаются открытыми. Временные локальные runtime-файлы перенесены в корзину Windows.

**25 октября — формальные серверные контракты.** [Пакет проекта](services/backend/contracts/README.md)
содержит 67 операций OpenAPI, 122 схемы сообщений, 48 логических сущностей БД,
12 событий и 14 proposed SDK methods для всех 13 модулей архитектуры. Добавлены
разделённая повторная авторизация, ограниченная передача evidence и минимальный
event index для dedup после очистки payload. Существующий avatar recipe сохранён.
Проверки форматов/ссылок/владельцев и 36 граничных примеров прошли локально.
Это проект, не HTTP-сервис и не миграция: runtime, OAuth, PostgreSQL transactions,
серверная установка и портативки не проверялись. R089/R107–R115 остаются открытыми.

**25 октября — вся серверная архитектура перед рабочими сценариями.** По уточнению
владельца подготовлен [общий проект v1](docs/TRAINEROS_BACKEND_PLAN_RU.md#architecture-v1):
модули Accounts/Profiles/Registry/Results/Boards/Competitions/Clans, экономика,
инвентарь и подписки, логическая схема данных, API/SDK, доступы, события,
коррекции, эксплуатация и восстановление. Начинать с реализации гольфа больше
не предлагается: он остаётся примером будущей приёмки. Продуктовые формулы,
тарифы, сроки хранения и конкретные provider-контракты явно отделены от проекта.
Нового runtime-кода, публичного API и серверной поставки нет; R089/R107–R115
остаются открытыми. Проверены документы/ссылки/diff, не сервер и не портативки.

**25 октября — проект общей серверной системы, подготовка.** Уточнены владельцы
Accounts/Results/Boards/Rewards, общий путь результата через SDK, различия
рекордов и соревновательного рейтинга, проверка гольфа и приёмка первого полного
сценария. Сохраняются существующие Lobby directory, Crates catalogue, Fluxer и
SDK-аватар. [Архитектура и границы](docs/TRAINEROS_BACKEND_PLAN_RU.md#foundation-20261025).
Это документация: нового работающего API, проверки OAuth, серверной установки
и общей таблицы ещё нет. R089/R107–R115 остаются открытыми. Публикация и
установка выполняются в основном чате; портативки в этом проходе не затрагивались.

**25 октября — Settings и профили ввода, исходники.** Настройки получили шесть
разделов и лёгкое оформление с тонкими разделителями. Есть выбор семейства
контроллера, семантические Confirm/Back и смена общих подсказок; для PC/native
игр — отдельные профили Trainer/game, схема кнопок, клавиатура/мышь, modifier
layer и редактор колец. Исполнение встроено в существующий Home/exit helper
с независимым watchdog освобождения ввода. [Устройство, контракты и ограничения](docs/INPUT_PROFILES.md).
Локальные проверки и рендеры не означают доставку: на портативки этот инкремент
не установлен. Linux X11/InputPlumber, физические устройства и оформление
владельцем ещё не приняты; все хосты и полный аналог Steam Input не заявляются.
R011/R013/R019 остаются открытыми. Installer/OTA, SDK и multiplayer здесь не расширялись.

**25 октября — Lobby до 16 человек, исходники.** Общий предел комнаты снижен
с 32 до 16: хозяин, игроки и зрители учитываются вместе. Проверки входа,
одобрения, сетевого состояния, восстановления и публичного каталога согласованы.
Повторное подключение принятого участника полной комнаты сохраняется.
Старые слишком большие checkpoints сохраняются с ошибкой восстановления,
без автоматического удаления участников. [Контракт](docs/LOBBY.md).
Windows/UCRT64: сборка и CTest `lobby` пройдены; каталог: 27 Python-проверок.
Оболочка установлена вместе с Settings; установка бота и живая проверка
16 участников остаются открытыми.
Установка оболочки/бота и живая проверка 16 участников остаются открытыми.
**25 октября — подготовка SDK для групповых игр до 16 участников.**
Installed activity принимает `seats` 2–16; `network.group: 1` выдаёт хосту
отдельный защищённый канал к каждому участнику, клиенту — канал к хосту.
Кредит/последовательности изолированы по каналу, смена состава завершает матч,
старый двухместный контракт сохранён. Локально проверены 16 участников через
реальные TLS helper-процессы, медленный клиент, чужие grants и очистка;
обычный запуск двух приложений и повторная сессия также пройдены.
[Контракт](sdk/NETWORK.md), [передача в параллельный чат Lobby](docs/SDK_GROUP_LOBBY_HANDOFF.md).
Это исходники и Windows-проверки, не установленная сборка. UI Lobby здесь
не меняется; ARM64, 16 реальных устройств, интернет и аппаратная производительность
остаются отдельной приёмкой. Live join и миграция хоста не добавлены.

**24 октября — актуальные версии Crates в Lobby.** Исправлен устаревший учёт
пакетов после внешнего обновления: работающая оболочка теперь отслеживает
атомарную замену receipts и обновляет установленную версию/SDK activity без
перезапуска. На Odin и Flip воспроизведён отказ `invalid_activity`: Golf 0.1.19
уже установлен, а оболочка удерживала прежний протокол. ARM64 CratesTests:
18 passed, включая первую установку, смену протокола, вторую игру и удаление.
[Причина и проверка](docs/CRATES76_INSTALLER.md#live-inventory-20261024).
Исправленная оболочка установлена на Odin/Flip и перезапущена без перезагрузки
устройств. Живой SDK обеих портативок принимает регистрацию `pocket-golf.6`;
проверен хеш работающего бинарника. Полный повторный матч не запускался.

**24 октября — одинаковый сетевой набор на портативках.** Lobby выбирает
стандартный runtime независимо от solo-привязки игры и проверяет сборку/core,
настройки и нужный firmware. Несовместимость больше не маскируется под отсутствие
уже найденной игры. На Odin/Flip выровнены проверенные пакеты и BIOS; PSP-патчи,
сохранения и личные настройки сохранены. Metal Slug X прошёл реальный запуск из
Lobby до уровня с P1/P2 и выход. Neo Geo CD ещё отсутствует в picker из-за
неподключённого сетевого профиля; проверки всех игр этим не объявляются пройденными.
[Изменения и пределы проверки](docs/LOBBY_RUNTIME_ALIGNMENT.md).

**24 октября — 2D-портреты для игр.** SDK получил общие Qt-карточки и Godot-снимок
3D-аватара. Портрет сохраняет внешность и освобождает сцену после захвата;
для соперника используется существующий обмен рецептами, для гостя — силуэт.
Проверены замена/отзыв личности, снимки Qt/Godot и освобождение рендера на Windows.
Все десять Crates-игр получили карточки; обновления опубликованы в подписанном
каталоге revision 33. Парный настоящий SDK подтверждает разные образы,
Qt-портрет показан на Odin. После разрешённого выхода все десять новых пакетов
установлены через Crates на обеих консолях; activity-манифесты присутствуют.
Полный парный цикл новых версий и портретов остаётся отдельной проверкой.
[Контракт](sdk/qt/README.md). Оболочка, модели и установщик/OTA не менялись.

**24 октября — оформление редактора персонажа.** Appearance получил мягкий
фон предпросмотра, прямой выбор причёсок/глаз и палитры вместо одинаковых строк.
Кнопки сохранения закреплены, компактное окно прокручивает выбранную строку
при управлении контроллером. Вращение доступно перетаскиванием и стрелками.
Чёткость 3D-превью учитывает масштаб оболочки; геометрия и общий пакет прежние.
Проверки черновика, сохранения и отмены проходят на Windows/ARM; компактный
UI smoke завершается без ошибок QML. Новый интерфейс установлен на Odin/Flip,
на Flip проверены смена вариантов/цветов, поворот и Save.
[Текущие доказательства и границы](docs/SHARED_AVATAR_MINIMUM.md).

**24 октября — исправление направления запуска SDK.** Установленные игры
объявляют мультиплеер через `traineros-activity.json`: выбор в GameHub Lobby,
готовность и Start предшествуют запуску процесса. Общий SDK подключает
запущенные клиенты к допущенной сессии. Двухпроцессная проверка проходит
на Windows и ARM, включая повторный старт. На Odin/Flip установлена оболочка,
через Crates обновлён Golf; проверены выбор при закрытой игре, Ready/Start,
обмен ударами и возврат в ту же комнату через настоящие аккаунты.
Первый запуск Flip выявил задержку SDK hello при загрузке графики; исправление
в клиенте и Golf 0.1.13 опубликовано. После обновления через Crates холодный вход
Flip с новым кэшем графики, обмен ударами и возврат в комнату прошли.
В Golf 0.1.15 исправлены видимость и положение соперника до удара. Пакет
обновлён через Crates на Odin/Flip; проверены разные образы на обеих сторонах,
смена хода, два удара и возврат в комнату. Полный матч, физические кнопки,
разные сети и художественная оценка остаются открытыми.
Прежний сценарий «сначала открыть обе игры» отменён для всех SDK-игр.
[Контракт и миграция пакетов](sdk/NETWORK.md).
Прежним нативным пакетам нужна декларация и подключение клиента при старте;
эта поставка не мигрирует автоматически весь опубликованный каталог.

**24 октября — вход в редактор внешности.** В меню пользователя добавлен Appearance,
доступный также без аккаунта общения. Сенсорный ввод и контроллер открывают
существующий редактор общего персонажа. Четыре направленные проверки на ARM проходят.
Редактор открыт на Odin/Flip, смена причёски и сохранение проверены. Пакет revision 3
сохраняет зазор ткани при сглаживании и устраняет пересечение майки с грудью.

**24 октября — простая одежда и объединение веток.** Майка подогнана в исходной
позе и привязана к торсу без симуляции ткани; убраны зазор за спиной и перенос
корректировок рук/ног на ткань. Тело, лицо и их исходные данные сохранены.
Объединены общий аватар, актуальные сетевые исправления, каталог и общий хост
Remote Play. Оболочка и согласованные support files установлены на Odin/Flip;
профили/история сохранены, ошибок QML при запуске нет. Установщик/OTA исключены.
[Проверки и оставшиеся условия](docs/SHARED_AVATAR_MINIMUM.md).

**24 октября — персонажи в гольфе.** Подключены местный образ и компактный рецепт
соперника; SDK собирает GLB в фоне из общего набора. Два настоящих процесса Golf
через штатные TLS helpers проверили разные образы, обновление, отзыв и новую
сессию. Модели/текстуры по сети не передаются. [Контракт](sdk/AVATAR.md),
[проверки и границы](docs/SHARED_AVATAR_MINIMUM.md). Живой Fluxer/интернет,
портативки и анимация удара открыты. Серверный TrainerOS ID остаётся отдельной
функцией. Старую локальную папку владелец удалил; runtime-пакет в Git цел.
## Отдельная ветка: каталог AbyssME, 24 октября 2026
**Apps, уточнение 14 октября:** добавлено требование скрывать ненужные
приложения. Вместо прежних больших окон с рамкой обсуждается полноэкранный
запуск с кнопками закрытия/сворачивания, чтобы избежать тяжёлого оконного
решения. [Требования и предложение UX](docs/APPS_WORKSPACE_RU.md).
Оконный механизм пока не выбран; это обсуждение, не реализация.

**План Apps дополнен браузером — 14 октября:** браузер встроен в основное
окно и входит в переключение L2/R2 вместе с приложениями и файлами. Переходы
должны сохранять загрузки; они выводятся в общее меню Downloads. Требуется
легковесное полноценное ядро без Google-сервисов и минимальный интерфейс
с вкладками, закладками и историей. Многопоточная загрузка желательна.
[Контракт](docs/APPS_WORKSPACE_RU.md); движок не выбран, реализации ещё нет.

**В план добавлена Apps — 14 октября:** отдельная основная вкладка приложений,
анимированное раскрытие правого края панели с избранными и запущенными,
файловый менеджер по L2/R2 на существующей легковесной основе и всплывающие
окна приложений почти на весь экран с рамкой TrainerOS.
[Требования и открытые детали](docs/APPS_WORKSPACE_RU.md). Реализация ещё
не начата; это дополнение к обсуждаемому плану, не поставленная функция.

**Новая граница первой беты — 14 октября:** выпуск будет
[установщиком поверх Armada](docs/EARLY_BETA_INSTALLER_RU.md), с запуском через
`.desktop` или аналогичный ярлык. Он должен сам подготовить, установить и
настроить компоненты, определить Armada на microSD или во внутренней памяти
и сохранять отзывчивость во время установки. Целевой охват — любые портативки
с Armada; понятные инструкции и минимум действий. Это требования, не готовая
совместимость или поставка. Собственный образ и SteamOS/Bazzite не требуются
для первой беты. Реализация пока не начинается: владелец добавит другие пункты.
Более старые условия выпуска ниже уступают этому уточнению.

Обновлено: **14 октября 2026**. Сводка охватывает работу с начала проекта
5 сентября по подключение Remote Play к лобби 14 октября. Источники — история `main`, документы
функций и реестр задач GitHub, сверенный 13 октября. Это текущий срез; история
изменений находится в [CHANGELOG.md](CHANGELOG.md).

Updated owner decision: preserve 32 active TrainerOS listings per account and
allow one independent AbyssME room. PR #260 now preserves the actual deployed
v1 service's scheduled meetings, separate listing/session IDs, titles, member
counts and provider-authoritative avatars. UUID ownership/product isolation and
private correlated AbyssME command acknowledgements remain in place.

**Deployed 24 October, 13:46 UTC.** The existing service now supports v2, with a
matching code/SQLite backup and all 12 original records verified unchanged.
26 Python tests pass on Windows and Linux. A merged-source regression that
allowed legacy meeting fields to alias a v2 room has been repaired and covered
by a failing-before/passing-after check. Deployed code never contained that
duplicate field projection. No TrainerOS device application was changed in this
rollout. [Live evidence and limits](services/lobby-directory/ROLLOUT_20261024.md).

> **Status/evidence boundary (19 October 2026):** The cumulative **implementation and device snapshot below is dated 14 October**; it is not a claim that the major 15–19 October interface/SDK targets were shipped. The accepted **future** product layout and system/API direction are summarized in [current product architecture](docs/PRODUCT_ARCHITECTURE_RU.md), with issues [#206](https://github.com/EriArk/TrainerOS/issues/206), [#224](https://github.com/EriArk/TrainerOS/issues/224), [#233](https://github.com/EriArk/TrainerOS/issues/233), [#234](https://github.com/EriArk/TrainerOS/issues/234), and **[#235–244](https://github.com/EriArk/TrainerOS/issues/235)**. Do not interpret the older public text or captures below as final UI evidence. Documentation maintenance itself introduces no new runtime capabilities.

---

Обновлено: **14 октября 2026**. Сводка охватывает работу с начала проекта
5 сентября по подключение Remote Play к лобби 14 октября. Источники — история `main`, документы
функций и реестр задач GitHub, сверенный 13 октября. Это текущий срез; история
изменений находится в [CHANGELOG.md](CHANGELOG.md).

## Короткое описание для сайта и постов

Ближайшая цель — **публичная ранняя бета**, пока не выпущенная. По уточнению
владельца Remote Play использует прямой P2P между портативками; зрители смотрят
через Fluxer. Собственный медиарелей/VPS не требуется. Публичный STUN нужен
только для обнаружения адреса. Двойные/тройные роутеры и другие сложные NAT
отложены и не блокируют бету; невозможность прямого соединения остаётся явным
ограничением. [Прямое подключение и проверка](docs/REMOTE_PLAY_LOBBY.md).
Прямой путь со STUN и постепенным обменом адресами установлен на Flip/Odin.
Недоступность STUN больше не задерживает доступную локальную связь. Девять
транспортных проверок и ARM 7/7 пройдены; новый обмен адресами прошёл парный
игровой цикл через живой Fluxer в одной внешней сети.

> **Status/evidence boundary (19 October 2026):** The cumulative **implementation and device snapshot below is dated 14 October**; it is not a claim that the major 15–19 October interface/SDK targets were shipped. The accepted **future** product layout and system/API direction are summarized in [current product architecture](docs/PRODUCT_ARCHITECTURE_RU.md), with issues [#206](https://github.com/EriArk/TrainerOS/issues/206), [#224](https://github.com/EriArk/TrainerOS/issues/224), [#233](https://github.com/EriArk/TrainerOS/issues/233), [#234](https://github.com/EriArk/TrainerOS/issues/234), and **[#235–244](https://github.com/EriArk/TrainerOS/issues/235)**. Do not interpret the older public text or captures below as final UI evidence. Documentation maintenance itself introduces no new runtime capabilities.

**24 октября — общий персонаж для оболочки и игр.** Добавлены общий пакет
моделей, редактор внешности в локальном профиле, сохранение в SQLite и
`avatar.local` в существующем SDK. Игра получает внешний GLB из кэша консоли
и события сохранения, не включая модели в свой пакет. Есть Godot-клиент для
подключения гольфа. Нативная сборка, редактор и внешний Godot-потребитель
проверены на Windows. [Проверки и оставшаяся работа](docs/SHARED_AVATAR_MINIMUM.md).
Новая возможность не установлена на портативки; художественная приёмка,
реальная сцена гольфа и оставшиеся права на публичный asset release открыты.
Эмоции и симуляция ткани не входят в принятый минимум.
**24 октября — доставлена следующая часть PS2 LAN.** На Flip/Odin установлены
привязка к явному Start в Lobby, точная проверка ISO/CHD и изолированный Local Link
через существующий ICE/DTLS. Исправлены отключённый из-за неверного EthApi Ethernet,
доступ GPU, неверный каталог настроек и ожидание старой NFS-библиотеки. Настройки
сеанса приватные, карты памяти остаются у владельцев; обрыв не закрывает игру.
Linux-сборки и транспортные/Lobby-проверки пройдены. Battlefront II загрузилась,
меню управлялись, нативный хост принял второго участника. **На 24 октября матч не был подтверждён:**
штатная Network Configuration Utility перестаёт принимать ввод после смены ELF
на обеих портативках. Результат владельца от 25 октября выше подтверждает LAN;
исследование утилиты отложено. Полный Lobby/Home/Exit и offline-вход остаются
незавершёнными, VPN/сложные NAT сейчас
не делаются. [Доказательства и точная сборка](docs/emulators/armsx2-lan.md),
[строка игры](docs/MULTIPLAYER_TESTED_GAMES.md).
В [Remote Play через лобби](docs/REMOTE_PLAY_LOBBY.md) теперь одна игра работает
у хозяина, а гость получает отдельный P2 без локальной ROM. Есть выбор способа
игры, общая подготовка с защитой текущего сохранения и собственное окно гостя.
Выход гостя освобождает его место, сохраняя игру хозяина. Через живой Fluxer на
Flip/Odin проверены приглашение, готовность, изображение и возвращение в ту же
комнату; PID хозяина не менялся. Обычная оболочка и минимальный комплект установлены
на обеих портативках, экраны лобби просмотрены. Финальные проверки ARM — 7/7;
точные сборки и границы доказательств записаны в документе функции.
Полный L07 не завершён: проверка прямой связи между разными сетями, дополнительные гости,
системное исправление Iris и физическая приёмка ещё впереди.

Прежняя блокировка сборки ниже снялась после продолжения владельца; прежние
утверждения «не собран/не установлен» описывают ранний этап, не текущий статус.

**24 октября — начата реализация PS2 LAN.** Добавлены исходники Local Link
endpoint в общем транспорте и отдельной сессионной конфигурации ARMSX2.
Локальная сборка/проверка сокетов и пять проверок настроек пройдены. Полный
Linux helper, точные игровые профили, изоляция ARMSX2 и привязка Lobby пока
не завершены; устройства не обновлены. Запуск Odin builder и загрузка
CHD-зависимости отклонены автоматической проверкой команд без подробной причины.
Это частичная реализация, не доступный игровой режим. Сложные NAT и VPN сейчас
не делаются. [Контракт и продолжение](docs/emulators/armsx2-lan.md).

**24 октября — уточнён первый путь PS2 LAN без VPN.** Найдены команды автоматизации
официального WebUI XLink, но его игровой транспорт тоже P2P и не заменяет резервное
реле при сложном NAT. В TrainerOS уже есть unordered ICE/DTLS datagram-канал.
Рекомендована связь установленного DEV9 Local Link с этим общим транспортом;
изоляция endpoint, PS2 preparation и offline вход ещё требуют реализации.
Владелец выбрал сначала LAN-список; будущие VPN-настройки с пояснениями записаны
отдельно, сейчас не делаются. Это результат исследования, не установленная функция.
[Сравнение и рекомендация](docs/PS2_NATIVE_MULTIPLAYER.md).

**24 октября — сверены новые issues #257–259.** PS2 #259 уточняет выбранное
направление: нативный Ethernet LAN через существующий общий транспорт и небольшой
сессионный агент. По уточнению владельца изучены ARMSX2 и альтернативы: PCAP/XLink,
виртуальный Ethernet, независимый userspace DEV9, Sockets/revival. Прочитаны обе
установленные сборки; их версии различаются, опубликованный Local Link одинаков.
Транспорт не выбран, адаптеры ещё не пишутся; серверный Online — отдельная задача. В карты внесены также
общий каталог Lobby с AbyssME #257 и будущий Linux-порт #258. Это фиксация требований,
не доставка функций. [PS2](docs/PS2_NATIVE_MULTIPLAYER.md), [реестр](docs/REQUIREMENTS_COVERAGE_RU.md).

**24 октября — восстановлен индикатор батареи Odin.** ADSP оставался выключенным
после слишком раннего запроса прошивки до подключения основного rootfs. Повторный
запуск вернул реальные процент и состояние зарядки; на экране подтверждены 33%
и молния. Установлен однократный запуск offline ADSP после загрузки файловой системы
через существующую службу Armada; пройдены проверки и валидация systemd.
Следующая загрузка с этим правилом ещё не проверена. [Причина и поставка](docs/POWER86.md#прочерк-батареи-odin--24-октября-2026).

**24 октября — таблица проверенных игр и ручной запасной путь PSP.** В репозитории
ведётся [общая таблица с галочками и проблемами](docs/MULTIPLAYER_TESTED_GAMES.md).
Sonic Rivals 2 отмечена с сетевой ошибкой запуска гонки; по последнему решению
владельца её исследование остановлено. Это заменяет прежний немедленный разбор
Sonic ниже. Результаты остальных игр сохранены с датой, сборкой и подключением.

На карточке игры Lobby добавлена шестерёнка соединения. Стандартное реле остаётся
по умолчанию; для PSP хост может вручную выбрать реле на своей портативке через
существующий P2P и сигнализацию Fluxer. Несовместимые варианты скрыты, смена
сбрасывает готовность; запуск и повторный вход PSP остаются явными действиями.
Ridge Racer дошла до совместного движения через этот игровой транспорт.
Исправлена общая гонка доступа к буферу PPSSPP и привязка встроенного реле
к локальному адресу. Сборки, затронутые тесты и проверка интерфейса пройдены.
Новый PPSSPP, обновлённая оболочка и пакет реле установлены на обе портативки.
После перезагрузки Flip владельцем завершена ранее прерванная доставка: сверены
хеши, живой запуск и экран Home; личные файлы PSP сохранены. Батарея Flip показывает
9% и зарядку. [Точные сборки и границы](docs/emulators/ppsspp.md#host-relay-and-pdp-threading--24-october-2026).

**24 октября — проверены все пять добавленных PSP-игр, найден ещё один отказ.**
Ridge Racer, Virtua Tennis, Killzone и Shin Budokai дошли до совместной игры
на Flip/Odin; в Tennis прошёл и повторный матч. Sonic Rivals 2 трижды отказала
при обычном журналировании, но дважды запустилась с подробным: переход из комнаты
в гонку остаётся неисправным. Причина ещё уточняется, нового исправления этим
проходом не доставлено. Немедленный переход к PS2 отменён в пользу этого дефекта.
[Точные результаты и точка продолжения](docs/emulators/ppsspp.md#five-game-paired-checks--24-october-2026).

**24 октября — завершён текущий проход исправлений связи PSP.** Для соединения
координации добавлен предел ожидания неподтверждённых TCP-данных, как уже было
сделано для relay. Изолированная потеря пакетов обнаружена за 17,196 секунды;
краткий провал и обычное ожидание не вызвали разрыва. Обновлённые PPSSPP и TrainerOS
установлены на Flip/Odin, сохранения и настройки сохранены. Это завершение данного
набора исправлений, а не всей совместимости PSP. Предложенный тогда переход к PS2
native LAN/Online заменён последующей проверкой пяти игр выше.
[Механизм и доказательства](docs/emulators/ppsspp.md#silent-coordination-loss--24-october-2026).

**24 октября — исправлен ещё один путь обрыва PSP.** PPSSPP теперь обрабатывает
закрытие соединения сервером координации и очищает неполный пакет перед новым
подключением. Сетевая регрессия воспроизвела дефект старого кода; исправленная
сборка и её допуск в TrainerOS установлены на Flip/Odin. Запуск/выход проверены,
личные настройки и сохранения сохранены. Повторный вход в матч остаётся действием
в самой игре. [Точные проверки и границы](docs/emulators/ppsspp.md#coordination-stream-recovery--24-october-2026).

**24 октября — сохранена основа следующей работы над PS2.** После PSP владелец
выбрал PS2 native LAN/Online. В репозитории сохранены без изменений два CSV:
56 LAN-позиций и 319 Online-позиций. Разобраны пересечения, региональные оговорки
и неподтверждённые серверные классификации; подготовлена точка продолжения через
существующие DEV9 и Lobby. Реализация и установка PS2 этим не выполнены,
LRPS2 остаётся остановленным. [Каталоги и выводы](docs/PS2_NATIVE_MULTIPLAYER.md).

**24 октября — дополнительная подборка PSP для владельца.** На Flip/Odin добавлены
одинаковые US-издания Ridge Racer, Virtua Tennis: World Tour, Killzone: Liberation,
Sonic Rivals 2 и Dragon Ball Z: Shin Budokai — 2,57 GiB на устройство. Проверены
успешное копирование, размеры и регистрация пяти новых игр в библиотеке с PPSSPP.
Прежние игры, настройки и личные сохранения сохранены. Это доставка контента
для дальнейшей проверки владельцем, не новая сертификация сетевой совместимости.
[Состав и основания выбора](docs/MULTIPLAYER_SELECTION_DELIVERY.md#дополнительный-набор-psp--24-октября-2026).

**23 октября — восстановление PSP после длительного отказа relay.** Исправлен
воспроизведённый дефект PPSSPP: после 15 секунд ошибок relay отключался до новой
инициализации Ad Hoc. Теперь попытки продолжаются с паузами, а зависшие сетевые
операции имеют ограничение времени. После отключения локального relay больше
чем на минуту Tekken 6 снова обнаружил соперника и загрузил бой в тех же процессах.
Переподключение к матчу остаётся действием в меню игры. PPSSPP `b5acbf94…` и оболочка
`dfd6e117…` установлены на Flip/Odin; живые hash совпали, ошибок QML нет, пять
ARM64-наборов проверок прошли. Личные настройки и сохранения не изменились.
Эта сборка заменяет установленную ниже receive-only версию; прежнее доказательство
полного матча сохраняется как историческое. Потеря сервера поиска соперников —
отдельный путь для следующего разбора.
[Причины, исправления и проверка восстановления](docs/emulators/ppsspp.md#long-outage-recovery--23-october-2026).

**23 октября — исправление сетевого приёма PSP.** В PPSSPP 1.20.4 обновлена
закреплённая библиотека relay: неполный TCP-пакет больше не задерживает
неблокирующий приём, закрытое соединение распознаётся как разрыв, а status/poll
видят накопленные сообщения. В сетевой сессии отключена пауза при потере фокуса
и сворачивании; личные настройки сохранены. Новая ARM64-сборка PPSSPP `6db5a5bc…`
установлена на Flip/Odin отдельной веткой с возможностью отката. Tekken 6 прошёл
полный матч через локальный relay и новый вызов после его перезапуска без
перезапуска игры. Воспроизведение дефектов на старой библиотеке и проверки новой
прошли; это не утверждение, что установлена причина каждого прежнего обрыва.
PSP подключается повторно через меню игры; вход в лобби/чат игру не запускает.
Пять ARM64-наборов проверок прошли. Оболочка `b0fdbd39…` установлена и запущена
на обеих портативках; hash сверён, ошибок QML нет. Поиск Flatpak следует активной
ветке при наличии сохранённой резервной.
[Изменения, доказательства и обслуживание](docs/emulators/ppsspp.md).

**23 октября — ручной возврат расширен на семейства RetroArch.** Rejoin использует
общую таблицу совместимости платформ/ядер и проверенную локальную сборку.
Добавлены PicoDrive, Beetle PCE Fast/SuperGrafx, Stella, а также дополнительные
платформы FCEUmm, Genesis Plus GX и FBNeo — всего 20 пар. Вход в лобби и
восстановление связи не запускают игру. Для четырёх новых native-сценариев
подтверждён повторный P2 с неизменным процессом хозяина; все 20 пар покрыты
интеграционным циклом ручного возврата. Четыре ARM64-набора проверок пройдены.
Сборка `c4232eb6…` установлена и запущена на Flip/Odin, hash совпал, QML errors — 0.
MAME, Nestopia и специальные link/Hotseat/PS2-маршруты этим расширением не закрыты.
[Полный охват и уровни доказательств](docs/LOBBY_LIVE_JOIN.md).

**23 октября — возврат в NetPlay только по желанию игрока.** По уточнению владельца
автоматический запуск после обрыва удалён. Комната восстанавливается, но вход в
лобби/чат не запускает игру: для продолжения требуется **Rejoin game**.
Резерв прежнего контроллера и продолжающийся матч хозяина сохранены.
Ручной возврат расширен на PS1/PCSX ReARMed и Neo Geo/FBNeo: на установленной
паре ядер подтверждён повторный P2 без перезапуска процесса хозяина.
Четыре ARM64-набора проверок пройдены. Сборка `63bcf4b0…` установлена и запущена
на Flip/Odin; hash обоих процессов сверён, QML errors — 0.
[Текущий контракт](docs/LOBBY_LIVE_JOIN.md).

**23 октября — автоматический NetPlay rejoin.** После обрыва гость автоматически
возвращается в продолжающийся матч хозяина на прежний порт контроллера. Реализованы
резерв места, ограниченные повторы и отмена при явном выходе/смене контекста;
закрытие гостевого временного процесса проходит штатный exit и finalizer.
Текущий охват: NES/FCEUmm, SNES/Snes9x, Mega Drive/Genesis Plus GX.
Четыре ARM64-набора проверок пройдены; сборка `cb72c2b9…` установлена и запущена
на Flip/Odin, SHA-256 совпадает, ошибок QML нет.
[Механизм и границы](docs/LOBBY_LIVE_JOIN.md).
Эта доставка заменена ручным возвратом по более позднему уточнению выше.

**23 октября — восстановление существующего Lobby после сбоев.** Разделены ошибка
доставки и подтверждённая потеря членства; добавлены повтор Prepared/Ready,
сброс устаревшей готовности после возврата сети и завершение игровой привязки
после ошибки NetPlay/выхода из пати. Смена игры использует ту же комнату;
процесс игры сохраняет штатный защищённый выход.
ARM64-проверки Lobby/Social/runtime пройдены; сборка `32e07fff…` установлена
и запущена на Flip/Odin, ошибок QML нет.
[Контракт и проверки](docs/LOBBY63_PREPARATION.md#восстановление-комнаты-после-сбоев--23-октября-2026).

**23 октября — восстановление потерянного результата запуска в Lobby.**
Гость повторно передаёт результат текущего запуска до подтверждения хозяином,
с ограничением срока и привязкой к комнате/игре. Потеря первого сообщения больше
не оставляет комнату ждать общего тайм-аута. Отмена заменяет неподтверждённый успех
на отказ; повтор не запускает эмулятор второй раз.
[Механизм и проверки](docs/LOBBY63_PREPARATION.md#доставка-результата-запуска--23-октября-2026).

**23 октября — NetPlay: повтор при временном отказе реле.** Автоподбор теперь
повторяет неудачный замер региона один раз, прежде чем исключить его. Это также
действует для ручного выбора, без перехода на другой сервер. Отмена запуска
прекращает отложенный повтор; постоянный отказ ограничен двумя попытками.
[Воспроизведение, проверки и поставка](docs/NETPLAY_RELAY_SELECTION.md#повтор-после-временного-сетевого-сбоя).

**23 октября — NetPlay: автоподбор реле и подключение разных сборок.**
В GameHub Lobby добавлены Automatic и ручной регион, доступный создателю комнаты.
Автоподбор учитывает измерения всех игроков; смена выбора сбрасывает Ready,
а завершение игры очищает результат для следующего приглашения.
Удалён общий запрет подключения из-за разных хэшей ARM/x86 эмуляторов/ядер;
совпадение игры, BIOS, настроек и локальная целостность остаются обязательными.
Совместимый комплект эмуляторов для Steam Deck будет выбран после появления устройства.
[Контракт, проверки и поставка](docs/NETPLAY_RELAY_SELECTION.md).

**23 октября — Iris установлен системно на Flip/Odin; Wi-Fi исправлен после перезагрузки.**
Полное ядро текущей Armada с двумя Iris-патчами загружено на обеих портативках:
исправлены геометрия Flip и запрос ключевого кадра на обоих. Свежие проверки
кодирования/декодирования 180/180 прошли. На Flip проверены настоящий откат
и повторная установка; на Odin — reboot после работы кодека и повторный probe.
1200 проверенных личных save/config файлов не изменились.
[Сборка, доказательства и границы](docs/ARMADA_IRIS_ENCODER.md).
Исправлен приоритет NetworkManager-конфига, который раньше перекрывался файлом Armada;
на Flip отключение энергосбережения теперь переживает реальную перезагрузку.
Это не завершение Remote Play и не доказательство плавности всех игр/сетей.

**23 октября — расширенное исправление NetPlay установлено на Flip/Odin.**
Устранён воспроизведённый обрыв общего RetroArch TCP-моста при заполнении очереди;
штатная адаптация задержки включена также для linked rollback GB/GBA.
Кэш рендерера Dolphin/Azahar/RMG теперь переживает новое приглашение отдельно
от временного прогресса. На обеих портативках подтверждены новая оболочка и
повторный native Dolphin запуск с сохранённым кэшем. Проверены состав/настройки
всех уже подключённых NetPlay-семейств; это не сертификация всех игр/сетей.
[Изменения, тесты и границы](docs/NETPLAY_PLATFORM_REPAIR_2026_10_23.md).
Iris доставлен отдельным системным обновлением, указанным выше.

**23 октября — исправление конфигурации NetPlay на Flip/Odin.** Исправлен
игнорировавшийся параметр рендерера PS1, для общей RetroArch rollback-семьи
задана штатная адаптация задержки 0–6 кадров. Установлен default Wi-Fi без
энергосбережения с сохранением явных настроек соединений; в сравнении на Flip
средняя локальная RTT снизилась с 16,7 до 7,1 ms. Обе оболочки обновлены,
свежие ARM64 профильные тесты 60/60. [Проверки и границы](docs/NETPLAY_STABILITY_2026_10_23.md).
Это не подтверждение устранения всех игровых фризов/разрывов. Воспроизведённые
дефекты Iris исправлены последующим системным обновлением выше.
**24 октября — офлайн-визард и managed installer/OTA, исходники.** Последнее
решение владельца отменяет обязательный Accounts: после Trainer идут Comfort и
Ready, входы с объяснениями находятся в Social, ScreenScraper и RetroAchievements.
Незавершённый старый Accounts сохраняет профиль/библиотеку и продолжается дальше;
готовая локальная настройка работает без сети. [Первый запуск](docs/FIRST_RUN.md).

Подготовлены определение Armada/ОС-диска, собственные versioned files/receipt,
KDE installer и ownership системной интеграции, repair/uninstall и совместимый
ручной rollback. Settings → System → Updates привязан к реальной managed
установке: подтверждение применения, protected exit, runtime lease/ожидание
потомков, первый QML frame, восстановление download job и очистка cache.
Добавлен локальный сборщик GitHub release assets с публичным bootstrap,
corresponding source/notices и проверкой анонимных скачиваний после публикации.
[Механизм и точные ограничения](docs/EARLY_BETA_INSTALLER_RU.md).

Windows/UCRT64: 17 first-run и 19 updater QtTest checks, QML-сценарии и две
целевые проверки аккаунта ScreenScraper прошли. Python: 19 release, 29 channel,
22 installation/host/ownership/publication checks прошли; 2 Linux subprocess
теста явно пропущены. Входов в настоящие аккаунты и подключений к портативкам
не было. Production key/feed/Release, полный ARM64 payload/dependencies,
Linux/Armada install/restore/runtime и аппаратная приёмка **не закрыты**.
Bootstrap self-update и миграция старой ручной установки ещё не реализованы.
Сборка с `BUILD_TESTING=OFF` прошла; оба тестовых first-run/OTA входа
отклоняются, их маркеры отсутствуют в executable.

Следующие три записи 24 октября — предыдущие этапы этой же работы; их
требование обязательных аккаунтов и отсутствие managed binding заменены выше.

**24 октября — подготовлена страница OTA внутри Settings, исходники.** System →
Updates показывает Software version/channel, результат проверки, размер и notes;
отдельный Download связан с общим Downloads, паузой/продолжением/отменой.
Настроенный consumer выполняет только metadata check в фоне, с тихой записью
в общем inbox. Operating system и Crates остаются отдельными владельцами.
Обычная сборка пока без доверенного production source/receipt binding: показывает
недоступность обновлений, а не фиктивную успешную проверку. Apply/rollback не
предлагаются до реализации безопасной активации. [Точная граница](docs/EARLY_BETA_INSTALLER_RU.md).
Прошли 29 channel tests, 16 QtTest checks и QML-путь с виртуальным контроллером/
касаниями без QML warnings; просмотрены локальные кадры 960×540 и 1920×1080.
Сборка без тестов прошла, тестовый OTA-вход в ней отсутствует и отклоняется.
Это локальная работа; портативки по повторному указанию владельца не затрагиваются.

**24 октября — каналы OTA из GitHub, исходники и локальные проверки.** Добавлены
подписанные Beta/Preview, metadata-only проверка наличия обновления и отдельная
явная подготовка пакета; проверяются свежесть, последовательность, подписи и
совместимость с переданными bootstrap версиями. Тяжёлые пакеты будут в GitHub
Releases, маленькие каналы — тоже на GitHub; сервер владельца не раздаёт OTA.
28 тестов каналов и 19 тестов пакетов прошли, включая реальный локальный HTTPS
redirect и CLI check → prepare без аккаунта/токена. Production key/feed и релизы
ещё не опубликованы; Settings consumer дополнен выше, Armada installer не готов. Host/receipt probe,
активация и совместимый rollback остаются недоделанными.
[Реализация, публикация и границы](docs/EARLY_BETA_INSTALLER_RU.md).
Портативки и мультиплеер владельца не затрагивались.

**24 октября — первый запуск и подготовка Software-пакета, исходники.** После создания Trainer
визард требует подтверждённые Fluxer и ScreenScraper по последнему уточнению
владельца; прежняя необязательность этих двух аккаунтов заменена. RetroAchievements
остаётся добровольным. Есть общие настройки экрана, звука, медиа и общения, touch-продолжение,
возврат к карточке и восстановление личных шагов через обычный PIN-вход.
[Механизм и оставшиеся требования](docs/FIRST_RUN.md). Начата разрешённая работа
над визардом/установщиком/OTA. Добавлен общий CLI build/verify/prepare подписанного
Software-пакета: HTTPS с продолжением, проверка архива/файлов и изолированный cache.
19 локальных тестов подготовки прошли. Получение release feed дополнено выше;
пользовательский installer, активация и совместимый rollback ещё не реализованы;
[точная граница](docs/EARLY_BETA_INSTALLER_RU.md).
Портативки по текущему указанию владельца не затрагиваются; установленная сборка
не меняется. Прежний first-run результат не закрывает новую полную приёмку.
Новый QML-проход до Home с SDL/pointer и 16 тестов визарда прошли. ScreenScraper:
27 passed, 1 прежний fail на каталожном xbox; новая проверка аккаунта прошла.
Прежние проверки хранилища/профилей и ограничения расширенного набора сохранены
в документе. Это не аппаратная/онлайн-приёмка.

**22 октября — девять игр Crates 0.1.1 и реальные обновления.** Опубликованы
ARM64/x86_64-релизы всех девяти авторских игр; добавлены Falling Blocks,
Minesweeper Race, Chain Reaction, Brick Racing и Brick Tanks. Подписанный каталог
ревизии 18 содержит 15 проектов и 33 записи сборок. На Odin и Flip обычный
Update all обновил четыре игры с сохранением данных/истории; пять новых установлены
через Download. На Odin проверены Versions → 0.1.0 и отдельный Update → 0.1.1.
Использован существующий механизм обновлений; оболочка не заменялась.
[Проверки и ограничения](docs/CRATES77_CATALOGUE.md). Физический ввод и интернет-матч
остаются непроверенными; Pocket Artillery требует 0.1.1 у обоих участников.

**21 октября — новые Crates и доставка на обе портативки.** Pong, Snake Arena и
Light Cycles 0.1.0 опубликованы для x86_64/ARM64; серверный каталог — ревизия 9.
На Odin и Flip обновлены оболочка/SDK/helpers, через обычный Download установлены
все пять авторских пакетов, включая Timer и Artillery. Проверены живые локальные
игры, выход через Home, Timer Start-виджет и список Wi-Fi. Исправлены общий выход
из нативных Crates-игр и ошибка анимации Downloads. [Доказательства и ограничения](docs/CRATES77_CATALOGUE.md).
Предыдущие записи «не доставлено» ниже описывают прежние этапы. Сейчас открыты
сетевой матч с реальными аккаунтами/разными сетями, физический ввод и собственная
кнопка Timer Back to TrainerOS (системный Home → Minimize работает).

**21 октября — варианты архитектуры в серверном каталоге Crates.** Один проект
и версия теперь могут содержать отдельные ARM64/x86_64-сборки; оболочка и worker
выбирают архитектуру устройства, publisher сохраняет неизменность каждого файла.
Серверный валидатор обновлён; Linux-регрессия выбора/установщика/каталога и обычная
Windows-сборка пройдены. Оба авторских приложения собраны из опубликованных
исходников 0.1.0 для Fedora 44 / Qt 6.11.2 ARM64, их тесты прошли под QEMU.
[Проверки и границы](docs/CRATES77_CATALOGUE.md). ARM-пакеты опубликованы в тех же
релизах 0.1.0, каталог обновлён до ревизии 6. На x86_64 и эмулируемом ARM прошли
публичное скачивание, установка/managed launch, Timer SDK-виджет и remove/reinstall
с сохранением данных. Новые shell/helpers не доставлены на устройства;
полный Games/Home-цикл, аппаратное управление/производительность и интернет Artillery не приняты.

**21 октября — опубликованные авторские Crates в каталоге.** Session Timer и
Pocket Artillery 0.1.0 доступны в подписанной ревизии 4, с карточками Workshop,
тематическими ящиками и скриншотами. Пакеты скачиваются из `EriArk/crates`;
авторизация GitHub игроку не нужна. Linux x86_64 проверка прошла через реальные
Download/установку/managed launch, виджет Timer, busy lease и переустановку с
сохранением данных. [Объём и доказательства](docs/CRATES77_CATALOGUE.md).
Нужны обновлённые helpers/SDK; ARM и полный аппаратный цикл остаются открытыми.
Портативки не подключались. Публикация приложений не является выпуском TrainerOS.

**21 октября — компактный Start и Wi-Fi внутри меню.** Панель уменьшена,
виджеты получили лёгкую рамку в общей палитре; высота учитывает занятые строки.
Wi-Fi открывает список сетей во всплывашке, пароль вводится общей секретной
клавиатурой с Connect. Подключение, поиск, радио и ошибки принадлежат существующему
NetworkController/NetworkService; возврат работает из обычного и игрового Start.
Сетка, редактирование и внешние SDK-виджеты сохранены. [Объём и проверки](docs/CONTROLS78_HOME_START.md#start-wifi-20261021).
Пройдены целевые Device/Controls и QML-проверки, просмотр кадров, сборка без
тестового кода и обычный startup probe. Исправлено обрезание цифровых клавиш
общей клавиатуры при масштабе оболочки.
Новая версия ещё не установлена на портативки; реальное радио и физическое
управление не проверены. Желаемые сценарии остальных виджетов и полный #233
остаются открытыми в [R116](docs/FEATURE_READINESS.md#r116).

**21 октября — Session Timer: связь установленного Crates-приложения с SDK.**
Установщик сохраняет путь к host endpoint до изоляции XDG-каталогов приложения;
раньше установленный SDK-клиент мог искать оболочку внутри собственного хранилища.
Разрешены точные релизные URL владельца `EriArk/crates` наряду с `EriArk/TrainerOS`;
подпись каталога, хеши и ручное принятие проекта сохранены. Publisher поддерживает
явный выбор этих двух репозиториев. Linux-проверки охватывают реальный дочерний
процесс, приватные каталоги и отклонение посторонних источников.
Сам [Session Timer](https://github.com/EriArk/crates/tree/main/widgets/session-timer)
разрабатывается отдельно. Эти изменения не означают публикацию каталога,
ARM-пакет или доставку SDK на портативки.

**21 октября — SDK-приложения в существующем Lobby и обмен сообщениями.**
Работающая программа регистрируется в обычном выборе активности GameHub Lobby;
после подготовки, Ready и явного Start два участника получают надёжный канал.
Используются действующие LobbyRuntime, private signaling и защищённый record
helper; новый сервис комнат или протокол шифрования не создавались. Есть
[языконезависимый контракт и пример](sdk/NETWORK.md), отдельная установка общего
helper без эмулятора, обработка подтверждений/переполнения и отзыв канала при
завершении приложения. Комната и приложение имеют независимый жизненный цикл.
[Локальные проверки](docs/PLATFORM_SDK.md): реальные два клиента и два TLS helper,
обмен/подтверждения, задержка состояния Lobby, crash и повторная сессия; сохранены
базовые SDK/Lobby и Social проверки. Сетевой signaling в тесте заменён фикстурой.
Повторно прошли QML-проверка и запуск сборки без тестового кода с новыми SDK
capabilities; совместимость портативок этим не объявляется.
Первоначальный SDK не включал игру; теперь отдельно опубликована экспериментальная
[Pocket Artillery](https://github.com/EriArk/crates/releases/tag/pocket-artillery-v0.1.0).
Полные #238/#239 остаются недоделанными: offline admission,
unreliable/direct fast path, пять участников, install/start/rejoin и настоящие
аккаунты/разные сети/ARM требуют продолжения. Портативки не подключались.

**21 октября — первая рабочая основа Platform SDK для Crates.** Внешняя программа
подключается к обычной оболочке по локальному JSON-протоколу, получает реальный
контекст Trainer/выбранной игры/живой сессии и может добавить текстовый виджет в
Start с обратным вызовом. Язык и движок свободны; опубликованы
[авторский вход](sdk/README.md), [протокол](sdk/PROTOCOL.md) и запускаемый пример.
Вклад снимается при завершении процесса или смене профиля; расположение хранит
существующий dashboard. [Подробности и проверки](docs/PLATFORM_SDK.md).
Пройдены API/dashboard/QML тесты; просмотрены реальные кадры виджета. Собрана
обычная Windows-версия без тестовых флагов и проверено подключение сразу после
discovery; endpoint публикуется после синхронной загрузки оболочки.
Это частичная реализация #236/#237/#244; продолжение Lobby/Network описано выше.
Media, Files, Game Tools и package SPI ещё требуют своих подключений. В карте 142 строки: дополнительно
сохранены core proposals Crates про performance, gyro и challenge cards.
Поставка исходников изолирована в `codex/platform-sdk-foundation`; незавершённые
PC/LAN/input изменения в рабочей ветке сохранены. Портативки не подключались,
установка и ARM/физическая приёмка этой версии не выполнялись.

**21 октября — пять пробелов карты закрыты документацией.** Добавлены путь автора
Crates до отзыва версии, полный цикл отзывов, внешние SDK-роли и восстановление
после прерываний. [Структура](docs/STRUCTURE_MAP_RU.md) теперь содержит 15 владельцев,
23 связи и 12 цепочек; [готовность](docs/FEATURE_READINESS.md) — 139 самостоятельных
строк с постоянными R-ID. [Реестр требований](docs/REQUIREMENTS_COVERAGE_RU.md)
связывает все 253 issue снимка (243 открытых/10 закрытых) со структурой и готовностью.
Отдельно сохранены owner requirements без issue. Обновлены устаревшие сведения:
Crates reviews требуют прежнюю установку, без двух часов; каталог/publisher уже
существуют; турниры/кланы не «отложены», а имеют открытые функции. Крупные строки
разделены, target account/economy/SDK не выданы за существующий backend. Исторический
V1 отзыв отмечен отдельно от незавершённого V2. Проверены полнота индекса, владельцы,
обратные связи и локальные ссылки. Runtime-код/WIP, устройства и GitHub issues не
менялись; новая сборка или аппаратная приёмка этим проходом не объявляются.

**21 октября — сквозные цепочки структуры.** [Карта](docs/STRUCTURE_MAP_RU.md#flows)
дополнена восемью цепочками от входа до выхода/отказа и обратной таблицей влияния.
По исходникам уточнены исполнители Downloads, развилка запуска Crates game/app,
регистрация inventory, контекст Experience и подготовка/возврат Lobby. Отмечены
отдельные границы установлено/зарегистрировано и процесс завершён/save подтверждён.
Экономические цепочки остаются целевыми. Проверка документации не является новой
runtime/device приёмкой; статусы 90 функций не изменены.

**21 октября — структурная карта консольной экосистемы.** Зафиксированы
[15 владельцев и 19 связей](docs/STRUCTURE_MAP_RU.md), роли подключаемых пакетов,
входы/выходы, независимые жизненные циклы, внешние провайдеры и опоры в исходниках.
Все 90 строк готовности связаны с основным владельцем и затрагиваемыми узлами;
их статусы не изменены. Открытые SDK/account/economy контракты отмечены отдельно.
Правила работы требуют учитывать связи при изменениях. Это документация, без
новой реализации сервисов, поставки или аппаратной проверки.

**21 октября — карта готовности вместо глобальных планов.** По решению владельца
глобальная очередь/этапы сняты; все незавершённые и непроверенные функции сохранены
в [единой таблице с галочками](docs/FEATURE_READINESS.md). Категории «отложено» нет.
Старые последовательности ниже являются историей решений, а не текущей очередью.
Последние PC/LAN/input изменения остаются отдельным WIP: есть реализация
транспорта и частичные проверки, полный игровой цикл не принят. Sacred имеет
сообщённую владельцем проблему производительности. Ранние записи ниже описывают
свои сборки, а не готовность нынешних исходников. Портативки у владельца; в этой
сверке подключения, сборки и новые аппаратные проверки не выполнялись.

**21 октября — PC-импорт и общий файловый пикер.** Games → PC теперь принимает
папку готовой Windows/Linux-игры: копирует через общие Files/Downloads, предлагает
реальный executable и создаёт карточку только после подтверждения. Лаунчер
отслеживает дочерние процессы; Home проверяет принадлежность окна текущей игре.
Пикер с местами/накопителями, breadcrumbs, списком/значками и отдельной кнопкой
выбора общий для PC, вложений, библиотеки и импорта Lobby. Предыдущая сборка
`9ba43660…` была установлена на обе портативки; сохранённые квитанции подтверждают
целостность баз. В текущем проходе меню Home просмотрено на обеих, Continue и
штатный Exit проверены на Odin. Flip потерял сеть до подтверждения Exit; после
перезагрузки владельцем активных игр нет. Это проверка небольшого native-приложения,
не Sacred/Windows gameplay; штатный Exit на Flip не объявлен проверенным.

Добавлено личное скрытие прежних коллекций при подготовке жанровых; редактирование
сохраняет этот выбор, All games остаётся доступным. ARM SeriesTests пройдены.
Сборка `ecc0d6cf…` установлена и проверена на обеих портативках; временное
PC-приложение, его карточка и папки удалены с обеих, базы/история сохранены.
[Текущий механизм PC и границы](packaging/pc/README.md).

По уточнению владельца Xbox 360/PS3 исключены из переноса: остаются 314 игр,
24 семейства, 178,80 GiB на приставку. Остальные платформы сохранены без лимита
размера одной игры. На обеих удалены копии/части исключённой очереди. Все 482 файла
оставшейся подборки присутствуют на обеих с ожидаемыми размерами. По решению
владельца долгая полная SHA-проверка SD остановлена; её завершение не заявляется.
Оба комплекта Sacred скопированы на каждую приставку: 24 файла / 20,27 GiB;
это установщики, их прежние ошибки распаковки и gameplay не закрыты.
После окончания переноса применены одинаковые библиотеки: 359 копий, включая
72 общие старые игры и без 27 повторов. Games объединяет две пары изданий Smash
в 357 карточек. На обеих созданы 12 жанровых коллекций; сейвы/профили/история
сохранены отдельно. Тематические изображения и их промпты находятся в
[assets/genres](assets/genres/README.md); код поддерживает локальную обложку
личной коллекции и пропорциональный круглый crop. Настройка runtime и
совместимость всей подборки этим переносом не подтверждены.
Сборка с обложками `67a6832d…` установлена на Odin и Flip: ARM SeriesTests и
production build пройдены, ошибки QML при запуске — 0, все 12 изображений
просмотрены с прокруткой на каждом устройстве. Повторная сверка состава,
файлов/размеров и SQLite прошла; история до/после установки совпадает.
[Состав и границы](docs/MULTIPLAYER_SELECTION_DELIVERY.md).

20 октября: согласована очередь **Picker #252–254 → PC #246–251** и параллельный перенос подборки. Объединены документы main об архитектуре, SDK и будущем backend/account с реально доставленным интерфейсом. Пикер установлен на обе портативки, PC-часть остаётся следующей; [галочки](docs/CURRENT_TASKS.md).

Game Picker обновлён на **Odin и Flip**: одна строка на игру, отдельный компактный
выбор режима, закреплённые Selected / Proposed, сохранение фокуса/прокрутки при
обновлениях. Отмена не меняет комнату; недоступный режим не заменяется незаметно.
ARM SocialTests **197/197**, QML-сценарий **133 секунды / 160 игр**, ошибки QML — 0.
На обеих портативках просмотрены настоящие окна выбора; совпадает запущенный
production SHA-256 `c9fd8128e1f1a7e9f4858fe3b15ba072959b066efa0a7ad680b1b3c9b0c3c3b2`,
базы целы и история игровых сессий сохранена. [Механизм и границы](docs/LOBBY.md#game-picker--20-октября-2026).
PC LAN и общий Remote Play в #254 остаются отдельной незавершённой частью.

Уточнён PC-сценарий по Faugus: установка или импорт готовой игры, версии Proton/FEX
из настроек с общим кэшем и переиспользованием подходящих Armada runtime,
необязательный Steam-ярлык. Согласованы отдельные игровые профили управления:
геймпад/клавиатура/мышь, кольцевые меню и размещаемые экранные клавиши/сочетания.
Обновлены issues #246–250/#77 и [экранный контракт](docs/PRODUCT_SPEC.md).
Это согласованный полный объём. Первый импорт готовой папки и native Home описаны
выше; installer/архивы, менеджер версий, игровые раскладки и PC LAN ещё не доставлены.
Подтверждена основа на Odin: UMU 1.4.4 использует установленный Proton;
обычная и PE32/i386 Windows-команды завершились с ожидаемым результатом,
для x86 журнал подтвердил FEX. Это не проверка игры/графики/контроллера.
[Исследование запуска и ограничения исходных Sacred](docs/LAUNCH80_LAUNCHER_AUDIT.md#pc--проверка-основы-запуска-20-октября-2026).

На Odin и Flip установлен блок Home/Browser/Power: новый запуск открывает Home;
браузер начинает с локальных закладок, сохраняя прежние вкладки без их загрузки.
Веб-движок запускается при открытии сайта. Добавлены меню удержания Power и
Keep awake для закрытой крышки Flip; системный suspend включён.
Проверены интерфейс, переключатель, запуск сайта и одинаковые бинарники;
ARM BrowserTests 7/7, StorageTests 12/12, PowerButtonTests 4/4, базы целы.
**Цикл сна не проверялся по просьбе владельца.** Сон активной игры пока
блокируется; физическая кнопка/крышка и восстановление после сна остаются
отдельной приёмкой. [Поставка и точные границы](docs/POWER86.md).

Владелец утвердил [подборку из 321 игры на 26 платформах](docs/MULTIPLAYER_GAME_SELECTION.md)
для Flip и Odin. Устройства подключены; параллельно идёт перенос одинаковых
файлов, после него — сверка хешей/библиотеки и доводка мультиплеера.
[План и границы](docs/MULTIPLAYER_SELECTION_DELIVERY.md).
План содержит 489 файлов / 236,75 GiB на каждое устройство; перенос ещё
не завершён и не является проверкой совместимости. На Odin освобождено место
удалением двух разрешённых Steam-игр с сохранением личных файлов/compatdata;
на Flip удаления для этого не потребовались. Источники сервера сохранены.

Личные звонки: исправлено зависание разговора у собеседника после отбоя.
Установлено на Odin и Flip; автоматическое завершение проверено в обе стороны
без ручного отбоя на втором устройстве. ARM SocialTests 193/193.
[Причина, проверки и границы](docs/CALL84.md).

Дополнение Social: отдельная всплывашка входящего звонка, постоянные кнопки
микрофона/звука/завершения в Messages, подтверждение смены разговора. Просмотренные
уведомления исчезают, Clear updates сохраняет ожидающие действия; удаление
доступно непосредственно в местах показа. Фильтр людей и повтор неотправленного
сообщения стали явными. Установлено на Odin и Flip, ARM SocialTests 189/189;
реальные вызовы, очистка/чтение уведомлений и входящий поверх игры проверены.
[Точная проверка и оставшаяся приёмка](docs/CALL83.md).

Обновлено **20 октября 2026**. Это накопительная текущая картина для публикаций,
не новая проверка устройств. История — [CHANGELOG](CHANGELOG.md), работа сейчас —
[CURRENT_TASKS](docs/CURRENT_TASKS.md), требования — [PRODUCT_SPEC](docs/PRODUCT_SPEC.md).

## Подтверждённая поставка и текущие исходники

На обе портативки установлено восстановление Fluxer после зависания сетевых
соединений: конечные сроки REST/Gateway, замена старого пула, повтор чтения без
повтора сообщений. Refresh лобби заметнее. ARM SocialTests: 180/180; потеря старых
TCP-соединений проверена на обоих устройствах без перезапуска оболочки.
На Odin исправлен встроенный микрофон (UCM + две DT-связи, перезагрузка проверена),
на Flip восстановлен незаглушённый системный выход. Реальный звонок Odin → Flip
передаёт сигнал, Mute прекращает его. Прослушивание речи и мобильная сеть остаются
владельцу; встроенный микрофон Flip этим не подтверждён.
[Сеть](docs/SOCIAL.md#восстановление-сети--19-октября-2026), [аудио и откат](docs/AUDIO82.md).

Все снятые видео собраны в локальной папке `videos/`: 12 готовых роликов и
33 исходных/промежуточных записи в `sources/`. Копии проверены по SHA-256.
[Указатель](videos/README.md) хранится в Git, MP4 не опубликованы.
Рядом в `videos/screenshots/` собраны 196 существующих снимков со съёмки,
разложенных по разделам; добавлена локальная галерея. Копии проверены,
новая съёмка и проверки устройств не проводились.

Подготовлена первая локальная 20-секундная видеопроба Home на Odin: красная тема,
Pokémon Emerald с адаптером, X Quick Apps и Y Recent/★. Flip оставлен бирюзовым
для будущих парных кадров. 720p, H.264, без аудио; файл проверен декодированием
и по кадрам. Это демонстрация текущей сборки, не новая поставка или приёмка
мультиплеера. После одобрения Home записан отдельный 35-секундный ролик Games на
бирюзовом Flip: коллекции/платформы, колесо, постраничный список, полки и сетка.
Второй локальный MP4 также проверен декодированием и по кадрам; сборка не менялась.
Также снят GameHub на Flip: My Story, горизонтальный таймлайн, галерея с плёнкой,
библиотека RetroAchievements, фильтр полученных наград и карточка Kirby’s Awakening
с переходом к сохранённому кадру. Использованы существующие данные устройства;
это просмотр прежнего достижения, не новая проверка его получения в игре.
На красном Odin также записан 21-секундный Home/Start: меню текущей игры,
игровые настройки, системные виджеты и возврат к Emerald. MP4 проверен.
После завершения захвата игры произошёл SIGSEGV Gamescope в цепочке Vulkan/PipeWire;
оболочка закрылась, Armada открыла рабочий стол. Оставшийся RetroArch не завершился
по SIGTERM. После перезагрузки восстановление Odin подтверждено. По решению владельца
диагностика отложена до окончания съёмки; причина сбоя пока не исправлена.
Продолжение серии: Social с настоящим сообщением и ответом между тестовыми аккаунтами
(27 с), Apps/Files/Browser (30 с), Crates (22 с), создание лобби, приглашение,
голосование, Ready/ручной Start и начало совместной Metal Slug 3 (67 с).
Все четыре локальных MP4 — 720p без звука, проверены декодированием и по кадрам.
Для съёмки парной игры временно согласовали различавшиеся BIOS Neo Geo; исходные
файлы затем восстановлены и проверены. Это подготовка дубля, не постоянное исправление
совместимости. Обе игровые сессии завершились штатно с результатом `returned`.
Во время одного из предыдущих дублей лобби завершилась сессия Flip; оболочка восстановлена.
Последующая запись игры закончилась без наблюдаемого падения. Это не закрывает инцидент.
Код и установленные сборки не менялись; видео не опубликованы.
Дополнительно сняты действия обоих игроков Metal Slug 3 по очереди:
перемещение, прыжок и стрельба. Отдельный игровой монтаж — 22 с;
обновлённый общий ролик Lobby → игра — 66 с. Оба MP4 проверены.
При окончании нового захвата Flip снова потерял графическую сессию;
игровая запись отмечена `interrupted`, оболочка восстановлена без перезагрузки.
На Odin выполнен штатный выход (`returned`). Оригинальный BIOS Flip восстановлен,
обе оболочки работают, запись остановлена. Диагностика сбоя остаётся отложенной.
Из готовой серии собран общий обзор на 75 секунд: Home с Emerald, четыре вида
Games, GameHub/галерея/RA, Home/Start, Apps/Files/Browser, Crates, переписка,
лобби и действия обоих игроков. 720p без аудио, восемь глав внутри MP4;
файл проверен декодированием и по кадрам. Это локальный монтаж прежних записей,
без нового подключения к устройствам, изменения сборки или публикации.
Также подготовлен вариант обзора с девятью отключаемыми русскими подписями
и отдельным SRT. Видео скопировано без перекодирования; музыка не добавлена.
[Результаты, ограничения и предложение серии](docs/DEMO_VIDEOS.md).

На Flip 2 и Odin 2 установлена одинаковая production-сборка **LAUNCH-80**:
`63a8f41be315fc2f8d1380e33645ccb9aff742a63ef543ee515204c628e03182`.
К общим Cemu/DuckStation-маршрутам из
[`a09cef0`](https://github.com/EriArk/TrainerOS/commit/a09cef0) добавлены RPCS3/Eden/xemu,
начальные привязки управления и Home/выход. Существующие Libretro-сейвы не мигрировались.
ARM-тесты standalone/RetroArch 2/2, helper 23/23; хеши запущенных сборок и целостность баз проверены.
На Odin PS3 Ping Pong прошёл игру/ввод/Home/Continue/Exit; Switch 2048 — ввод,
сохранение и повторное открытие того же поля, Home/выход. У Eden остаются запрос
ключей перед homebrew, возврат в его библиотеку после внутреннего выхода и
неверный код завершения оболочки AppImage при падении дочернего процесса.
Это ограниченная проверка образцов, не готовность всех 107 систем.
PS3/Switch проверены вне очереди по ошибке исполнителя; владелец добавлял их
в общий список, не меняя порядок. PS3/Switch остаются в конце очереди доводки.
Текущий прогон ограничен запуском из интерфейса и реакцией на контроллер:
после успеха переходим дальше. Сейвы, повторные запуски, звук и углублённая
приёмка остаются отдельной будущей работой, а не обязательным шагом каждой системы.
18 октября на Flip дополнительно проверены Channel F / BUFO, Atari 2600 / Berta and
Butterflies, Odyssey² / Bird Hunt и Intellivision / Space Raid: запуск из Games и
реакция на контроллер. Для Bird Hunt применена штатная перестановка портов только
этой игры. Сборка оболочки не менялась; это четыре образца, не проверка всех игр.
Общий последующий проход до Xbox original / Wii U охватил 35 доступных маршрутов:
**35** подтвердили запуск из Games и реакцию на контроллер: восемь первоначально
частичных результатов закрыты отдельной проверкой ввода.
Вместе с пятью прежними ранними результатами — **40** положительных в этом охвате;
**65** строк ещё без тестового содержимого. Все 107 ID отражены поимённо.
Исправлены привязка Xbox/xemu, имя BIOS ColecoVision, регистрация Sega CD,
устаревший контроллер Dolphin и обычный melonDS (firmware/назначения кнопок).
Проверки ремонтных операций 4/4; запущенные хеши совпадают, базы целые.
Дополнительный ввод подтверждён: Mega Drive, SNES, WonderSwan Color и 32X на Flip;
PS1, N64, Dreamcast и GameCube на Odin. Это не повторная проверка каждой системы
на обеих портативках. Сборка/конфигурация не менялись.
[Доказательства восьми проверок](docs/LAUNCH80_LAUNCHER_AUDIT.md#закрытие-восьми-проверок-ввода).
[Итоги общего прохода и границы](docs/LAUNCH80_LAUNCHER_AUDIT.md#общий-проход-до-xbox-original--wii-u).
[Доказательства](docs/LAUNCH80_LAUNCHER_AUDIT.md#ранние-консоли--18-октября).
Владелец положительно оценил вид Home/Start; физическое управление/звук остаются в приёмке.
Подробности: [поставка LAUNCH-80](docs/LAUNCH80_LAUNCHER_AUDIT.md#поставка-и-первый-игровой-цикл--18-октября).
Документационная чистка убрала 82 устаревших/пустых файла и около 45% строк
root/docs. Ссылки и README-изображения проверены; сама чистка не меняла приложение и устройства.

## Что уже есть

| Область | Доставленный результат и доказательства | Что не следует из доставки |
| --- | --- | --- |
| Сессия и каркас | Родная Qt/Armada оболочка на Flip/Odin; Home, Games, GameHub, Social, Apps; сохранение места, общий controller/touch, профили и first run. [Сессия](docs/SESSION_PROTOTYPE.md), [first run](docs/FIRST_RUN.md) | Универсальная установка/все модели, весь TV/controller scope ещё не приняты |
| Home и навигация | Адаптивная карточка, друзья/уведомления/Lobby, профиль, Recent/★ и Quick Apps; объёмный корпус и масштаб. [Контракт](docs/PRODUCT_SPEC.md), [масштаб](docs/DISPLAY_SCALING.md) | Тестовые данные не являются реальным прогрессом; окончательная приёмка отдельных экранов остаётся |
| Games | Коллекции/платформы, колесо/список/полки/grid, метаданные и медиа, избранное/ручные коллекции; общий прямой запуск. [Библиотека](docs/BATOCERA_LIBRARY.md), [каталог запуска](docs/LAUNCH80_PLATFORM_REGISTER.md) | Наличие core не подтверждает все игры/форматы/скорость |
| GameHub | My Story по библиотеке, таймлайн, галерея с плёнкой/100-фото буфером и отдельным избранным; RA-выбор игр/история и карточка достижения. [RA73](docs/RA73_GAME_SELECTION.md), [RA56](docs/RA56_ACHIEVEMENT_LOOP.md) | Личная RA-history ждёт Web API key; баннер/джингл/физические кнопки на финальной полировке |
| Home/Start | Home — текущая игра/её настройки, лобби/голос/уведомления; Start — виджеты/quick actions и Settings/Power/Switch. [78/79](docs/CONTROLS78_HOME_START.md) | Не новый уровень совместимости настроек всех эмуляторов; физическая приёмка открыта |
| Social | Люди → DM, группы/комьюнити отдельно, Discover; удаление друзей, выход/удаление по правам Fluxer, скрытие служебных групп. [Social](docs/SOCIAL.md), [lifecycle](docs/SOCIAL66_LIFECYCLE_CONTROLS.md), [Discover](docs/SOCIAL67_DISCOVER.md) | Live public discovery, destructive MFA flow и новый Recently Together требуют отдельных проверок |
| Lobby | Каталог 2×3, My Lobbies/расписание, wizard/Game Picker, голосование/Ready, ручной Start хозяина, общий launch splash, HUD/тёмный mini-chat. [Контракт](docs/LOBBY.md), [подготовка](docs/LOBBY63_PREPARATION.md), [HUD](docs/LOBBY64_ENTRIES_HUD.md) | Все runtime/разные сети не закрыты; Local Lobby реализован в исходниках, поставка не выполнена; Watch/переход роли не завершены |
| Apps/Files/Browser | Приложения/избранное/скрытие; Files libfm-qt с breadcrumb/нижним управлением; QtWebEngine, вкладки, bookmark/history popovers, fullscreen и общие загрузки. [Files](docs/FILES68_IMPLEMENTATION.md), [Browser](docs/BROWSER71_IMPLEMENTATION.md) | Не новая универсальная сертификация файловых backend/сайтов/устройств |
| Crates | Тематические ящики, каталог/проект, установка/запуск временных open-source примеров, подписанные обновления каталога. [76](docs/CRATES76_INSTALLER.md), [77](docs/CRATES77_CATALOGUE.md) | Физическая совместимость пакетов вне проверок, полный publishing/reviews ещё не готовы; SPI не завершён |
| Отзывчивость | PERF-72 доставлен обоим; исправлены лишние фоновые работы и use-after-free, измерены CPU/PSS на одинаковом маршруте. [Методика](docs/PERFORMANCE72.md) | Ограниченный замер не заменяет длительную приёмку; старые общие UI-fixtures не объявлены зелёными |
| Библиотечные медиа | ScreenScraper со своим информационным виджетом и подбором, пользовательские материалы; Downloads для обычных файлов/Crates. [ScreenScraper](docs/SCREENSCRAPER.md) | Artwork/redistribution не очищаются наличием scraper |
| Профили и сейвы | Локальные Trainers/PIN, собственная история, обычные save routes/backup, контролируемый Exit и capture. [Trainer saves](docs/TRAINER_SAVES.md), [exit](docs/ADVENTURE_EXIT.md) | Все runtime/миграции и переносимый полный экспорт ещё не приняты |
| Игровые адаптеры | Отдельный Pokemon experience и generic fallback; exact-build progress/read/protected-write операции, Link и журнал восстановления. [Knowledge base](docs/adapters/README.md), [Link](docs/EMERALD_LINK.md) | Не универсальный parser и не поддержка новых франшиз по одному descriptor; внешние пакеты #92 отдельно |

## Запуск и мультиплеер

Полный каталог: **107 ID в работе**, включая Xbox original. Владелец добавил PS3/Switch к обычному запуску
18 октября: на Odin проверены небольшие homebrew; ограничения Eden перечислены выше.
Коммерческая совместимость и мультиплеер этих двух систем этим не утверждаются.
LAUNCH-80 исследует готовые лаунчеры общим пакетом и проверяет игры от старых к новым.
Настоящие Cemu/ARMSX2 Libretro на устройствах сохранены; автоматическая миграция
их сейвов не разрешена предположением об «ошибочной привязке».
[Реестр](docs/LAUNCH80_PLATFORM_REGISTER.md), [исследование](docs/LAUNCH80_LAUNCHER_AUDIT.md).

Классические RetroArch, GB/GBC/GBA link, DS, PSP, Dolphin, RMG/N64, Flycast, Azahar и
один Vita homebrew маршрут имеют разные по глубине парные доказательства.
Это не «весь мультиплеер готов»: PS2, Wii U, большие группы/разные сети и
широкая совместимость остаются поимёнными пробелами в
[матрице](docs/EMULATOR_MULTIPLAYER_MATRIX.md) и [записях runtime](docs/emulators/README.md).
Обычный PSP имеет сохранённые проверки; private PSP и полный handoff-каталог остаются незавершёнными.

Remote Play использует P2P отдельного игрового медиапотока; Fluxer spectator stream
его не заменяет. Многогостевой кандидат не принят: Iris/IDR и стабильность Gamescope
остаются зависимостями. [Транспорт](docs/REMOTE_PLAY_TRANSPORT.md),
[кандидат](docs/REMOTE_PLAY_GROUPS.md). Собственный тяжёлый relay не добавляется.

Новый обязательный [стандарт эмуляторов](docs/EMULATOR_STANDARD.md) требует
фиксированных runtime/core/build/protocol/sync settings и проверки peers до старта.
Это усиление цели от [`c6aaac2`](https://github.com/EriArk/TrainerOS/commit/c6aaac2),
не доказательство, что единый admission уже завершён во всех маршрутах.

## Выпуск и границы

Первая ранняя бета — **установщик поверх Armada** с определением ОС на microSD /
внутренней памяти, отзывчивым прогрессом, минимальными действиями и восстановлением.
Публичная бета не выпущена; подготовленные портативки не доказывают чистую установку.
[Контракт установщика](docs/EARLY_BETA_INSTALLER_RU.md).

Сохраняются GPL-3.0-or-later, third-party licenses, открытые #115/116/117,
защита личного контента и отдельная юридическая проверка соглашения. Образ,
SteamOS/Bazzite, Pack Studio, Help и полный product backlog не становятся
автоматически блокерами первой беты. README-снимки пока исторические и сохранены.

Недостающие образцы Apple II / PET / Atari 800 и остальных строк реестра остаются
задачами запуска, без глобального приоритета. Положительные результаты не повторять
без причины. Остаток работ — в [карте готовности](docs/FEATURE_READINESS.md).

Серверная доставка 26 октября: Backend profiles-20261026, миграция 0006, API/worker работают. До миграции сделан backup и проверено изолированное восстановление; четыре общие таблицы остаются пустыми, тестовых результатов в live нет. [Проверка](docs/evidence/backend-profiles-20261026/live.json). Lobby не изменён.

## 2 декабря 2026 · Пульт и поле Эгрегора

Для #282 и #283 обновлены кокпит, свет, эффекты и региональные течения. Полётный сценарий прошёл на Linux и Flip 2 с программным вводом. Ручная оценка управления, продолжительный замер у причала и проверка на Odin остаются открытыми. [Видео, скриншоты и замеры](docs/evidence/2026-12-02-flight-deck-field/README.md)
