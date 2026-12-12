# OctoFox OS — Changelog

## 12 декабря 2026 — проверка Online и галерея наград на ПК, №286

- При выходе из церемонии наград галерея на ПК прекращает загрузку скрытых карточек.
- [Общий сценарий Online](docs/design/desktop-ux-review/preview-286/online-audit/README.md) проверяет вертикальную навигацию чатов, экран тренера в игровом модуле, инвентарь, бесплатную смену фона, отмену и подтверждение покупки слота, а также баланс и XP после начисления поддержки.

## 12 декабря 2026 — действия в Games, Apps и Online на ПК, №286

- В Games можно перейти с верхнего ряда игр к настройкам вида и в левую колонку. Сортировка и размер сетки сохраняются в профиле.
- В Apps закрепление на Home и в Quick Apps управляется отдельно.
- В Lobby можно ввести название с клавиатуры и убрать из подбора отдельный режим игры. В Bazaar гостю виден вход в аккаунт.
- В Chats разделены входящие и исходящие сообщения, видны время активности, состояние звонка и участники группы. В карточке друга доступно приглашение в лобби. В Search работает прямой ввод с клавиатуры.

## 12 декабря 2026 — библиотека, переписка и Bazaar на ПК, №286

- В [Games](docs/design/desktop-ux-review/preview-286/library-social/README.md) слева можно оставить только значки. В сетке появились три размера карточек и запуск при наведении с последующим нажатием. В списке звезда меняет избранное прямо в строке.
- В Chats заголовок открывает сведения о собеседнике или участниках группы. В переписке видны даты, в Communities есть поиск среди своих сообществ. Подключение из Friends требует подтверждения и повторной проверки доступности игры.
- В Bazaar можно прокрутить Festival Park за верхний край и отдать место на экране мирам игроков.

## 12 декабря 2026 — сортировка Apps и полка Crates на ПК, №286

- Apps запоминает ручной порядок ярлыков для каждого профиля. Алфавитная сортировка и перетаскивание для создания папок остаются доступны.
- В [Crates на ПК](docs/design/desktop-ux-review/preview-286/crates/README.md) все шесть сундуков теперь на одной полке. Под ней можно искать и сортировать проекты, открыть установленные приложения, обновления и очередь загрузок.
- Окно проекта показывает сведения о последнем пакете и позволяет развернуть скриншоты. При возврате сохраняется выбор в каталоге.

## 12 декабря 2026 — коллекции Games и папки Apps на ПК, №286

- В Games на ПК можно перетащить одну игру на другую и подтвердить создание коллекции. Перенос на свою коллекцию в левом списке добавляет игру без дублей.
- В [Apps](docs/design/desktop-ux-review/preview-286/shortcuts/README.md) появились поиск по названию и описанию, категории установленных приложений и отдельные папки ярлыков для каждого профиля.

## 12 декабря 2026 — Online в режиме Desktop, №286

- В [каталоге лобби](docs/design/desktop-ux-review/preview-286/online/desktop-lobby.png) можно посмотреть сведения о комнате при наведении. Из комнаты можно вернуться к списку и остаться участником.
- В выборе игры режимы видны рядом со списком. Выбранные игры и варианты для голосования остаются внизу при смене категории.
- В [Базаре](docs/design/desktop-ux-review/preview-286/online/desktop-bazaar.png) над сеткой миров появился широкий баннер Festival Park. Друзья, сообщества и результаты поиска людей на ПК показываются карточками. В переписках появилась кнопка Play together.

## 12 декабря 2026 — компактная панель Quick Apps в корпусе ПК, №286

- На ПК [Quick Apps](docs/design/desktop-ux-review/preview-286/quick-apps-integrated-720.png) занимает меньше места и продолжает нижнюю кромку экрана. Сохранены отдельные группы закреплённых и запущенных приложений, папки и счётчики окон.
- Исправлены следы кнопок у нижней границы после сворачивания панели при программной отрисовке Qt.

## 12 декабря 2026 — Quick Apps по макету №37 для ПК, №286

- В [Quick Apps на ПК](docs/design/desktop-ux-review/preview-286/quick-apps-720.png) вернулись скошенный край и подписи Pinned и Running. Кнопка скрытия окон в Overlay находится справа в одном ряду с иконками.
- Подсказка над иконкой показывает название и состояние приложения. Для нескольких окон доступен [список документов](docs/design/desktop-ux-review/preview-286/quick-apps-choice.png).

## 12 декабря 2026 — восстановление компактной панели Quick Apps, №286

- В Quick Apps на ПК вернулся компактный ряд иконок. Несколько окон приложения доступны через список по нажатию на его значок.
- При возврате в Workspace фокус получает выбранное окно. Убраны захват миниатюр и зависимость от grim.

## 12 декабря 2026 — окна по профилю экрана, №286

- В OctoFox Desktop профили Handheld и TV скрывают [вкладку Workspace](docs/design/desktop-ux-review/preview-286/hand-apps.png) и показывают [одно приложение на весь экран](docs/design/desktop-ux-review/preview-286/handheld-full.png). При возврате в Desktop восстанавливается выбранный режим окон.
- В [Workspace на ПК](docs/design/desktop-ux-review/preview-286/desktop-fit.png) для высоких окон на низком экране доступен предпросмотр Fit display. Изменение затрагивает весь выбранный монитор. Без подтверждения масштаб возвращается через 15 секунд.
- В Overlay крупное окно больше не переходит в плитку из-за запрошенного размера.

## 12 декабря 2026 — оформление окон на ПК, №286

- В [Overlay](docs/design/desktop-ux-review/preview-286/windows-overlay.png) и [Workspace](docs/design/desktop-ux-review/preview-286/windows-workspace.png) заголовки совместимых GTK-приложений используют цвета корпуса. Активное окно отмечено бирюзовым фоном и золотой линией, соседние окна — мятным фоном.
- В Overlay окна Wayland без собственной панели, например терминал Foot, получают заголовок Sway для перетаскивания. Набор штатных кнопок определяет приложение.

## 12 декабря 2026 — разделение Workspace и Overlay, №286

- Выбор режима находится в [Settings → Desktop & devices → Windows](docs/design/desktop-ux-review/preview-286/overlay-settings.png). Режим можно менять с открытыми приложениями.
- В [Workspace](docs/design/desktop-ux-review/preview-286/mode-tiles.png) обычные окна занимают плитки на отдельной вкладке Apps. Super+D переключает между ней и Home.
- В [Overlay](docs/design/desktop-ux-review/preview-286/overlay-home.png) окна свободно перемещаются поверх страниц. Вкладка Workspace убрана. Super+D или кнопка Quick Apps скрывает и возвращает группу окон. Если сочетание переназначено, используется выбранное сочетание.

## 12 декабря 2026 — раскладка Workspace по умолчанию, №286

- Убрано принудительное плавающее окно калькулятора GNOME. В [Workspace](docs/design/desktop-ux-review/preview-286/workspace-live.png) калькулятор по умолчанию занимает свою плитку. Сохранённые правила размещения продолжают действовать.

## 12 декабря 2026 — Workspace на ПК, предпросмотр №286

- В [обзоре окон](docs/design/desktop-ux-review/preview-286/workspace-manage.png) убрана правая панель. Клик по карточке открывает окно. Свернуть, развернуть и закрыть можно прямо в заголовке. Дополнительные команды открываются правой кнопкой мыши или через «…».
- Плитки можно менять местами перетаскиванием. Чтобы перенести окно на другой рабочий стол, перетащите его на вкладку. Свёрнутые окна возвращаются одним кликом.
- [Рабочая область](docs/design/desktop-ux-review/preview-286/workspace-live.png) получила боковые отступы внутри корпуса. [На небольшом экране](docs/design/desktop-ux-review/preview-286/workspace-small.png) карта тоже занимает всю доступную ширину.

## 12 декабря 2026 — контекстные меню ПК, предпросмотр №286

- На ПК правая кнопка мыши открывает небольшую карточку рядом с объектом. У [игры на Home](docs/design/desktop-ux-review/preview-286/context-games.png) можно сразу начать игру или раскрыть полное меню. В [Apps](docs/design/desktop-ux-review/preview-286/context-apps.png) первое действие зависит от того, запущено ли приложение.
- В [Files](docs/design/desktop-ux-review/preview-286/context-files.png) карточка показывает число выбранных файлов. Для группы остаются только общие команды. Удаление по-прежнему требует подтверждения.
- В [Chats](docs/design/desktop-ux-review/preview-286/context-chats.png), [Crates](docs/design/desktop-ux-review/preview-286/context-crates.png) и на [Базаре](docs/design/desktop-ux-review/preview-286/context-bazaar.png) карточки используют те же действия, что и соответствующие разделы. Карточку можно закрыть клавишей Escape или щелчком вне неё.

## 12 декабря 2026 — системные панели ПК, предпросмотр №286

- В [Start](docs/design/desktop-ux-review/preview-286/desktop-start.png) сохранены отдельные виджеты загрузок и накопителей, вертикальные регуляторы и [редактор](docs/design/desktop-ux-review/preview-286/desktop-start-edit.png). Полоски занятости накопителей появляются только при наличии данных.
- У [Settings](docs/design/desktop-ux-review/preview-286/desktop-settings.png) появились цветные значки разделов, кнопка возврата и компактная панель с поиском. [Тёмная тема](docs/design/desktop-ux-review/preview-286/desktop-settings-dark.png) использует ту же компоновку.
- [Quick Apps](docs/design/desktop-ux-review/preview-286/desktop-quick-apps.png) подстраивается под количество приложений. [Папка](docs/design/desktop-ux-review/preview-286/desktop-quick-folder.png) открывается над иконками. Назад возвращает фокус на неё.
- [Recent](docs/design/desktop-ux-review/preview-286/desktop-recent.png) и [Favorites](docs/design/desktop-ux-review/preview-286/desktop-favorites.png) занимают всю ширину. Карточки сохраняют размер при растягивании окна. Виджет недавних игр на Home сохраняет свой список при просмотре избранного.

## 12 декабря 2026 — оформление коллекций на ПК, предпросмотр №286

- В [гардеробе](docs/design/desktop-ux-review/preview-286/profile-wardrobe.png) у зеркала появилась подсветка. Кнопки вращения разнесены по краям, а надетая вещь отмечена зелёной подписью и галочкой.
- В [инвентаре](docs/design/desktop-ux-review/preview-286/profile-inventory.png) активная категория и выбранная ячейка выделены золотистым цветом. В карточке предмета увеличены подписи и значения характеристик.
- В [зале славы](docs/design/desktop-ux-review/preview-286/profile-hall.png) полка оформлена в стиле Home. Тип награды можно определить по значку и цвету ободка. Места для будущих трофеев остаются пустыми.

## 12 декабря 2026 — игровой дневник на ПК, предпросмотр №286

- В [RetroAchievements](docs/design/desktop-ux-review/preview-286/profile-achievements.png) поиск игр, фильтр платформ, значки и описание выбранного достижения теперь в одном окне. Если статус части значков неизвестен, вместо заполненной полосы видны подтверждённые достижения и количество неизвестных.
- [My Story](docs/design/desktop-ux-review/preview-286/profile-story.png) объединяет статистику, снимки и ленту сессий. Историю можно отфильтровать по игре. Снимок из коллажа открывается в альбоме.
- В [Screens](docs/design/desktop-ux-review/preview-286/profile-screens.png) можно переключаться между плёнкой и [сеткой по датам](docs/design/desktop-ux-review/preview-286/profile-grid.png), совмещать фильтры игры и типа снимка в недавних или избранных, раскрывать кадр на всё окно и возвращаться к нему по Esc.

## 12 декабря 2026 — коллекции профиля на ПК, предпросмотр №286

- Окно профиля открывается по центру. В [гардеробе](docs/design/desktop-ux-review/preview-286/profile-wardrobe.png) увеличены категории и миниатюры, сохранены примерка в 3D и поворот персонажа.
- В [инвентаре](docs/design/desktop-ux-review/preview-286/profile-inventory.png) Ctrl+F переводит курсор в строку поиска. Справа сразу видны изображение, происхождение и свойства предмета. При смене размеров окна сохраняется выбранный предмет.
- В [зале славы](docs/design/desktop-ux-review/preview-286/profile-hall.png) пять мест на полке, фильтры трофеев и наград за уровень, карточка награды с датами. Кубок можно снять с полки, даже если он на другой странице коллекции.

## 12 декабря 2026 — Files на ПК, предпросмотр №286

В Files на ПК добавлены [сетка](docs/design/desktop-ux-review/preview-286/files-grid.png), [список с сортировкой](docs/design/desktop-ux-review/preview-286/files-list.png) и [две панели](docs/design/desktop-ux-review/preview-286/files-dual.png). F3 переключает режим, Tab меняет активную панель. Ctrl+L открывает путь, Ctrl+F — поиск в текущей папке. Файлы можно выделять с Ctrl и Shift, копировать перетаскиванием и перемещать с зажатым Shift. При совпадении имён можно пропустить файл, сохранить обе версии, заменить файл или отменить операцию.

## 12 декабря 2026 — браузер на ПК, предпросмотр №286

В [предпросмотре для ПК](docs/design/desktop-ux-review/preview-286/browser-new-tab.png) вкладки и адресная строка находятся над страницей. Закладки и историю можно искать по названию или адресу. Добавлены Ctrl+L, Ctrl+T, Ctrl+W и F11. Автофокус поля на сайте больше не раскрывает экранную клавиатуру на ПК.

## 2 декабря 2026 — портативные системы на ПК

На Linux-ПК появились сетевые маршруты GB, GBC, GBA и PSP для игры с портативкой. Одиночный запуск сохраняет обычные ядра. Для первого входа в PSP-лобби подготовка создаёт настройки консоли. [Игры, сохранения и результаты](docs/evidence/2026-12-02-pocket-pc-flip/README.md).

## 2 декабря 2026 — 15 платформ RetroArch на ПК

На ПК добавлена сетевая совместимость с Flip 2 ещё для 11 платформ, включая Sega CD, 32X, PC Engine CD, Arcade и Neo Geo. При обновлении установщик добавляет недостающие ядра и сохраняет настройки пользователя. [Результаты по платформам](docs/evidence/2026-12-02-desktop-netplay-batch/README.md).

## 2 декабря 2026 — мультиплеер ПК и портативок

На PikaOS x86-64 доступны нативные ядра для общей сетевой игры с портативками на NES, SNES, Mega Drive и PlayStation. [Игры и результаты](docs/evidence/2026-12-02-desktop-netplay/README.md).

## 2 декабря 2026 — Alpha 10

Опубликованы полный установщик и обновление по Wi-Fi до Software 77. В полном установщике обновлена ссылка на ARM64-сборку DuckStation. [Проверка релиза](docs/evidence/2026-12-02-alpha10/README.md).

## 29 ноября 2026 — рецепты для металлических картриджей

Из переработчика и из грузового терминала можно открыть блюпринты, использующие выбранный алюминий или сталь. Фабрикатор показывает подходящие детали и комплекты игрока, выделяет доступный по материалам рецепт и запрашивает подтверждение перед печатью. Под недостающим металлом указаны руда и регион добычи.

## 29 ноября 2026 — примерка пигментов в Ship Home

После получения пигмента в переработчике можно сразу перейти в примерочную с выбранным цветом. Та же команда есть у цветных картриджей в грузовом терминале. Предпросмотр бесплатный. Игрок выбирает вещь и канал окраски, затем вставляет картридж и применяет цвет.

## 22 ноября 2026 — вышла Alpha 9

Опубликованы установщик и OTA Software 63 для Odin 2 и Flip 2. Полный установщик использует доступную подписанную сборку KDE 6.11 для RetroArch и больше не носит с собой вторую устаревшую копию оболочки. Для первой установки и обновления подготовлены инструкции на русском и английском. [Отчёт о проверке установщика и OTA](docs/evidence/2026-11-22-alpha9/README.md).

## 22 ноября 2026 — крупные иконки и масштаб портативки

В Games → Emulators установленные эмуляторы собраны в сетку, как в Apps, с крупными иконками и подписью платформы. Крестовина перемещает выделение в четырёх направлениях. DuckStation получает подготовленные настройки и раскладку в каталоге данных AppImage. Игра запускается с собственными библиотеками. На встроенных экранах 1080p приложения и игры по умолчанию получают рабочую область 1280×720, которая заполняет панель с сохранением пропорций.

## 22 ноября 2026 — запуск эмуляторов и управление с дивана

В Games кнопка Emulators и нажатие левого стика открывают список установленных эмуляторов с собственным интерфейсом. Можно запустить эмулятор без ROM, например для установки игры через Vita3K или RPCS3. Импорт BIOS доступен в Game preparation.

На экране входа в онлайн-лобби крестовина позволяет выбрать локальную игру. В настройках геймпада основной выбор — Automatic, Xbox, PlayStation или Switch. При выборе раскладки меняются подсказки и кнопки подтверждения и возврата. Калибровка и диагностика доступны в дополнительных настройках.

Пустая библиотека предлагает действие по контексту. Поиск можно сбросить, в пустую платформу — импортировать ROM, а в библиотеку PC — добавить игру. Базар показывает состояние сервиса рядом с образцами товаров.

## 22 ноября 2026 — геймпад в играх Crates

Лаунчер передаёт встроенным играм Crates назначение кнопок подтверждения и возврата из профиля оболочки. Базар использует ту же раскладку при запуске из библиотеки и через старый ярлык Armada. Настройки остальных контроллеров в SDL сохраняются.

## 21 ноября 2026 — персонажи и полёт

Оболочка ограничивает постоянный кэш персонажей 384 МиБ и удаляет старые пары модели и предпросмотра. Портрет занимает меньше места. В кокпите показания обновляются десять раз в секунду, а неподвижный корабль пропускает пересчёт преобразований мира. Небо считает эффекты прыжка и атмосферы только когда они видны.

## 21 ноября 2026 — управление кораблём с портативки

Правая A отвечает за взаимодействие, нижняя B возвращает назад или поднимает пилота из кресла. Меню корабля открывает Start. Левый стик управляет направлением, правый — взглядом. RT даёт тягу, LT тормозит. Вблизи островной площадки A запускает посадку с автоматическим выравниванием. Корабль завершает посадку, даже если пилот уже встал. [Раскладка и посадка](experiences/ship-home/README.md#flying-the-egregore).

## 21 ноября 2026 — объединение корабля и фестиваля

При входе в корабль можно управлять тарелкой во время загрузки каюты. Оболочка использует каталог Crates v2 и открывает установленный Bazaar из Online. Ветка фестиваля и верфь используют общий SDK, в том числе гардероб и проверку фестивальных билетов.

На Odin 2 и Flip 2 применена Software 54. В Crates доступны Bazaar 0.0.27, Pocket Golf 0.1.25 и Micro Rally 0.1.4. [Проверка на устройствах и снимки](docs/evidence/2026-11-21-main-integration/README.md).

## 21 ноября 2026 — жители портов и корабли на маршрутах

Сотрудники трёх станций могут отметить в кабине проходящий корабль. Грузовоз, разведчик и посольское судно сообщают пункт назначения по радио. У Cinder Exchange появился пират, а у Prism Anchorage и Lantern Biostation можно услышать голоса эгрегоральных скатов. [Позывные, управление и снимки](docs/evidence/2026-11-21-regional-traffic/README.md).

## 21 ноября 2026 — два порта и три новых острова

На станциях Wayfarer House и Cinder Exchange можно проложить курс до Glass Atoll и Kiln Caldera прямо из рабочих комнат. В трёх регионах теперь десять островов для посадки. Среди них приливная дельта с цветами для пигмента, разлом с бокситом и затопленная кальдера с магнетитом. [Карта регионов и снимки портов](docs/evidence/2026-11-21-regional-ports/README.md).

## 21 ноября 2026 — первая полевая экспедиция

У четырёх портов появились закрытые помещения и автоматические шлюзы. В препараторской биостанции можно сравнить два эталонных препарата под микроскопом. На Lantern Biostation доктор Нери приглашает обследовать рыб Echo Orchard. После возвращения каждый впервые описанный вид получает запись в бортовом атласе и табличку для домашнего аквариума. Пойманный экземпляр остаётся на корабле. [Маршрут и кадры с Odin](docs/evidence/2026-11-21-lantern-survey/README.md).

## 21 ноября 2026 — грузовые полки, сменные модули и тяга

На нижней палубе появились полки для собранного груза и два гнезда для модулей двигателя. Кнопка **A** у полки открывает грузовую ведомость, у гнезда — выбранное улучшение. В полёте из двух кормовых двигателей бьют пульсирующие струи. [Виды отсека и кормы](docs/evidence/2026-11-21-service-deck/README.md).

## 21 ноября 2026 — корабельный ПК и переработчик

У фабрикатора появились два отдельных прибора. Переработчик превращает образцы в картриджи. На корабельном компьютере видны состояние систем, груз и установленные улучшения. Магазин продаёт базовые блюпринты, пустые картриджи, одежду и комплекты модернизации за Sparks. [Станции и экраны ПК](docs/evidence/2026-11-21-ship-computer/README.md).

## 21 ноября 2026 — островная руда для печати одежды

На Table Isle можно вырезать боксит из жилы, на Cinder Garden — магнетит. Из них фабрикатор за два часа делает алюминиевый или стальной картридж. Сырьё и готовые картриджи можно продавать. [Управление, рецепты и кадры с Odin](docs/evidence/2026-11-21-island-mining/README.md).

## 21 ноября 2026 — растения и пигменты для примерочной

На трёх островах можно собирать цветы и получать из них шафрановый, морской и переливчатый фиолетовый красители. У каждого растения нужно выбрать две зрелые головки с пыльцой. Образец и готовый картридж можно продать. Экстракция в корабельном фабрикаторе занимает час. [Управление и кадры с Odin](docs/evidence/2026-11-21-island-botany/README.md).

## 21 ноября 2026 — рыбалка и живой улов

На Echo Orchard и Table Isle появились рыбацкие причалы. Удочка реагирует на глубину нажатия курка, рыба устаёт и может сорваться. В корабельный аквариум можно выпустить собственный улов. Его размер и окраска сохраняются при повторном входе. [Кадры с Odin и управление](docs/evidence/2026-11-21-shore-fishing/README.md).

## 21 ноября 2026 — объёмный атлас эгрегора и дальний круиз

Из кресла открывается полноэкранная карта. Можно облететь кольцо вокруг Источника, приблизить скопление энергии и рассмотреть рельеф отдельного острова. Между Lantern Reach и Cinder Drift нужен промежуточный прыжок через Prism Shoal. Внутри скоплений карта показывает дальность и время в круизе. Перелёт между Echo Orchard и Table Isle занимает около трёх минут. [Атлас и маршрут](docs/evidence/2026-11-21-egregore-atlas/README.md).

## 21 ноября 2026 — выбор места назначения на карте эгрегора

С левого терминала можно направить корабль к местному контакту или заранее выбрать остров, станцию либо маяк для полёта в соседний сектор. Карта показывает дальность от корабля или точки выхода из прыжка, орбиты местного трафика и наличие посадочной площадки. После перехода выбранное место появляется на стекле. [Карта и прибытие](docs/evidence/2026-11-21-sector-charts/README.md).

## 21 ноября 2026 — оружейные прицелы на стекле

У импульсной пушки появилась отдельная марка упреждения. Неподвижную пушку пилот наводит на неё сам, а подвес с захватом доводит ствол автоматически. Лазер показывает точку луча, ракетная установка показывает ход захвата. При подлёте ответной ракеты на стекле появляется отсчёт до попадания. [Виды из кресла пилота](docs/evidence/2026-11-21-fire-control/README.md).

## 21 ноября 2026 — проекция на стекле кокпита

На стекле во время полёта видны курс, шкала тангажа с креном, направление скорости и цель. На последних метрах захода добавляются высота относительно площадки и вертикальная скорость. Клавиша SYS открывает распределитель на правом экране. Шесть единиц мощности можно перемещать крестовиной и касанием. [Кадры полёта и правой панели](docs/evidence/2026-11-21-canopy/README.md).

## 21 ноября 2026 — выдвижные приборы капитана

Навигация и системы корабля убираются в боковые кассеты. На низкой приборной доске остались локатор, цель, дальность и скорость. При заходе на посадку там же появляется условие посадки. Любую страницу можно убрать коротким нажатием Y. [Мостик и движение панели](docs/evidence/2026-11-21-helm-drawers/README.md).

## 21 ноября 2026 — свет, орех и латунь в каюте

У откидных терминалов теперь скруглённые ореховые корпуса, тонкий латунный кант и тканые решётки под стеклом. Орех повторяется на полках спальной ниши и на кухонной столешнице. Бра освещает плетение сбоку, под козырьком видна прохладная подсветка, а по палубе у аквариума медленно движутся блики. [Кокпит и каюта](docs/evidence/2026-11-21-cabin-veneer/README.md).

## 21 ноября 2026 — капитанский мостик и прыжки в эгрегоре

У пилота появились два поднимающихся бортовых терминала и объёмный локатор с отметками контактов. Навигационный экран светится янтарным, системный — мятным. У символов, колец локатора и рисок контактов появился мягкий ореол. С левой консоли можно вызвать станцию, выбрать цель или проложить прыжок. Правая управляет распределением энергии, оборудованием и выдвижными орудиями. В секторе Prism Shoal есть своя стоянка, патруль и другой вид на кольцо Источника. [Мостик и маршрут](docs/evidence/2026-11-21-captains-bridge/README.md).

## 21 ноября 2026 — пролёт через облака к островным морям

У «Сада эха» появились хребет, защищённые бухты, заводь с устьем и скалы в открытой воде. Море занимает примерно в семь раз больше площади, чем суша. На пути от станции корабль входит в облачную полосу, ненадолго теряет дальнюю видимость и выходит к острову уже под дневным небом. [Полёт из кокпита](docs/evidence/2026-11-21-island-seas/entry.webp) · [География острова](docs/evidence/2026-11-21-island-seas/sea-overview.jpg).

## 21 ноября 2026 — открытые острова эгрегора

У «Сада эха» и трёх малых островов появилась прибрежная вода. За краем скалы она падает каскадами, распадается на брызги и поднимается туманом. При подлёте звёздное поле уступает место облакам. С посадочной площадки можно дойти до цветов на берегу и увидеть соседние острова. Панорама неба и растения взяты из Базара. [Остров на Odin 2](docs/evidence/2026-11-21-open-islands/odin-island.jpg) · [Водопад в движении](docs/evidence/2026-11-21-open-islands/odin-waterfall.webp).

## 21 ноября 2026 — жилой интерьер тарелки

На главной палубе появились купольные панели с контурной подсветкой, орбитальный светильник и деревянный настил со встроенной тканой дорожкой. У дивана открыты боковые иллюминаторы. В нишу кровати встроена панорама «Сада эха», а в технической комнате видны четыре смотровых окна гравитационной системы. [Каюта на Odin 2](docs/evidence/2026-11-21-ship-cabin/odin-cabin.jpg) · [Прежний и новый интерьер с одного ракурса](docs/evidence/2026-11-21-ship-cabin/studio-comparison.jpg).

## 21 ноября 2026 — гравитационные опоры и кормовые двигатели

Тарелка держится над площадкой на четырёх потоках светящихся колец. Излучатели разнесены к краям днища. В полёте потоки укорачиваются. Два двигателя подняты над кормой на общей стреловидной раме. С увеличением прямой тяги их выхлоп становится длиннее и ярче. [Кольца в движении на Flip 2](docs/evidence/2026-11-21-ship-gravity/flip-rings.webp) · [Корма под тягой на Odin 2](docs/evidence/2026-11-21-ship-gravity/odin-stern.jpg).

## 21 ноября 2026 — внешний корпус тарелки

С площадки видны панорамное остекление, эмалированный корпус, кормовые сопла и три выдвижные опоры. Хозяин видит тарелку снаружи при спуске на нижнем лифте. При подъёме возвращается обставленная каюта. [В полёте, Odin 2](docs/evidence/2026-11-21-ship-exterior/odin-flying.jpg) · [На стоянке, Flip 2](docs/evidence/2026-11-21-ship-exterior/flip-saucer.jpg).

## 21 ноября 2026 — выход из корабля

В нижней технической комнате появился второй лифт. После посадки он спускает персонажа на станцию «Фонарь» или остров «Сад эха». На площадке можно сойти, прогуляться и вернуться на борт тем же путём. [Выходной лифт](docs/evidence/2026-11-21-ship-boarding/service-lift.jpg) · [На острове](docs/evidence/2026-11-21-ship-boarding/orchard.jpg).

## 21 ноября 2026 — за штурвалом в эгрегоре

Кресло сдвинуто к приборам на 37 см и поднято на 10 см. Пилот держит левой рукой тягу, правой — стик, обе ноги стоят на педалях. Станцию «Фонарь» и остров «Сад эха» связывает первый маршрут. Корабль разгоняется, кренится, тормозит и садится на выбранную площадку. Последняя стоянка сохраняется в профиле. [Вид из кресла](docs/evidence/2026-11-21-ship-flight/forward.jpg) · [Руки](docs/evidence/2026-11-21-ship-flight/controls.jpg) · [Подход к острову](docs/evidence/2026-11-21-ship-flight/approach.jpg).

## 21 November 2026 — Island counter and festival collectibles

Bazaar counters now display festival plush and support changing the price or returning a listing. Beach island owners can buy their first counter and set its weekly rent. Island visits hand the peer host role to a remaining player.

## 20 November 2026 — Festival market interface

The native trade window shows the item and the Sparks on opposite sides. Owners can select a profile item, adjust the asking price with the pad or touch, and confirm. Pending trades keep their signed-off price when recovered.

## 20 November 2026 — Festival Park checkout

The SDK can request a native purchase review or private inventory picker. The
Backend handles weekly rent and the selected keeper in one transaction. A
persisted checkout can recover the original receipt after a lost response.
[Trading protocol](sdk/BAZAAR.md).


## 20 ноября 2026 — игровые параметры и движения аватара

Игры на Godot могут подключать здоровье, броню, щит, энергию и ману отдельно для каждого персонажа. SDK умеет прикреплять предмет к кисти и передавать игре действие выбранного оружия, устройства или удочки. Для джетпака, слайда и буллетджампа добавлены физическое движение и скелетные анимации. [Примеры подключения](sdk/GAMEPLAY.md) · [Движения на аватаре](docs/evidence/2026-11-20-sdk-gameplay/mobility.gif).

## 20 ноября 2026 — подсказки на корабле

При подходе к станции над ней появляется кнопка с действием. Внутри фабрикатора и примерочной подсказки внизу справа меняются вместе с выбранной деталью или цветом. Когда печать закончена, фабрикатор предлагает забрать деталь. В кресле пилота остаётся только команда «Встать».

[У станции](docs/evidence/2026-11-20-ship-prompts/interaction.jpg) · [Фабрикатор](docs/evidence/2026-11-20-ship-prompts/fabricator-actions.jpg) · [Примерочная](docs/evidence/2026-11-20-ship-prompts/looks.jpg)

## 20 ноября 2026 — гостиная и место пилота

Кресло и диван у аквариума делят один стол. На кухне появился край столешницы для завтрака, вдоль центрального прохода удобно дойти до мостика и лифта. Персональные перестановки мебели сохраняются. У пилота теперь кресло с боковой поддержкой и ремнями, раздельная рукоятка тяги слева и ручка управления справа. Низкая приборная панель оставляет планету в поле зрения.

[Гостиная](docs/evidence/2026-11-20-ship-cockpit/salon.jpg) · [Кресло](docs/evidence/2026-11-20-ship-cockpit/seat.jpg) · [Вид пилота](docs/evidence/2026-11-20-ship-cockpit/pilot.jpg)

## 20 ноября 2026 — одежда и головные уборы

В гардеробе появились два кроя джинсовых бриджей. У мужских прямые штанины и задние карманы с отстрочкой, у женских укороченные штанины с хлястиками на пуговицах. Обновлены отделка повседневной и спортивной одежды, шнуровка обуви и миниатюры вещей. Оба гоночных шлема сохраняют выбранную причёску под визором. На корабельных костюмах мягче выглядят изгибы ткани и кожи.

[Сравнение бриджей](docs/evidence/wardrobe-20261120/breeches.jpg) · [Детали гардероба](docs/evidence/wardrobe-20261120/wardrobe.jpg)

## 20 ноября 2026 — примерочная на корабле

Корабельная примерочная открывает образы профиля. На площадке можно повернуть персонажа, надеть сохранённый комплект или заменить в нём отдельную вещь. Для напечатанных деталей доступна сетка цветов с предпросмотром по зонам. [Экраны примерочной](docs/evidence/2026-11-20-ship-workshop/README.md#примерочная).

## 20 ноября 2026 — время печати деталей

Фабрикатор показывает длительность до списания материалов, оставшееся время и готовые детали. Заказы действуют для профиля на всех устройствах, включая время вне игры. Длительность рецептов — от часа до суток.

## 20 ноября 2026 — награды, печать и окраска

Игровые сессии и подтверждённые достижения пополняют профильный инвентарь.
Фабрикатор печатает отдельные детали из картриджей по многоразовому блюпринту.
В примерочной цвет открывается для аккаунта, а отделка сохраняется на экземпляре вещи при продаже.
[Правила, проверка обмена и снимок примерочной](docs/evidence/2026-11-20-ship-workshop/README.md).

## 20 ноября 2026 — каталог фабрикатора

У корабельного стола появился каталог блюпринтов и картриджей. Комплект выбирается целиком, а материалы и превью показываются для каждой детали отдельно.

## 20 ноября 2026 — студия в Ship Home

Кормовые каюты объединены в жилую студию. У аквариума и спальной ниши появились кухня, стол-фабрикатор и круглая примерочная с закрывающейся ширмой. В примерочной доступны три комплекта THREAD. Палубный подъёмник ведёт в круглое техническое помещение.

## 20 ноября 2026 — форма лица при повороте

Убраны бугры на переходе от глаз к щекам и вискам. В ревизии 15 сохранена глубина посадки глаз, а боковой свет плавно проходит по коже при повороте головы.

## 20 ноября 2026 — посадка глаз в профиль

В ревизии 14 углублены глазницы и сглажен переход век в кожу. При повороте головы белок и радужка глубже сидят под веком. Все 14 форм глаз используют обновлённую посадку.

## 20 ноября 2026 — Взгляд персонажа

На Home, в профиле и на корабле персонаж переводит взгляд на доступное действие. В ревизии 13 у круглых глаз слегка поднята середина верхнего века, у миндалевидных укорочен внешний кончик ресницы.

## 20 ноября 2026 — посадка глаз и моргание

У всех 14 вариантов глаз нижняя линия стала ровнее, внешний уголок слегка
приподнят. Верхняя линия века расширяется к наружному уголку, радужка
заходит под ресницы. На лице сглажен рельеф, оставшийся от прежних нарисованных глаз.
При моргании веки закрывают белок и радужку. Выбранные глаза и цвета
сохраняются. Общий пакет SDK установлен и проверен на Odin 2 и Flip 2. [Сравнение в движении](docs/evidence/2026-11-20-avatar-eyelids/README.md).

## 15 ноября 2026 — подготовка обзора Alpha 8 (ветка обзора)

В Settings → Personalization восстановлен реальный выбор Turquoise, Red, Green,
Blue, Orange и Dark с сохранением настройки. Исправлено внутреннее имя
сетевой сессии после переименования: пробел в `OctoFox OS-…` нарушал
валидатор эмулятора; теперь используется допустимый префикс `OctoFox-`.
Добавлены проверки сохранения палитр и допустимого сетевого имени.
[Проверки и обзорное видео](docs/evidence/alpha8-overview-20261115.md).
Публичный Software 49 не заменён; для проверки использован частный Software 51.

## 15 ноября 2026 — Alpha 8 / Software 49

Автоматический аккаунт после Fluxer, временный ник, собственные ник и аватар
в визарде, восстановление профиля до загрузки местных изменений. Старые
сохранённые входы Fluxer поддержаны. Повтор потерянного ответа не создаёт лишнюю
сессию; связанный аккаунт управляется единым входом Fluxer. Добавлено уведомление
об обновлении. Объединены Ship Home, Bazaar, инвентарь и работа над оболочкой;
коммерция Bazaar остаётся выключенной. Большой ресурс изображений переведён
на Qt BIG_RESOURCES для сборки при ограниченной памяти.

Релиз и подписанное OTA опубликованы; Software 49 установлен через публичное
OTA на Odin/Flip, с откатом 48. Восстановление Ren проверено через сохранённую
сессию на Odin; Mika — после обычного входа Fluxer на Flip. Второй вход в OS
не понадобился, прежние аккаунты сохранены без дубликатов. [Доказательства](docs/evidence/2026-11-15-alpha8/README.md).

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


## 14 November 2026 — larger Crates and clearer categories

Replaced the uneven 2+4 composition with six equal tiles in a 3×2 grid. Chest
renders use a straighter angle and tighter framing; all titles sit underneath.
Directional controls follow the new grid and retain selection on catalogue return.
The six categories are What's New, Workshop, Games, Apps, Games Tools and
Addons/Extensions, with matching emblems and actual content grouping. Older
signed catalogues remain compatible and cannot overwrite the new navigation.
Installed private sequence 42 on Odin and Flip; all six sections and Back were
checked on both. [Screenshots and validation](docs/evidence/2026-11-14-crates-grid/README.md).

## 14 November 2026 — approved collection, Crates and platform artwork

- Replaced 22 collection paintings with compact SVG-derived geometric icons,
  preserving existing saved artwork addresses and personal overrides.
- Replaced six painted Crates with attributed low-poly model renders and a short
  opening animation; reduced motion still opens the catalogue immediately.
- Added 31 licensed console photographs with source hashes and installed credits.
- Corrected circular mask resolution at handheld UI scale, keeping small icons sharp.
- Installed private sequence 39 on Odin and Flip; 59 focused tests and UI checks
  passed. Captured real screens/open/back, preserved personal data and rollback,
  and cleaned temporary device artifacts. [Evidence and limits](docs/evidence/2026-11-14-art-direction/README.md).

## 14 ноября 2026 — образцы оформления коллекций, Crates и платформ

Добавлены [сравнения и редактируемые исходники](docs/design/art-direction-267/README.md)
для #267: SVG-коллекции, адаптированные CC0-сундуки Kenney и реальные фотографии
четырёх консолей с подтверждённым происхождением. Подготовлен выборочный аудит
остальных иллюстраций. Runtime, навигация и установленная версия не изменялись.

## 14 November 2026 — official community links

- Added website and Discord actions to Settings → System → Credits, with
  preserved focus on browser return and visible opening errors.
- Installed private sequence 37 (`5991c2b5`) on Odin and Flip. Live links and
  browser return passed; 61 interaction/19 Apps checks and light/dark/error UI
  checks passed on the native host. Physical/offline acceptance remains open.
- Reconciled issues #262–266 with accepted decisions. Bazaar, trading and economy
  code and the public Alpha 7 release remain unchanged.
- Removed temporary handheld delivery files and retained working rollback.
  [Delivery details](PROJECT_STATUS.md#14-november-2026--official-community-links).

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

## 14 ноября 2026 — Apps и подключаемые библиотеки

- Steam-игры из Apps направлены в существующий игровой цикл; PC/Crates-игры
  доступны для возврата через Quick Apps.
- Обработчик Apps входит в пакет оболочки и откатывается вместе с ней. Сохранены
  обычные запросы закрытия, добавлены восстановление соединения и возврат после
  собственной кнопки Minimize приложения.
- Подключение/отключение карты автоматически обновляет доступность; сканирование
  ROM/Steam откладывается до завершения игры. Общий индекс сохраняет обложки,
  избранное и записи отключённых карт.
- Private sequence 35 установлена на Flip/Odin. Проверены Ark/KWrite на обоих
  и полный цикл Dead Cells через Steam на Flip. Физическая смена карты,
  Windows-установщик и совместимость других игр остаются отдельными проверками;
  у Sacred 2 на Odin выявлена проблема сворачивания. Публичный релиз не менялся.
  [Подробности](docs/evidence/2026-11-14-apps-storage/README.md).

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


## 2026-11-13 — OctoFox OS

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

## 10 ноября 2026 — подготовка установки без перепаковки KDE

Flathub runtimes активируются из проверенного OSTree cache без создания второго
сжатого bundle на устройстве. Подписи, закреплённые версии и offline recovery
сохранены. Убраны повторные проверки неизменившегося staging и повтор всего плана
после согласия на обновление helper. Для независимых code/recovery copies
используется reflink, если файловая система его поддерживает.
На Flip проверены реальная активация, откат и повторная установка; Setup
автоматически открыл TrainerOS. Новый подписанный комплект 27/28 подготовлен;
временный обход UFS и неактивное старое ядро Iris отмечены отдельно.

## 10 ноября 2026 — автоматический вход после установки и ошибки Setup

Успешная установка, повторное завершение и repair переходят прямо в TrainerOS
после закрытия транзакций. Ошибка перехода не маскируется под сбой установки.
При ошибке сохранены объяснение в окне и приватный журнал; аварийный выход
дочернего процесса также вызывает сообщение. Подтверждённая пользователем
ошибка не показывается повторно. После перезагрузки Flip исправление применено
к его Setup; на устройстве проверены сообщение об ошибке и обработка аварийного
выхода worker. Финал установки пока блокирует диагностированный UFS stall.
Подготовлен полный комплект Software 25/26, runtime 26; чистая приёмка не заявлена.

## 10 ноября 2026 — новая ARM-сборка и аппаратная проверка

Подготовлен полный закрытый комплект последних UI-изменений: Software 21/22,
runtime 24. В независимую cross-сборку включён Qt WebEngine; проверены источник,
бинарник и ресурсы аватара. Обе портативки загрузились в Armada 20261110.066ecdc после
очистки устаревших boot entries с сохранением recovery. На Odin обнаружена
гонка с миграцией автозапуска Armada; session default теперь ждёт её завершения.
Обычный reboot Odin подтвердил исправление. Подготовлен отдельный комплект
23/24 + runtime 25; подписи и HTTPS feed проверены. По поручению владельца
существующий Odin обновлён до нового UI без переустановки эмуляторов; данные
сохранены, работающий ELF и основные экраны проверены. Managed OTA пока не засчитан. [Текущий проход](docs/evidence/2026-11-10-device-validation/README.md)
не является публичным релизом или завершённой приёмкой установки/OTA.

## 10 ноября 2026 — первый запуск и телефонная регистрация

В подписи ScreenScraper добавлена краткая рекомендация для мультиплеера
(метаданные числа игроков); вход по-прежнему необязателен.

Упрощены шаги визарда: имя/эмблема внутри общей страницы, Light/Dark и
Normal/Large в Comfort, отдельные необязательные входы TrainerOS/Fluxer,
RetroAchievements и ScreenScraper. Добавлены локальные QR официальных страниц
регистрации с возвратом к той же форме. Убраны обязательные Controls/Time;
сохранены миграция прогресса, защищённое возобновление и офлайн-завершение.
Исправлена блокировка браузерного входа во время визарда, обычный запуск
приложений остаётся закрыт. [Проверки](docs/evidence/2026-11-10-wizard/README.md).

## 10 ноября 2026 — New Collection, Power и вложенные окна Start

Уменьшено окно выбора типа коллекции, убраны объёмные цветные кнопки Power
и плитки Select в Apps. Устранено наложение вложенных экранов на панель Start.
Оформление и управление Home сохранены по уточнению владельца.
[Проверки и границы](docs/evidence/2026-11-10-popup-polish/README.md).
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

## 10 ноября 2026 — Chats: иконки слева и отдельные друзья

Добавлена вертикальная навигация вместо верхних текстовых вкладок. Разделены
личные переписки, группы, сообщества, поиск и друзья/заявки. Добавлены счётчики,
сохранение фильтра по разделу и маршрутизация уведомлений к нужной иконке.
Системные кнопки и композиция списка рядом с разговором сохранены.
[Проверки и ограничения](docs/evidence/2026-11-10-online/README.md).

## 10 ноября 2026 — Online: группы, соединение и каталог Lobby

Создание группы доступно через обычное меню с A/touch без дубля кнопки.
Исправлены повтор stale menu command, отображение статуса/ошибок и фокус
под системными панелями. Скрытый каталог не опрашивается; списки кешируются.
Применён выбранный вариант №1: общий список личных/групповых переписок слева,
разговор справа, отдельные сообщества/каналы и явный выбор друзей через +.
Групповые уведомления открывают Messages. Bazaar не менялся.
[Проверки и ограничения](docs/evidence/2026-11-10-online/README.md).

## 10 ноября 2026 — Browser / Files: управление мышью и фоновая работа

Browser: джойстиковый курсор, R3 для контекстного меню, клик на локальном старте,
редкий опрос ввода в простое и заморозка невидимых страниц с учётом Chromium.
Files: отмена устаревших чтений без отмены копирования, сортировка и форматирование
в рабочем потоке, подготовленные строки вместо пересборки при каждом чтении rows.
[Проверки и ограничения](docs/evidence/2026-11-10-browser-files/README.md).
Без установки на устройства; подготовленный Setup из `dc378c7b` не заменён.

## 10 ноября 2026 — Apps: меню Home и живые приложения

Home вместо постоянной угловой кнопки; Return / Minimize / Close application,
возврат на исходный экран и сохранение штатного запроса закрытия. Quick Apps
показывает живые/свёрнутые приложения без дублей и потерь при изменении вместимости
избранного. Сетка показывает запуск и состояние. Files возвращает уже открытое
окно для следующего документа; ошибки запуска из Crates видны пользователю.
Browser учитывает фактический передний план оболочки для ввода и заморозки страниц.
[Проверки](docs/evidence/2026-11-10-apps-lifecycle/README.md); без установки и пересборки
ранее подготовленного полного Setup.

## 10 ноября 2026 — полный кандидат Alpha с новым Settings

Собран полный Setup из `dc378c7b`: Software baseline 19, OTA target 20,
runtime set 23. Включены новый интерфейс, явные feeds и application identity
ScreenScraper без личного аккаунта. Проверены подписи, HTTP resume с 1 MiB,
91 файл и соответствующие исходники. Контрольная пара содержит одинаковый код.
Устройства не менялись, кандидат не опубликован; временные дубликаты очищены.
[Идентичности и границы](docs/evidence/2026-11-10-alpha-preparation/README.md#подготовленный-пакет).

## 10 ноября 2026 — единый интерфейс Settings, System и Updates

Настройки используют плоские строки с переносом текста, спокойным выделением,
ползунками с уровнем и прокруткой за фокусом. Исправлены Clock, Controller,
сеть, профили, библиотека, хранилище и инструменты игровых раскладок. Updates
показывает основное действие текущего состояния; восстановление вынесено
отдельно. Перезапуск подтверждается на отдельном экране с Cancel по умолчанию.
Серверные UI-проверки охватывают 18 страниц в Light/Dark; Software Update и
interactions прошли. Установок на устройства не было.
[Проверка и границы](docs/evidence/2026-11-10-settings-ui/README.md).

Подготовка Setup: конфликт ручного launcher обнаруживается до записи bootstrap;
полный кандидат принимает ровно три HTTPS feeds; исправлено имя candidate.
Artwork smoke приведён к текущей навигации и реальному Qt image provider:
повтор прошёл вместо прежних 22 ошибок сценария.
[Подготовка Alpha](docs/evidence/2026-11-10-alpha-preparation/README.md).

## 10 ноября 2026 — сборка Alpha и проверка HTTPS-доставки

Большие series/cover resources используют Qt BIG_RESOURCES: ARM64 и x86
Release собираются без прежнего compiler OOM; все 28 PNG сверены и декодируются.
Закрытый подписанный Setup и контрольная пара OTA подготовлены, серверная
проверка HTTPS/download resume/90 файлов прошла. Установка и OTA на Odin
не выполнены: устройство пропало из сети до переноса. Flip также недоступен
по SSH. Дополнительный artwork smoke не прошёл (22 ошибки).
[Фактическая приёмка](docs/evidence/2026-11-10-handheld-acceptance/README.md).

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

## 10 ноября 2026 — Python media: гибридный Vita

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


## 2026-11-04 — точный VirtualJaguar и проверка обеих копий исходников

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

## 2026-11-04 — новые ядра в Setup и обновление Flip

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

## 2026-11-04 — реальный запуск новых ядер и исправление AppleWin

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

## 2026-11-04 — кандидаты оставшихся ядер собраны из известных исходников

Все 18 имеют закреплённые
исходники, ARM64-бинарники и успешную проверку загрузки/ABI под QEMU. Добавлены
cross-build recipes, проверка входов/выходов и отдельный пакетировщик; устранены
ошибки build tools и неявного связывания math/udev. Комплект 158 МБ содержит
исходники, бинарники, журналы и toolchain inventories; все вложения прочитаны.
7 guard-тестов прошли на Windows и Linux. Это новые кандидаты, а не восстановленное
происхождение прежних файлов: установленный набор, Setup и 58/76 старых source
bindings сохранены. Следующий шаг — private RetroArch на Flip и продвижение
проверенных кандидатов в новый recoverable runtime generation.
[Артефакт, 18 результатов и границы](docs/evidence/2026-11-04-core-rebuild/README.md).

## 2026-11-04 — ещё восемь исходных сборок без замены эмуляторов

Точные upstream inputs установлены
для 58 из 76 cores: добавлены MAME, ScummVM, Stella, Cemu, TIC-80, FBNeo, Fuse и
Game & Watch. Ещё 8 capsules собраны с Git-зависимостями; всего в реестре выпуска
78. Новый core-source комплект 1,87 ГБ содержит 55 уникальных архивов, наши патчи
и notices; все 121 вложение прочитано повторно. 21 проверка упаковщиков прошла
на Windows, реальный архив собран и сверен на Linux. 18 неизвестных inputs,
VirtualJaguar dirty diff и полный build/dependency review остаются открытыми.
Все бинарники/портативки сохранены; публичного выпуска пока нет.
[Артефакт, покрытие и точный остаток](docs/evidence/2026-11-03-core-sources-followup/README.md).

## 2026-11-03 — исходный комплект для фактических RetroArch cores

Проверены байты и ARM64-архитектура всех 76 ядер. Для 50 найдены точные upstream
inputs; новые 43 source capsules собраны с вложенными зависимостями. В отдельный
комплект включены наши handheld recipes/patches, notices и 47 уникальных source
archives. Каждое вложение повторно прочитано при проверке упаковки.
Добавлен `core_sources.py`: не принимает подменённый core, неверную ревизию,
неполную опись или источник с другим hash. Исправлены получение официального
SoundTouch и чтение Citra revision после двоичной таблицы. Прошли 21 проверка на
Linux и те же группы на Windows. 26 неизвестных inputs и неполный binary build
review явно сохранены; новые материалы не объявлены разрешением распространения.
Портативки, runtime и публичный release не менялись.
[Подробности](docs/evidence/2026-11-03-core-sources/README.md).

## 2026-11-03 — загрузка большого установщика и разделение исходных материалов

Добавлен небольшой Download kit: получает закреплённые части Setup с GitHub,
продолжает обрыв, проверяет хеши, распаковывает и открывает обычный установщик.
Повторный запуск проверяет готовые файлы; чужие изменения не перезаписываются.
Подготовлен кандидат 3,55 ГБ: код и runtime не меняются, source archive больше
не содержит отдельно распространяемую геометрию аватара. Оригиналы сохранены.
Собраны ещё три exact-source capsules Azahar/melonDS/RPCS3. 88 Linux-проверок и
реальный серверный цикл упаковки прошли. Публичный выпуск и установка на устройства
в этом проходе не выполнялись; оставшиеся материалы распространения записаны
[отдельно](docs/evidence/2026-11-03-release-delivery/README.md).

## 2026-11-03 — доставка hybrid Setup и граница альфы

На Flip через GUI установлен runtime sequence 12: официальный DuckStation загружен
во время установки, права запуска AppImage исправлены. Аудиты прошли без ошибок,
28 проверенных личных файлов не изменились. Возврат в отдельную сессию/Home и
частный каталог эмуляторов подтверждены; прежнее поколение сохранено для Recovery.
Проверен вход из игры в выбор сетевого режима; новая парная игровая проверка не
выполнялась. Первый административный выход потребовал перезагрузки из-за runtime
lease; штатный выход через меню затем прошёл правильно.
Владелец разрешил альфу с явно обозначенными незавершёнными функциями. Odin не
менялся, публичного выпуска нет. [Подтверждения](docs/evidence/2026-11-03-hybrid-runtime/README.md).

## 2026-11-03 — официальная загрузка runtime и права запуска AppImage

Setup умеет получить закреплённый официальный DuckStation до активации, продолжить
обрыв и отвергнуть несовпавший файл. Подготовлено runtime media без его бинарника:
126 остальных записей побайтово соответствуют прежней описи; PS1 netplay не меняется.
Исправлены права запуска AppImage, потерянные при сборке из обычных скачанных файлов.
Прошли 49 Linux-проверок и реальная загрузка upstream asset; новый runtime archive
проверен полностью. Полный Setup-кандидат 3,95 ГБ собран и независимо проверен, включая 72 bootstrap
файла и подписи вложенных пакетов. На устройствах активация ещё не выполнена. Подготовлена
[матрица зависимости мультиплеера от версий](docs/MULTIPLAYER_RELEASE_MATRIX_RU.md)
с реальными пробелами платформ и порядком завершения; это не обещание готового
универсального multiplayer.

## 2026-11-03 — ещё два исходных архива и точные условия DuckStation

Исходники Cemu/ARMSX2 привязаны к строкам ревизий в фактических AppImage и собраны
с Git-зависимостями. Дополнение 160 849 920 байт проверено чтением всех шести
вложений; всего подготовлены 24 source capsules. Для DuckStation сверены LICENSE
и README точной версии; вопрос преднастроенного публичного пакета вынесен на
выбор владельца. Эмуляторы/платформы не исключались, установленный runtime не
менялся. [Материалы и оставшиеся условия](docs/evidence/2026-11-03-appimage-provenance/README.md).

## 2026-11-03 — исходники и лицензии для полного установщика

Добавлены сборщики закреплённых Git-исходников с вложенными зависимостями и
source/notices из фактического runtime media. Собраны 22 source archives и
отдельный комплект 38 Python sdist с лицензиями/патчами. Единый исходный архив
2 024 867 840 байт собран; все 48 вложений повторно прочитаны и сверены.
17 проверок прошли на
Windows и Linux. Составлены описи Flatpak inputs и семи AppImage без запуска игр.
Публичного выпуска и изменений установленных портативок нет; полная приёмка
исходников/лицензий остаётся открыта. [Материалы и границы](docs/RELEASE_SOURCE_BUNDLE_RU.md).

## 2026-11-03 — Alpha Preview в Crates

В серверном каталоге 43 все 18 проектов получили суффикс **(Alpha Preview)**
и пояснение в описании. Унифицированы прежние пометки Micro Rally и Companion.
Обновлены названия записей пакетов; их файлы, версии, хеши и совместимость
не менялись. Подпись и публичное обновление 42→43 проверены.
[Отчёт](docs/evidence/2026-11-03-crates-alpha-preview/publication.json).
Обновление каталога не требует переустановки игр; портативки не затрагивались.

## 2026-11-03 — доступ ScreenScraper в пакете приложения

Подготовлена поставка доступа приложения отдельно от личного аккаунта игрока.
Публичный сборщик отклоняет отсутствующие ключи приложения и личные поля в payload;
старый приватный формат сохранён для отката. Прошли 40 результатов QtTest на ARM64
и 34 Python-проверки. Production `2a6c9c9b` установлен на Flip через GUI Setup;
живой вход использовал ключ приложения из пакета и сохранил личный аккаунт.
Flip оставлен в отдельной сессии на Home; полный кандидат 08 собран, но целиком
с нуля повторно не устанавливался. Добавлена опись состава для проверки исходников и
лицензий полного набора; скачаны и сверены с PyPI все 38 точных Python sdist.
Это ещё не разрешение распространения или публикация полного набора.
[Контракт](docs/SCREENSCRAPER.md), [доставка и границы](docs/evidence/2026-11-03-isolated-install/README.md).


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


## 2026-11-03 — карточка первого запуска проверена после обновления

Исправленная компоновка `215f5eac` установлена отдельным Software-обновлением
через GUI поверх собственного комплекта эмуляторов. Все четыре действия карточки,
включая Continue, целиком видны; прямое нажатие проверено. Профиль, база и завершённый
мастер сохранились; новый профиль при проверке не создавался. Оболочка оставлена
на Home. [Результаты и границы](docs/evidence/2026-11-03-isolated-install/README.md).


## 2026-11-03 — полное обновление чистой установки на Flip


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
для двух строк и прокрутку. Доставка этой последней QML-правки ещё выполняется.


## 2026-11-03 — обновление самого Setup без переустановки профиля

Реальный переход между полными кандидатами обнаружил запрет изменения bootstrap.
Новый Setup теперь явно предлагает обновить служебные компоненты: проверяет прежние
файлы, атомарно меняет полное дерево и сохраняет старую версию. Журнал позволяет
продолжить после прерывания, доверенный ключ и личные данные сохраняются. 39 Linux-
проверок прошли, включая прерывания до/после замены, занятый runtime и изменённые
файлы. Доставка исправленного установщика на Flip выполняется; публичного выпуска нет.

## 2026-11-03 — первый запуск после чистого Setup

Полный кандидат 03 установлен на Flip через обычный GUI, включая регистрацию
сессии. Пройдены мастер, обнаружение библиотеки на microSD, запуск NES Pong в
изолированном RetroArch и штатный выход обратно. В исходниках исправлены доступность
продолжения создания профиля на небольшом экране и чтение Steam-игр, перенесённых
через ссылку на другой диск; восемь Linux-проверок Steam прошли. Доставка этих
правок ещё выполняется; публичного релиза и проверки всех игр это не означает.
[Подробности](docs/evidence/2026-11-03-isolated-install/README.md).

## 2026-11-03 — обязательный состав сессии в Setup

Реальная установка на Flip дошла до системной регистрации и обнаружила пропуск
`.service`/`.conf` при переносе исходников сборочным скриптом. Полный staging теперь
берётся из git archive; bootstrap отвергает отсутствие любого из 14 файлов сессии
до упаковки. Восемь Linux-проверок прошли. Изолированные runtime уже установились,
обычная авторизация и продолжение проверены; повтор полной чистой установки ещё
предстоит. [Состояние и доказательства](docs/evidence/2026-11-03-isolated-install/README.md).

## 2026-11-03 — проверка после перезагрузки и исправление Setup для composefs

На Flip подтверждены перенос библиотеки и очистка сохранённого пользовательского
ПО; дополнительная копия сохранений на компьютере проверена. Прежние системные
компоненты TrainerOS и эмуляторы удалены, Armada и сеть сохранены.
Первый настоящий Setup обнаружил неверное определение физического диска при
`composefs`. Добавлено чтение точного `/sysroot`, без подстановки диска игр/HOME.
Шесть Linux-проверок и реальный probe прошли; Setup перепаковывается, чистая
установка ещё не завершена. [Доказательства](docs/evidence/2026-11-03-isolated-install/README.md).

## 2026-11-03 — новый автономный кандидат и восстановление установки

Собран полный изолированный Setup из `3f8c0dbc`: оболочка, собственные эмуляторы,
bootstrap и соответствующие исходники. Стендовый цикл прерывания/продолжения,
повтора, обновления, отката и удаления прошёл с сохранением личных данных и
посторонней установки Flatpak. Production дал первый кадр на закреплённой Armada.
Flip переведён в обычный Desktop, резервная копия проверена. Очистка сохранённого
пользовательского ПО начата; после потери связи итог ожидает проверки журнала.
Новая системная установка ещё не запускалась. Это не приёмка чистой установки
и не публичный выпуск.
[Результаты и границы](docs/evidence/2026-11-03-isolated-install/README.md).

## 2026-11-03 — независимый комплект эмуляторов

- По решению владельца отменена миграция чужих эмуляторов: TrainerOS получает
  собственные версии, Flatpak-установку и данные рядом с EmuDeck.
- Согласован чистый путь установки на Flip после готовности комплекта, с резервной
  копией сохранений и отдельной папкой игр/BIOS на microSD. Очистка ещё не выполнена.
- [Границы и проверка](docs/ISOLATED_INSTALL_RU.md); прежние результаты общей установки
  остаются историческим свидетельством, а не приёмкой новой схемы.

## 2026-11-03 — единый Setup для оболочки и эмуляторов

Подключена установка всех собранных компонентов из подписанного автономного набора:
native/AppImage, ядра, точные Flatpak-версии, окружения сетевых помощников и голоса.
Setup ведёт журнал файлов и резервных копий; после прерывания предлагает продолжение
или возврат, оболочка до восстановления не запускается. Изменённый пользователем
код сохраняется; удаление возвращает прежние файлы и не удаляет данные приложений.
Откат согласует поколение runtime с сохранённой версией Software. Для нового
профиля RetroArch добавлена привязка установленного помощника защищённых сохранений,
без подмены явных пользовательских путей и без ослабления проверки содержимого.
18 новых ARM64 Linux-проверок и 28 проверок Setup прошли. После отмены системной
авторизации Setup продолжает завершение установки без повторного скачивания.
Чистая привилегированная установка,
лицензионный комплект и публичный выпуск остаются отдельными незакрытыми этапами.
[Устройство и границы установщика](docs/FULL_BUNDLE_RU.md).

## 2026-11-03 — автономный комплект эмуляторов и локальная установка

Подготовлены точные рабочие сетевые сборки, обычные эмуляторы, 76 ядер RetroArch,
зависимости голоса/мультиплеера и опись важных настроек. Пользовательские BIOS,
игры, сохранения, учётные записи и глобальные конфиги не переносились.
Setup умеет использовать локальный подписанный Software-пакет без сетевого
fallback; повреждённый архив и неявный откат отвергаются. Скрипты голоса/захвата
добавлены в общий устанавливаемый список. 88 проверок прошли; реальный пакет
прошёл автономный цикл установки/проверки/повтора/удаления в чистой Armada
с сохранением тестовых личных данных. Установка всех runtime одним нажатием,
миграция, полный source/licence inventory и публичный выпуск ещё не завершены.
[Состав и оставшаяся работа](docs/FULL_BUNDLE_RU.md).

## 2026-11-03 — уточнение происхождения аватара

Получены обе ссылки CGTrader: Anime hair style 20 / 14, автор only3dstock,
Royalty Free License (no AI). Источники и автор добавлены в asset notices.
Следующий вопрос — публичная упаковка моделей, а не поиск источника;
редактируемые оригиналы и утверждённые причёски сохранены.

Записано подтверждение владельца: тело сгенерировано им в нейросети по ранее
созданному ассистентом изображению. Для двух предоставленных причёсок владелец
подтвердил разрешённое использование из бесплатной библиотеки и готовит ссылки
для фиксации точных условий и атрибуции. [Запись источников](assets/avatar/README.md).
Модели, runtime и статус публичного выпуска не изменены.

## 2026-11-03 — подготовка пре-беты и исправления установщика

Устранены также пропуски клиентских файлов Crates и сетевых помощников в Setup.
Wi-Fi/Bluetooth/Nearby используют существующие ограниченные права; установка,
repair и uninstall учитывают их файлы в общем журнале. Личные сети и данные
пакетов сохраняются. Проверен реальный распакованный Setup на Linux.
Полный пакет прошёл цикл подписи/распаковки/установки/аудита/повтора/удаления с
отдельным тестовым ключом. Подготовлены архивы исходников и source RPM зависимостей;
создан только draft GitHub release, без публичных assets/feed.
[Сохранённые результаты](docs/evidence/2026-11-03-prebeta/README.md).

Setup теперь содержит используемые PC helpers, а журнал установки принимает
их точные пути. Preview сохраняется от установки до настроек оболочки. Исправлен
install prefix профильных ресурсов; native staging включает Files и menu-cache
с лицензиями. Production-кандидат запустился в чистой свежей Armada до первого
кадра; пройдены Linux-проверки подписей/восстановления и Qt-проверки обновлятора.
Подготовлен ключ OTA и закреплена база Armada. Это подготовка, **не публичный
релиз**: [проверки и незакрытые условия](docs/PREBETA_RELEASE_RU.md).

## 2026-11-03 — оригинальная графика стала основной

Кубические существа теперь выбираются во всех разделах адаптера даже при наличии
старых частных пакетов. Прежний автоматический приоритет этих пакетов отменён;
их файлы и выбор сохранены. Значки лиги заменены собственными абстрактными
медальонами с сохранением игровых названий и прогресса. Персонажи Care Center
и магазина стали собственными роботами, покеболы в декорации лечения — кубическими
капсулами. ARM/UI-проверки прошли; установлен одинаковый Release на Flip/Odin.
Просмотрены настоящий профиль Flip и отдельный пример Odin, пользовательские
данные сохранены; оба устройства возвращены на обычный Home.
[Изменение и evidence](docs/evidence/2026-11-03-original-art-default/README.md).

## 2026-11-03 — Home-карточка без наложений

Перестроена презентация Emerald: название игры стало главным заголовком,
значки и статистика собраны в компактную полосу, команда подстраивается под
оставшееся место. Достижения, Screens и Start получили отдельный нижний ряд.
Общий коллаж учитывает повёрнутые края и тень рамок при вписывании.
18 ARM UI-состояний прошли; одинаковый production Release установлен на Flip/Odin.
Проверены настоящая команда, карточка игры без адаптера, альбом и возврат на Home.
Пользовательские данные и графические пакеты сохранены.
[Изменение и доказательства](docs/evidence/2026-11-03-home-adapter/README.md).

## 2026-11-03 — встроенные кубические существа вместо пустых изображений

Добавлены оригинальные символические портреты для всех 1 579 форм текущего
справочника, шесть анимаций и три эмоции. Неизвестные формы получают общий образ;
пользовательские иллюстрации и отдельные анимации сохраняют приоритет.
Кадры строятся из общей геометрии, без цветной каймы черновой генерации.
Исправлено наложение портрета и сведений на статистику в компактной карточке команды.
Пройдены ARM-тесты и 48 UI-отрисовок. Production Release установлен на Flip/Odin,
встроенная графика и движение проверены в отдельном примере на обоих дисплеях.
Обычные профили, настройки и частные пакеты сохранены; они по-прежнему имеют приоритет.
[Покрытие, происхождение, проверки и доставка](docs/CUBOID_CREATURES.md).

## 2026-11-03 — образец оригинальных кубических существ

Подготовлены пять силуэтов для обсуждения стиля #161, просмотр в реальных размерах
32–160 px и черновая четырёхкадровая проба моргания. Сохранены исходные изображения,
промпты и происхождение; просмотрены светлое/тёмное окружение и кадры анимации.
Проба не была готова к поставке из-за каймы и изменения контура. На этом шаге
встроенный fallback и оценка стиля оставались открытыми; портативки не менялись.
Позже в тот же день стиль одобрен и поставлен новый геометрический набор (запись выше).
[Материалы и ограничения](docs/design/cuboid-creatures-v1/README.md).

## 2026-11-03 — категории пространства игры и читаемый Emerald

Длинный список экранов заменён категориями Team / Field Guide /
Center / Trainer с запоминанием раздела. Удалена пустая Game spaces; для игры
без адаптера основной пустой вкладки нет. Select открывает пространство выбранной
игры без запуска. Исправлены цвета тёмной темы, меню команды и обрезание сведений.
Один ARM Release установлен на Flip/Odin; проверки и реальные переходы пройдены,
сохранения не редактировались. Исправлен отступ нижних действий под двумя ушками X/Y.
[Текущая проверка и поставка](docs/evidence/2026-11-02-emerald-workspace/README.md).
На этом шаге оригинальный набор #161 ещё не был поставлен; частные packs сохранены.


## 2026-11-02 — подготовка выбранной сетевой игры и карточка Select

В исходниках удалено массовое стартовое хеширование ROM/образов. Лобби сначала
показывает кандидатов; выбранная игра проверяется отдельно с отменой и прежней
точной проверкой допуска. Ручная отметка мультиплеера и выбор режима платформы
сохраняются независимо от ScreenScraper. Контекстное меню стало карточкой игры
с иконками, пояснениями и группами Game / Library / View.
Проверки пройдены; одинаковый ARM Release установлен на Flip/Odin с сохранением
данных. На Flip проверены сохранение ручной отметки/режима и отмена изменений
настройки через Automatic; в коротких замерах Home/Apps чтения ROM не обнаружено.
[Контракт и текущие результаты](docs/evidence/2026-11-02-demand-multiplayer/README.md).

## 2026-11-02 — обновлённая оболочка и Companion 0.1.1 на обеих портативках

Совмещены профиль, подготовка игр и новая жизнь Companion. Подписанный пакет
0.1.1 и одинаковая ARM Release-оболочка установлены на Flip/Odin с сохранением
данных. Исправлена пустая подсказка общих кнопок-иконок: текст читается и следует
теме. На устройствах просмотрены свои аватары, движения, закрытие створок,
входы/возвраты профиля и подготовка игр. Это заменяет ранний статус «без доставки».
[Проверки и границы](docs/evidence/2026-11-02-profile-polish/README.md#final-delivery).
Сравнение CPU требует отделить фоновое чтение игровых образов; ускорение всей
системы и физическая приёмка не заявляются.

## 2026-11-02 — игровая карточка профиля

Персонаж получил отдельную сцену, уровень — щит и сегментированную полосу опыта;
рядом находятся Искры, пять мест трофеев и последние достижения/приключения.
Верхняя строка Player profile и View as player удалены. Карандаш редактирования,
приватность и крестик стоят возле имени и остаются доступны при прокрутке.
Углы внешней карточки скруглены сильнее; публичные профили друзей сохранены.
Совмещено с исправлениями Companion `252a2a44` и подготовкой игр `9c8b2221`.
После возобновления доступа общий ARM Release установлен на Flip/Odin;
27 проверок импорта и три QML-сценария прошли. Настройки, исходные строки баз
и аватары сохранены. Более поздние движения/шторки Companion включаются отдельно.
[Проверки и ограничения](docs/evidence/2026-11-02-profile-polish/README.md).

## 2026-11-02 — Companion 0.1.1 опубликован в Crates

[Пакет](https://github.com/EriArk/crates/releases/tag/home-companion-v0.1.1) доступен
в подписанном каталоге 42 для aarch64/x86_64. Обновлены Home-only декларация и
ссылка на host `5420614a` с автономными анимациями, уведомлениями, наградами и
раздвижными створками. Эти функции остаются в оболочке; пакет её не обновляет.
Публичные архивы, подпись, delta и обновление 0.1.0→0.1.1 с сохранением данных
проверены на сервере. На этапе публикации портативки не затрагивались. [Состояние](docs/HOME_COMPANION.md).

## 2026-11-02 — самостоятельная жизнь и игровые реакции Companion

Добавлены заметные движения в маленьком слоте: персонаж осматривается,
потягивается, машет, садится и меняет позу/выражение. Новое уведомление вызывает
облачко «!» с переходом в inbox; ачивка — поднятие её значка над головой и сияние.
При уходе окно закрывают футуристичные створки, при возврате они ждут загрузки.
Уход, игровой прогресс и профиль остаются у прежних общих сервисов.
[Код, серверные проверки и ограничения](docs/evidence/2026-11-02-companion-life/README.md).
Это не новая установка на Flip/Odin: владелец пока запретил обращения к ним.

## 2026-11-02 — Companion: GPU-анимация и полноценная выгрузка вне Home

В общем Qt SDK убран пересчёт всей геометрии при каждом движении скелета:
использован GPU skinning с прежней моделью и выражениями лица. Весь виджет
уничтожается вне активного Home/под панелями и возвращается одним экземпляром.
Home-contributions по умолчанию не доступны в Start. Скругление применяется
ко всей поверхности, сохраняя чёткость при масштабировании.
Это исходники с native/QML/3D проверками, не новая поставка Flip/Odin:
владелец отложил обращения к портативкам. Пакет Companion 0.1.0 неизменен.
[Подтверждения и оставшиеся условия](docs/evidence/2026-11-02-companion-fixes/README.md).

## 2026-11-02 — Companion из Crates на обеих портативках

Подготовленная ветка интегрирована с main, Release-оболочка и опубликованный
пакет 0.1.0 установлены на Flip/Odin. Companion выбран на Home со своими образами.
Исправлены touch Feed/Rest, повторные QML bindings и Open из каталога вне Home.
Проверены меню, сохранение выбора и данные; native/QML проверки прошли.
Углы по указанию владельца не менялись: [Crates #2](https://github.com/EriArk/crates/issues/2).
Измеренная стоимость анимации остаётся высокой, оптимизация не объявляется готовой.
[Проверки, поставка и границы](docs/evidence/2026-11-02-companion-delivery/README.md).

## 2026-11-02 — экран подготовки игр и BIOS-паки

- Добавлен общий экран недостающих BIOS/firmware для обычной игры и multiplayer, с точными именами, file/folder picker и фоновым импортом через общие Downloads.
- Добавлены автоматический подбор из ZIP/7Z/RAR, распознавание известных BIOS по суммам, сохранение конфликтующих файлов и удаление исходного архива в корзину только после успеха.
- Подключены метаданные установленных RetroArch-ядер и отдельные console-файлы Nintendo Online; Sega CD регистрирует BIOS в runtime-профиле. Цельные NAND/PUP ещё требуют native-установщиков.
- По исправленному макету платформы и значки находятся слева, имена файлов и Online — справа в том же окне. Непроверенный вход сохраняет жёлтое предупреждение.
- Экран установлен и просмотрен на Flip/Odin; последняя правка отложенной прокрутки пока только на Flip. 27 проверок импорта прошли. Владелец передал финальную сборку другому чату, повторная QML-проверка остаётся открытой. [Поставка и передача](docs/evidence/game-preparation-20261102/README.md).

## 2026-11-02 — прямой Home и звонки без лишнего меню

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
Companion отложен владельцем до публикации в Crates; его установка — следующий
отдельный шаг. Физическая приёмка звонка/кнопок остаётся отдельно.
[Проверки и границы](docs/evidence/2026-11-02-direct-home-calls/README.md).

## 2026-11-02 — прямой Home свёрнутой игры

- Уровень перенесён с аватара в конец имени, Искры остаются под именем.
  Промежуточный вариант с крупной отдельной колонкой отменён владельцем.
- Подсказки кнопок перенесены влево; часы, состояние сети и батарея — вправо.
  Состояние сети поступает от системного backend Qt без поиска сетей в фоне.
  Часы стоят у правого края. Нажатие Wi-Fi открывает общий поповер подключения
  над иконкой; пароль, ошибки и повтор подключения сохраняют существующий поток.
- Ушки Quick Apps / Recent показывают символы выбранного контроллера и сразу
  обновляются при смене типа. Круглые подложки под символами убраны.
  Для клавиатуры используются действующие X/Y вместо стрелок неизвестного pad.
- Home при свёрнутой игре открывает сразу то же меню, что и во время игры.
  Continue выбран первым; новая игра не запускается, процесс и маршрут сохраняются.
- Быстрая смена образа доступна в общем игровом меню. Без живой игры обычное
  меню Home остаётся прежним.
- Установлено на Flip/Odin с сохранением данных и настроек. Пройдено 82 Windows
  Qt проверки и QML-сценарии; на устройствах просмотрены шапка, ушки и Wi-Fi
  из нижней панели. Физический цикл игрового Home остаётся отдельной приёмкой.
  [Проверки и границы доставки](docs/evidence/2026-11-02-home-menu/README.md).

## 2026-11-02 — подготовка native Online Nintendo

- Wii: отдельные режимы Wiimmfi/WiiLink; 3DS/Wii U: Pretendo через штатные эмуляторы.
- Settings → Games & library → Online services: выбор, инструкция, подтверждение
  подготовки и проверка локальных файлов/настроек. Свои console dumps и аккаунты
  пользователи подготавливают в эмуляторах; ROM автоматически не патчится.
- Прежний Lobby/явный Start/Home/exit; после запуска комнату выбирают внутри игры.
  Нет whitelist проверенных игр и требования одинаковых ARM/x86 бинарников для
  native сервиса. Потеря Lobby не убивает продолжающийся матч и не вызывает rejoin.
- Изменения не установлены на устройства. [Реализация, проверки и границы](docs/emulators/nintendo-online.md).

## 2026-11-02 — подготовка DS Wireless 2–4 и ARM64 WFC

- DS Wireless расширен до четырёх мест для нового runtime-пакета, с отдельным
  защищённым подключением каждого гостя и проверкой полного состава перед Start.
  Старый парный пакет остаётся двухместным; фильтра по проверенным названиям нет.
- Согласованный выход сохраняет только собственный результат. Исправлен ложный
  обрыв у медленного хоста после штатного завершения более быстрого клиента.
- Подготовлены ARM64 frontend/зависимости и отдельное WFC-ядро. Прогоны реальных
  DS процессов на 2/3/4 участника, WFC persistence и защита сейвов проверены без
  портативок. [Подробности и границы](docs/evidence/ds-groups-preparation-20261102/README.md).
- Установка новых пакетов ещё не выполнена; прежние результаты на устройствах
  не выдаются за свежую проверку. Изменения Home/Wi-Fi другого потока сохранены.

## 2026-11-02 — устанавливаемые Home-виджеты и пакет Companion

- Опубликован [Companion (alpha) 0.1.0](https://github.com/EriArk/crates/releases/tag/home-companion-v0.1.0)
  для aarch64/x86_64, подписанный каталог 41. Проверены публичные байты и установка.
- Crates-пакет может объявить до восьми Home-виджетов с доверенным renderer.
  Сторонние QML/библиотеки внутри оболочки не исполняются; незнакомые renderer,
  пути вне пакета и неполные ассеты не показываются как доступный виджет.
- Open выбирает установленный виджет в Home; внешний launcher использует общий
  `ui.home.widget:1` с проверкой профиля и ревизии контекста. Текущая игра не прерывается.
- Состояние питомца и выбор профиля сохраняются после удаления/переустановки.
  Фоны и предметы приходят из пакета, а не дублируются в ресурсах оболочки.
- Пакет требует обновлённую оболочку. Публикация Crates не означает её установки
  или аппаратной приёмки. [SDK](sdk/HOME_WIDGETS.md), [Companion](docs/HOME_COMPANION.md).

## 2026-11-02 — живой Companion и общий Qt SDK аватара

- Добавлен питомец в пользовательский слот Home: внешность из профиля,
  кормление с предметом в руке, отдых в кресле, три фона, мягкие потребности
  и сохранение по владельцу. Долгое отсутствие не наказывается.
- После замечаний владельца убрана сетка из шести кнопок. Состояния представлены
  лёгкими кругами с иконками; дополнительные действия находятся в гамбургере.
  Кнопка Play отменена: шкала заполняется от игрового времени, 100 пунктов/час.
- SDK получил общий Qt presenter со скелетом, мимикой, плавными дополнительными
  позами, точками крепления предметов и остановкой скрытых сцен. Источник модели
  и одежды остаётся общим, отдельного аватара для питомца нет.
- Подключены новые достижения, тихие подсказки и существующий inbox. Сохранены
  touch, контроллер и общий выбор виджета. [Изменения и проверка](docs/evidence/2026-11-02-home-companion/README.md).
- Установка/аппаратная приёмка и перенос внешних Quaternius-анимаций остаются
  открытыми; серверный рендер не является проверкой портативок.

## 2026-11-02 — подготовка питомца-помощника Home

- Согласованы мягкое тамагочи, аватар из профиля, реакции на новые достижения
  и ненавязчивые подсказки к существующим уведомлениям.
- Подготовлены 14 небольших CC0-предметов Kenney с лицензиями, хешами и
  воспроизводимым импортом; проверен состав бесплатных анимаций Quaternius.
- Изучены открытые реализации ухода и сохранения состояния; чужой код не включён.
- Нарисованы и сохранены в проект три отдельных фона без персонажа и элементов
  интерфейса: дневная комната, солнечный сад и вечерний уголок.
  [Контракт, источники и оставшаяся реализация](docs/HOME_COMPANION.md).
  Это подготовка ассетов, не установленный виджет.

## 2026-11-02 — общий слот Home и граница адаптера

- Левая область Home принадлежит оболочке. Адаптер больше не уменьшает её;
  достижения выбранной игры размещаются внутри карточки справа.
- Добавлен выбор Downloads, Storage, Clock и Battery с сохранением для профиля.
  Start и смена игры не меняют выбор. Есть касание и управление контроллером.
- Стандартный слот вмещает 4×4 ячейки Start; меньший экран использует компактное
  представление. [Расчёт и управление](docs/CONTROLS78_HOME_START.md#home-widget-area).
- По последнему уточнению колокольчик сдвинут левее: его квадратная область
  имеет одинаковые отступы сверху, справа и снизу.
- Установлено на Flip/Odin. Проверены сохранение выбора после перезапуска,
  Downloads и получение Storage сразу на Home; устранён цикл QML-обновления
  видимости Storage. [Проверки и границы](docs/evidence/2026-11-02-home-widget/README.md).

## 2026-11-02 — колокольчик и Wi-Fi

- Уведомления перенесены из Home и меню Home в колокольчик шапки, также доступный
  через Home+Y. Уровень — на аватаре, Искры — под именем; узкий поповер заканчивается
  у левого края карточки игры.
- Wi-Fi получил сведения о сети, автоподключение, скрытый SSID и повторный ввод
  пароля. Ошибка авторизации остаётся видимой; старый пароль сохраняется при
  отказе, а новый записывается только после успешной новой авторизации.
- Установлено на Flip/Odin. На Flip проверены реальный отказ авторизации,
  повторный ввод, восстановление рабочего подключения и автоподключение.
- Сохранены Bluetooth, прежние источники inbox и NGPC Link из общего main.
  [Проверки, доставка и оставшиеся ограничения](docs/evidence/2026-11-02-bell-wifi/README.md).
- По новому запросу рассчитано место под выбираемый виджет Home: 4×4 в обычной
  компоновке. Последующий блок выше доставил выбор и исправил границу адаптера.

## 2026-11-02 — отдельный DS Nintendo WFC

- Добавлен Online-режим melonDS DS с автоматической AP/DNS Kaeru, собственным
  экраном и WFC-прогрессом; NDS/SRL/ZIP/7z без списка проверенных названий.
- Стабильный MAC и WFC ID сохраняются вместе с собственным прогрессом; исправлена
  отсутствующая регистрация MAC в upstream core options. Solo SAV не переносится.
- Используются прежние Lobby/явный Start/Home/выход. Исчезновение лобби не убивает
  native игру, возвращение участника её автоматически не запускает.
- Исходники, pinned recipe, native и C++ проверки подготовлены **без устройств**.
  Портативки не обновлялись. Обычный DS wireless не изменён; R043 остаётся частичным.
  [Контракт и доказательства](docs/emulators/melonds-wfc.md).

## 2026-11-02 — Neo Geo Pocket/Color Link

- Добавлен обычный путь Lobby на двух игроков с ручным Start, своим экраном,
  звуком и управлением. Используется готовая кабельная эмуляция NgpCraft mirror.
- Поддержаны NGP/NGC и ZIP/7z с одним картриджем, без списка проверенных игр.
- Собственный linked progress сохраняется отдельно с резервной копией,
  проверкой версии и атомарной записью; обычные solo saves остаются прежними.
- При обрыве/рассинхронизации игра останавливается и предлагает вернуться в
  лобби. Автоматического запуска при появлении участника нет.
- Установлено на Flip/Odin вместе со свежим ускорением библиотеки из другого
  чата. Native/SDL/save/Lobby проверки и запуск поставки подтверждены;
  универсальная совместимость игр и других архитектур не заявлена.
  [Точные результаты и границы](docs/evidence/ngpc-link-20261102/README.md).

## 2026-11-02 — одноразовое сканирование библиотеки

- Добавлен выбор: один проход при запуске или только ручная команда в
  Settings → Library. Навигация и таймеры больше не пересканируют ROM.
- Каталог и оформление сохраняются между запусками; избранное обновляет кеш
  без обхода. Последняя доступность хранится в SQLite v18; запуск проверяет файл.
- Старые снимки проверяются после открытия профиля отдельным работником,
  а скрытые панели Home/Recent выполняют меньше повторных вычислений.
- Установлено на Flip/Odin, оба открыли Home. Прежние данные, настройки и
  runtime helpers сохранены; 182 результата QtTest прошли, один пропуск из-за
  отсутствующего avatar pack в контейнере. Проверка ручного Settings/restart
  на устройстве ожидает освобождения Flip от параллельных NGPC-проверок.
  [Доказательства и границы](docs/evidence/2026-11-02-catalogue-performance/README.md).

## 2026-11-02 — выбор файлов и диалоги сайтов

- Встроенный Browser использует общий файловый picker: один/несколько файлов,
  папка с содержимым, фильтры типа и сохранение выбора между каталогами.
- Текстовые запросы сайта редактируются общей клавиатурой; подтверждения,
  уведомления и вопрос об уходе со страницы оформлены карточкой TrainerOS.
  Apply возвращает текст в карточку, отдельное OK отправляет его сайту.
- Смена/закрытие вкладки, уход из Browser и смена Trainer отменяют запрос;
  поздний ответ не попадает в другую вкладку. Стиль и прежние загрузки сохранены.
  Установлено на обеих портативках, 71 результат QtTest и runtime-сценарий
  Chromium на Flip/Odin прошли; физическая приёмка и внешние сайты отдельно.
  На Odin после установки открыто окно подготовки профиля, выход в Home
  задержан чтением карты и пока не подтверждён; основной стенд далее — Flip.
  [Проверки и границы поставки](docs/evidence/2026-11-02-browser-dialogs/README.md).

## 2026-11-02 — завершена общая поставка Neo Geo CD

- NeoCD NetPlay и опубликованное исправление восстановления входа объединены
  в production-сборке `bec90bc3…` и установлены на Flip/Odin. Первая попытка
  ранее была остановлена защитой версии; теперь зависимость устранена.
- Отдельное сетевое ядро установлено на обоих устройствах. Обычный NeoCD,
  личные данные, настройки и остальные runtime-пакеты сохранены; точные
  запущенные версии, старт и зависимости ядра проверены.
- NGPC остаётся следующим незавершённым механизмом: native mirror уже изучен,
  связка с Lobby и защищённым жизненным циклом ещё не реализована.
  [Реализация NeoCD](https://github.com/EriArk/TrainerOS/commit/5627e9b1),
  [сохранённое исправление Accounts](https://github.com/EriArk/TrainerOS/commit/94b923a0),
  [фактическая поставка](docs/evidence/neogeo-multiplayer-20261102/README.md).

## 2026-11-02 — сверка незавершённых core-функций

- Проверены текущие исходники и требования Browser, Files, Settings, контроллеров
  и диагностики. Отсутствующее поведение отделено от физической приёмки готового.
- Уточнены остатки общего выбора файлов/диалогов, сетевых папок, инвентаря программ,
  диагностики, PC/TV и аккаунтов. Исправлен устаревший статус R089 после доставки
  восстановления сессии. Это документационная сверка, не новая поставка.
  [Карта следующей core-работы](docs/CURRENT_TASKS.md#сверка-незавершённого-core--2-ноября-2026).

## 2026-11-02 — основной аккаунт офлайн и восстановление сессии

- Серверный профиль остаётся основным без интернета, в том числе после перезапуска.
  Сохраняются имя, уровень и последний подтверждённый баланс Искр с отметкой офлайн.
- Обновление сессии выдерживает потерю ответа и перезапуск: защищённый журнал
  позволяет повторить ту же операцию, сервер сохраняет защиту от чужого повтора.
- Backend и обе портативки обновлены. Реальное отключение сети, перезапуск и
  автоматический возврат проверены на Mika/Ren; привязки, кошельки, покупки,
  образы и призы сохранены. 161 серверный и 41 клиентский тест прошли; один
  платформенный тест пропущен. Многодневное удержание входа остаётся открытым.
  [Доказательства и границы](docs/evidence/2026-11-02-session-recovery/README.md).

## 2026-11-02 — Neo Geo CD Netplay и исследование NGPC

- Neo Geo CD добавлен в обычный мультиплеер на два места: общий Lobby,
  существующие соединения/реле, явный Start и временные сетевые сохранения.
- Отдельное NeoCD-ядро устраняет зависимость снимков от адресов процесса,
  изменение памяти при restore и потерю backup RAM при откате. Обычное ядро
  не заменяется; списка разрешённых названий нет.
- Production-сборка готова. Защита установки обнаружила более новую оболочку
  восстановления входа другого чата и остановилась до замены файлов. NeoCD
  на Flip ещё не включён: нужна пересборка с опубликованным account-recovery.
  Odin не подключался. 77 RetroArch и 105 lifecycle-тестов прошли; проверены
  native снимки и подключение двух процессов RetroArch на тестовом диске.
- Для NGPC сравнили готовые реализации и проверили mirror на четырёх native
  машинах с задержкой. Интеграция этого кабеля с Lobby ещё предстоит.
  [Подробности и ограничения](docs/emulators/neogeo-multiplayer.md),
  [доказательства](docs/evidence/neogeo-multiplayer-20261102/README.md).

## 2026-11-02 — восстановление файловой системы и завершение очистки Odin

- Подтверждено удаление четырёх согласованных Steam-игр и их локальных данных;
  защищённая владельцем установка сохранена, свободно 111,49 GiB.
- Восстановлены журнал и счётчики ext4. Проверка записи выявила сохраняющуюся
  задержку: 184 с на 1 MiB, после сброса SD-контроллера — 13 с; чтение по хешу верное.
  После временного режима только чтения владелец подтвердил привычную медленную
  работу карты и попросил вернуть запись. Штатное подключение возвращено в `rw`,
  ошибочный TRIM/DISCARD отключён. TrainerOS на Home; аппаратная исправность
  этим не подтверждается, но продолжение не блокируется новой диагностикой.
- На Flip и Odin снова подтверждён незавершённый refresh серверной сессии; протокол входа
  этим восстановлением не менялся. [Доказательства и следующий шаг](docs/evidence/2026-11-01-account-identity/README.md).

## 2026-11-01 — Doom multiplayer

- Добавлена платформа Doom и маршрут Odamex через обычное лобби на 2–4 места.
  Сервер работает у хозяина сеанса, адреса задаются автоматически.
- Поддерживаются собственный IWAD и явные наборы WAD/DeHackEd, кооперативный
  режим и deathmatch. Проверяются все зависимости и их порядок; допуск не
  ограничен вручную проверенными играми. Ограничения конкретного движка сохранены.
- Обрыв отзывает соединение и сервер сеанса, оставляя клиент игроку;
  одиночные настройки/сохранения отделены от сетевого режима.
- Production-сборка установлена на Flip поверх свежего исправления идентичности;
  данные, настройки и остальные runtime-пакеты сохранены. Native проверки на
  двух/четырёх клиентах прошли, включая одинаковый IWAD с разными именами.
  Odin не подключался: владелец сам проверяет карту.
- [Результаты и состояние установки](docs/evidence/doom-native-20261101/README.md),
  [форматы и сопровождение](docs/emulators/odamex.md).

## 2026-11-01 — имя подключённого аккаунта в игровом профиле

- Основной идентичностью принят постоянный Fluxer ID и связанный серверный
  TrainerOS-аккаунт. Имя локального профиля больше не перекрывает его в плашке,
  игровом профиле и Home-меню; чужой аватар не смешивается с текущим кошельком.
- Edit подключённого профиля использует редактор Fluxer. Локальные настройки
  явно отделены подписью Local profile; сохранения и владельцы данных не меняются.
- 32 ARM account tests прошли, один Windows-only тест пропущен. На обеих
  портативках повторный вход восстановил существующие тестовые балансы.
  Потеря сессии при неоднозначном результате refresh остаётся открытой задачей.
  [Контракт](docs/PLAYER_PROFILE.md#primary-identity).

- Итоговая сборка с опубликованным Model 3 собрана на microSD Flip и установлена на обе портативки. Проверены имена Ren/Mika, прежние балансы и Edit → Back; базы, настройки и аватары сохранены. Ошибки записи microSD Odin остаются отдельной проблемой: снимок метаданных готов, журнал восстановлен с кодом 0, идёт полная проверка без записи. [Фактическое состояние](docs/evidence/2026-11-01-account-identity/README.md).

## 2026-11-01 — Model 3 Cabinet Link

- Лобби получило маршрут связанных автоматов Supermodel на 2–4 устройства
  через существующее соединение. Сетевые адреса задаются автоматически;
  роли автоматов выбираются в сервисном меню самой игры.
- Свои настройки и NVRAM сохраняются отдельно для каждого места; обрыв связи
  оставляет игру открытой. Автоматического выбрасывания обратно в игру нет.
- Допуск основан на штатном загрузчике ROM и сетевых возможностях эмулятора,
  без списка вручную разрешённых игр. Неполные комплекты не допускаются.
- Установлено на Flip с сохранением данных и настроек. Пакет для Odin готов,
  но установка отложена: после восстановления доступа обнаружены ошибки записи
  microSD и её переход в режим только чтения. Позже общий shell обновлён вместе с исправлением профиля; отдельный пакет Supermodel на Odin ещё не установлен.
- [Результаты и состояние поставки](docs/evidence/model3-link-20261101/README.md),
  [сопровождение и ограничения](docs/emulators/supermodel.md).

## 2026-11-01 — установленные Steam-игры в общей библиотеке

- Games → Steam показывает реальные игры, локальные обложки/логотипы, разработчика
  и год выпуска. Можно запускать игру и возвращаться к ней с Home.
- Игровая история начинается после появления окна игры; запуск клиента, вход или
  обновление Steam не считаются сыгранной сессией. Сворачивание не создаёт второй запуск.
- Выход закрывает конкретную игру и сохраняет снимок; клиент Steam продолжает работу.
  Изменение LastPlayed в манифесте больше не ломает сохранение снимка последнего экрана.
- Установлено на Odin/Flip: Dead Cells на Flip и Celeste на Odin → Game Options → выход/возврат.
  Физические кнопки и общая совместимость игр отдельно открыты.
  [Проверки и ограничения](docs/evidence/steam-library-20261101/README.md).

## 2026-11-01 — завершена прерванная проверка Odin

- После перезагрузки владельцем подтверждены загрузка TrainerOS и повторный
  переход Plasma → TrainerOS: Home отображается, Start открывается/закрывается,
  яркость 75% и громкость 0% сохранены, база проходит проверку.
- Plasma завершилась без нового падения, связь при повторном переходе сохранилась.
  Причина предыдущего обрыва не установлена; исправлением сети это не объявляется.
  Исходники и установленная сборка не менялись, физическая приёмка отдельно открыта.
  [Свидетельства](docs/evidence/session-polish-20261101/README.md#odin-после-перезагрузки-владельцем--1-ноября-последующая-проверка).

## 2026-11-01 — завершение Plasma и сохранение яркости

- При входе в рабочий стол сохраняется текущая яркость встроенного экрана;
  возврат из KDE использует штатное завершение сессии.
- Исправлен найденный на Flip сбой PulseAudioQt при выходе Plasma. Патч работает
  только с проверенной версией системной библиотеки и сохраняет stock fallback.
- Установлено на Odin/Flip, завершение Plasma успешно на обоих. Flip вернулся
  в отвечающий Home; на Odin подтверждена активная сессия, но последующая потеря
  сети оставила финальную визуальную проверку открытой. Упаковка host-артефакта
  в публичный image/OTA отдельно не выполнена.
  [Проверки и границы](docs/evidence/session-polish-20261101/README.md).

## 2026-11-01 — возврат из Steam через рабочий стол

- Ярлык «Вернуться в TrainerOS» включён в установку сессии; отдельная ручная
  установка больше не нужна. Существующие пользовательские ярлыки сохраняются.
- На Odin и Flip пройден реальный путь Start → Steam → рабочий стол → TrainerOS,
  проверены изображение и реакция интерфейса, сохранённые входы и профили.
  По 12 проверок сессии прошли на каждом устройстве; обе оставлены в TrainerOS.
- Отдельно зафиксированы падение Plasma при выходе на Flip и сброс яркости при
  смене среды. Они не помешали возврату, но остаются открытыми.
  [Подробности и ограничения](docs/evidence/steam-return-20261101/README.md).

## 2026-10-29 — исправлено падение при завершении оболочки

- Обработчики системных служб и связей Main отключаются до разрушения данных
  экранов. Исправлены повторные входы в интерфейс при завершении Power / Apps,
  очистке медиа и удалении службы Lobby; обычная финализация игры сохраняется.
- Обновлены Odin и Flip с сохранением их профилей, настроек и avatar pack;
  4 набора / 69 Qt-проверок прошли. На Odin штатный выход проверен под GDB:
  процесс завершился нормально.
- Повторный переход из Start доведён до работающего главного экрана Steam:
  меню открывается, выбор игры меняет карточку и фон. Odin оставлен в Steam.
  [Доказательства и оставшиеся проверки](docs/evidence/shell-teardown-20261029/README.md).

## 2026-10-29 — исправлен переход в Steam Gaming Mode

- Выбор Steam/Desktop теперь действительно завершает сеанс TrainerOS через
  SDDM; вызов logout другого рабочего окружения больше не считается успехом.
- При выходе удаляются переменные прежнего экрана, мешавшие запуску Steam.
- Исправление установлено на обе портативки; по 10 Linux проверок прошли.
  На Odin проверен главный экран Steam с сохранённым входом. Переход на Flip
  оставался непроверенным; отдельный сбой памяти затем исправлен проходом выше.
  [Доказательства и границы](docs/evidence/steam-session-20261029/README.md).

## 2026-10-29 — серверное тестовое пополнение Искр

- Ren и Mika начислено по 100 000 Искр для проверки торговли. Выдача проходит
  через операторскую команду с причиной, квитанцией и защитой от повторов;
  обычный клиент не может самостоятельно пополнять кошелёк.
- Новый источник виден в истории, не добавляет XP и не увеличивается Patreon.
  Исправлены подписи баланса и доступности поддержки в профиле.
- Обновлены backend и обе портативки; [152 серверных / 30 ARM account проверок](docs/evidence/test-funding-20261029/README.md)
  прошли. Полный обмен между игроками этим пополнением не подтверждается.
- По решению владельца личный Patreon пока оставлен непривязанным.

## 2026-10-29 — поддержка только через Patreon

- По решению владельца Ko-fi исключён из продукта и дальнейших планов.
  Удалён из активных требований и черновых API-контрактов; прежние записи
  об ожидании этой интеграции ниже больше не задают объём работ.
- Сохраняются Spark $3/×2 и Supernova $5/×3. Рабочий интерфейс уже содержит
  только Patreon; сервер и портативки для этой правки не переустанавливались.
- Генератор контрактов синхронизирован с уже существующими рецептами аватара
  V2/V3, чтобы повторная генерация их сохраняла. OpenAPI/JSON Schema и 36
  граничных примеров прошли в изолированном серверном контейнере.

## 2026-10-29 — Patreon: привязка и подтверждение поддержки

- Созданы утверждённые уровни Spark $3/×2 и Supernova $5/×3. В профиле —
  подключение через браузер, проверка членства, переход к Patreon и отключение
  с подтверждением. Отключение TrainerOS не отменяет платежи в Patreon.
- Сервер проверяет членство через API, хранит зашифрованные токены, обрабатывает
  webhook и периодическое обновление. Доплата за прежние награды сохраняет
  покупки и XP, повторная проверка не повторяет начисление.
- Возврат из браузера выдерживает одновременное обновление сессии TrainerOS;
  отмена и поздние ответы не заменяют текущий вход.
- Backend и обе портативки обновлены. Odin также получил pack 10 другого потока.
  Пройдены 141 серверная, 29 Accounts, 208 Social и 23 Apps/helper проверки;
  на Flip открыт реальный Patreon и проверены возврат/отмена, на обоих устройствах
  просмотрен экран поддержки. Настройки и защищённые таблицы базы сохранены.
- [Поставка и границы](docs/evidence/support-20261029/README.md): живая личная
  привязка, оплаченный цикл, перенос привязки и Ko-fi остаются открытыми.


## 2026-10-29 — эталон исходного лица и контраст на тёмной коже

- Восстановлена и принята владельцем исходная форма лица; прежняя правка
  переносицы revision 9 отменена. Эталон и проверка защищают голову от повторного
  вдавливания или сглаживания при работе над одеждой.
- Исправлено пересечение глазных слоёв при прищуре. Губы, брови и ресницы теперь
  темнеют по мере затемнения кожи, сохраняя оттенки и форму.
- Общий пакет обновлён до revision 10 с сохранением костюмов, мимики и SDK.
  Установлено на Odin и Flip. После освобождения Odin проверены гардероб,
  выдача через SDK и 21 кадр мимики; профиль и новая сборка сохранены.
  [Проверки и поставка](docs/evidence/avatar-face-reference-20261029/README.md).

## 2026-10-29 — профиль друга, приватность и интерфейс компании до 16

- Добавлен почти полноэкранный профиль с персонажем, уровнем, полкой,
  подтверждённой историей и явно опубликованным избранным. Баланс и покупки
  остаются личными; видимость проверяется сервером, включая просмотр себя со стороны.
- Из разговоров/лобби можно открыть профиль и вернуться обратно; действия
  используют существующие сообщения и приглашения. Большое лобби показывает
  участников в две колонки, игровой HUD — двух говорящих и счётчик с полным списком.
- Вход в аккаунт управляет браузером через Apps: foreground, автоматический
  возврат и восстановление остановившейся службы. На Odin/Flip выполнен реальный
  вход тестовыми аккаунтами; сессии сохранились после обновления и перезапуска.
- Backend и обе портативки обновлены с сохранением общего гардероба revision 9,
  настроек и защищённых данных. Backend 123, Accounts 26 + 1 Windows-only skip,
  Social 208, Apps 12, helper 11; визуальные сценарии прошли.
  [Доставка и точные условия приёмки](docs/evidence/friendprofile-20261028/README.md).
  Физические кнопки, 16 живых игроков и массовая речь остаются отдельной проверкой.

## 2026-10-29 — лицо и четыре костюма в общем гардеробе

- Принятая правка переносицы и согласованные глаза/мимика перенесены в pack revision 9.
- Добавлены цельный сарафан со складками, футболка с джинсовыми бриджами и два
  гоночных комплекта со шлемами. Стартовые вещи бесплатны для всех персонажей.
- Цельные вещи закрывают низ, перчатки входят в гоночные костюмы, снятие шлема
  возвращает выбранную причёску. Сеты, цвета и schema 3 совместимы.
- Установлено на Odin/Flip, гардероб и сохранность профилей/настроек проверены.
- В общем SDK исправлен обнаруженный прежний дефект GPU-деформаций тела в
  Godot Compatibility. Проверщик обновлён на устройствах; встроенные копии SDK
  в игровых пакетах требуют отдельной пересборки игр.
- Обновлён серверный валидатор. [Проверки и фактическая поставка](docs/evidence/avatar-collections-20261028/README.md).
  Полная игровая/физическая приёмка и назначение призовых вещей остаются отдельными.

## 2026-10-28 — авторская правка глубины переносицы

- Выровнена вся область между внутренними уголками глаз, включая боковые борозды,
  которые оставались после узкой центральной правки.
- Двенадцать вариантов глаз согласованы с новой поверхностью; перенос учитывает
  выражения, сохраняет силуэты и оставляет зазор между слоями.
- [Крупные планы до/после и проверка](docs/AVATAR_FACE_BRIDGE_20261028.md).
  Это авторская примерка: установленный пакет и профили не менялись.

## 2026-10-28 — примерка стартовой и гоночной одежды

- Четыре образа: цельный сарафан со складочками, футболка с джинсовыми бриджами
  и два комбинезона со шлемами, перчатками и ботинками; второй более женственный.
- Лиф сарафана непрерывно соединён с юбкой. Сохранён общий скелет; длинная одежда
  не наследует край базовых шорт, сглаживание ткани переносит и привязку к костям.
- [Авторские файлы и обзор](docs/AVATAR_STARTER_RACING_20261028.md).
  Бесплатная стартовая выдача и интеграция в установленный гардероб ещё впереди;
  текущие профили, устройства и принятые модели не изменены.

## 2026-10-28 — цельные карточки наград и вручение после игры

- Прохождение, мастерство и hardcore одной игры показываются вместе;
  страницы коллекции не разрезают её результаты.
- Несколько уровней объединяются в одну сцену. Подтверждается только показанная
  группа, а её содержимое не меняется при фоновом начислении.
- Трофей можно поставить на полку прямо из вручения; полученный слот открыть
  в гардеробе и вернуться к той же сцене. Автопоказ после выхода ждёт свободный
  интерфейс и отменяется при новом запуске или смене пользователя.
- [Проверки, поставка и оставшаяся приёмка](docs/evidence/prizeflow-20261028/README.md).

## 2026-10-28 — выдача призов, бесплатные слоты и полка трофеев

- Постоянные права за уровни, дополнительный слот полного образа на уровнях
  3, 6, 9… и восстановление уже достигнутых уровней без списания Искр.
- Подтверждённые RA-прохождения отделены от полного набора и hardcore;
  импорт старых трофеев не начисляет XP/Искры задним числом.
- Коллекция призов, пять выбранных трофеев в профиле и сгруппированное
  вручение с возможностью вернуться позже. Отсутствие модели не теряет право.
- [Проверки, поставка и открытые части](docs/evidence/prizes-20261028/README.md).
  Профиль друга, завершение сценария вручения и реальные модели остаются
  отдельными незавершёнными частями согласованного блока перед Patreon.

## 2026-10-28 — согласована система призов и витрина профиля

- Одежда за каждый новый уровень, дополнительный постоянный слот каждые три
  уровня, трофеи за прохождение и носимые награды отдельных игр.
- Согласованы сгруппированное торжественное вручение, пять выбранных экспонатов
  в профиле, полный Зал славы и профиль друга с возвратом к источнику.
- Обычное прохождение отделено от полного набора достижений; источники его
  подтверждения ещё предстоит определить. Patreon/Ko-fi — после этого блока.
- [Обсуждение и условия реализации](docs/PLAYER_PROFILE.md#согласованный-следующий-блок--награды-и-профиль-друга-28-октября).
  Код, призовые модели и установленные сборки этим изменением не обновлялись.

## 2026-10-28 — гардеробная с сеткой 3 × 3 и мгновенным сохранением

- Пользовательские сеты находятся над персонажем, категории — вертикально
  рядом с девятью видимыми ячейками. Карточки показывают отдельные рендеры вещей.
- Equip / Unequip и круги цветов под сеткой меняют активный сет сразу. Выделение
  другой карточки не перенаправляет палитру с надетой вещи.
- Добавлены короткое любование, поворот и приближение лица. Touch и контроллер
  используют одни действия; смена категории доступна через L2/R2.
- Офлайн-правки сохраняются локально, быстрые изменения объединяются,
  конфликт с другой консолью разрешается выбором версии. Старые слоты и цена
  100 Искр сохранены. Добавлены независимые цвета носков, обуви и головного убора.
- [Проверки и фактическая доставка](docs/evidence/wardrobe-redesign-20261028/README.md).

## 2026-10-28 — утверждённые лица и одежда в общем гардеробе

- Подключены десять вещей: два поло, шорты/юбка, два вида носков и обуви,
  кепка/козырёк. Головные уборы обратимо подгоняют все четыре причёски.
- Полный образ сохраняется через прежние профиль, платные слоты и SDK;
  старые образы совместимы. Выбор вещей работает с touch и контроллером.
- Пакет revision 7 сохраняет утверждённые лица, 14 выражений и 9 ртов.
  Игра получает только выбранные меши вместе с анимациями и мимикой.
- Backend: 109 тестов прошли, валидатор двух схем установлен без миграции базы.
- Одна сборка и пакет установлены на Odin/Flip; проверены гардероб, живой SDK
  и рендер выражений. Исходные профили/настройки сохранены, резервные копии оставлены.
  [Результаты, устройства и границы](docs/AVATAR_WARDROBE_20261028.md).

## 2026-10-28 — устранён унаследованный валик на гольфовых шортах

- Край базового нижнего слоя исключён из формы внешней ткани с помощью отдельной
  поверхности примерки. Сохранены объём, исходное тело и источник привязки к скелету.
- Добавлена проверка плавности контура и зазора экспортированной одежды;
  старый вариант с дефектом её не проходит. Правило закреплено для будущих моделей.
  [Примерка и границы проверки](docs/AVATAR_GOLF_20261028.md).

## 2026-10-28 — сохранённые полные образы и покупаемые слоты

- Добавлены постоянные слоты по **100 Искр** через общий магазин: отдельное подтверждение
  покупки, восстановление ответа, сохранение/переименование и защита от конфликта
  правок двух устройств. Слот хранит полный образ, включая причёску.
- Гардероб открывается из профиля и Home, показывает выбранный образ крупно;
  надевание использует прежнее сохранение аватара и обновление подписанных игр.
- Сервер: 108 тестов прошли. Backend развёрнут, сборка установлена на Odin/Flip;
  переходы гардероба проверены. Accounts 23, Interaction 57, выбранные Avatar/
  PlatformHost 4/4 и UI-сценарий прошли. Ожидание каталога не блокирует надевание
  уже сохранённого образа. Живую покупку и физические кнопки владелец проверит отдельно.
  [Текущее состояние](docs/PLAYER_PROFILE.md).

## 2026-10-28 — посадка гольфовой одежды, вторая примерка

- Низ шорт стал шире и прямее; верх юбки подогнан по талии и бёдрам спереди/сзади.
- Подняты проймы женского поло, перестроены воротники с цельным отворотом.
- Уменьшены кепка и козырёк; прижатие `crop`/`bob` хранится отдельно от оригиналов
  и обратимо при снятии. Это подготовленные модели и данные, не установленная
  функция гардероба. [Файлы, проверки и границы](docs/AVATAR_GOLF_20261028.md).

## 2026-10-28 — доплаты поддержки без повторного начисления

- Реализован серверный механизм ×1→×2→×3 с отдельной квитанцией каждой доплаты
  к исходной награде. Отмена/понижение сохраняют Искры и покупки; возобновление
  выдаёт только недостающую разницу. Новые награды учитывают действующее право.
- Сроки, владельцы, повторные/запоздавшие события и максимальный множитель
  нескольких провайдеров проверяются сервером. Ledger/баланс/audit/outbox атомарны.
- Профиль показывает отдельную доплату без «+0 XP», подтверждённый множитель и
  расчёт с вычетом уже выплаченного. 104 server / 107 native tests и UI прошли.
- Оболочка обновлена на Odin/Flip, запуск и экран поддержки проверены. Настройки,
  защищённые данные и установленный аватар сохранены; сборочные файлы на microSD.
- Backend со схемой 0009 развёрнут. Реальный Patreon/Ko-fi verifier, пользовательская
  активация, цены и живая выплата ещё открыты; публичного writer/mint API нет.
  [Механизм и границы](services/backend/progression.md), [профиль](docs/PLAYER_PROFILE.md).

## 2026-10-28 — два гольфовых комплекта для аватара

- Подготовлены отдельные поло с рукавами/без рукавов, шорты, юбка, две пары
  носков, два варианта обуви, кепка и козырёк в общей палитре.
- Сохранены отдельные GLB, сборки одежды и редактируемый Blender-исходник;
  юбка надевается поверх существующих шорт тела.
- Подгонка использует общий скелет; проверены структура экспорта и импорт Godot,
  подготовлены реальные ракурсы и примеры поз. [Примерка](docs/AVATAR_GOLF_20261028.md).
- Коллекция ещё не включена в системный гардероб и установленные игры.

## 2026-10-28 — расчёт Искр для поддержки ×2 и ×3

- По решению владельца выбраны два уровня поддержки. Профиль сравнивает текущий
  баланс, доплату за прошлые награды и возможный итог для каждого уровня.
- Расчёт делает Backend по всему проверенному журналу, включая награды за пределами
  последних 50 операций. Покупки уменьшают остаток, но не базу; XP не умножается.
- При обновлении, ошибке связи и незавершённой покупке прогноз скрывается.
  Есть обычные touch/controller вход, Refresh и возврат с сохранением фокуса.
- Backend обновлён, 98 серверных тестов прошли. Это preview без активации/оплаты
  и фактической выдачи доплат. Цены, подтверждение провайдера, upgrade/cancel/rejoin
  и журнал доплат ещё открыты. [Контракт](services/backend/progression.md),
  [проверки и поставка](docs/PLAYER_PROFILE.md).
- Оболочка обновлена на Odin/Flip; просмотр сравнения без входа, повторное
  открытие и возврат проверены. Настройки, данные и установленный аватар сохранены.
- Native Accounts/Interaction/Experience: 21/56/29 прошли; UI 1280×720/960×540,
  touch-вход, Refresh без выхода и возврат фокуса — 0 QML warnings.

## 2026-10-28 — глаза и яркие чиби-реакции

- Уменьшены радужки, добавлены настоящий прищур и кошачья улыбка с разными бровями.
- Добавлены закрытые дуги, зажмуривание `> <`, сердечки и карикатурный шок;
  зубы видны в открытых ртах. Всего 14 выражений и 9 форм рта.
- Рты увеличены на 15%. Брови следуют поверхности лба и сохраняются при замене
  глаз; усилен контраст с кожей с сохранением выбранного цвета волос.
- Все 14 ID глаз совместимы с общей системой эмоций. Старые рисованные
  `round`/`almond` пересобраны из отдельных компонентов; утверждённые исходники
  тела/одежды/волос сохранены. [Кадры и SDK-проверки](docs/AVATAR_CARTOON_20261028.md).
- Проверена отдельная сцена на Odin/Flip; системный пакет и события установленных
  игр в этом проходе не обновлялись. Результат подготовлен для просмотра владельцем.

## 2026-10-28 — игровые сцены профиля и первые покупки за Искры

- Добавлены Aurora, Dusk и Orbit: лес под северным сиянием, аркадная крыша у моря
  и космическая палуба. Предпросмотр показывает собственный 3D-аватар.
- Три новые сцены стоят по 250 Искр; Classic бесплатна. Перед покупкой доступны
  просмотр и подтверждение цены, затем применение приобретённого оформления.
- Backend одной транзакцией записывает трату, постоянное владение, квитанцию,
  аудит и событие. Повторы и конкурирующие покупки не списывают средства дважды
  и не уводят баланс в минус; XP сохраняется.
- Добавлены восстановление неизвестного результата по номеру операции,
  чтение коллекции на другом устройстве и офлайн-кэш выбранной сцены.
- Backend и оболочка установлены на Odin/Flip. Проверены три сцены с реальным
  3D-аватаром, светлая/тёмная темы, Refresh и возврат в Home; данные сохранены.
- [Проверки и пределы поставки](docs/PLAYER_PROFILE.md),
  [устройство покупки и открытый объём](services/backend/purchases.md).
  Живая покупка владельца, поддержка, игровые лицензии и торговля не объявляются готовыми.

## 2026-10-28 — эмоции, реакции и общие рты

- Добавлены нейтральное лицо, радость, грусть, недовольство, удивление,
  ехидство, тревога, усталость и смех; восемь форм рта доступны отдельно.
- Игра задаёт силу и плавность, вызывает короткую реакцию с возвратом
  к основной эмоции. Обновлены общий пакет, resolver, Godot SDK и пример;
  [документация для разработчиков](sdk/AVATAR_EXPRESSIONS.md).
- Проверены 14 вариантов глаз, смена/отзыв профиля, Qt-портрет и отдельная
  ARM64-сцена на Odin/Flip. Исправлено искажение глаз в Godot Compatibility.
  [Визуальные материалы и границы поставки](docs/AVATAR_EXPRESSIONS_20261028.md).
- В системной установке портативок остаётся revision 4. Озвучка, слоговые
  рты и автоматические реакции уже установленных игр в эту поставку не входят.

## 2026-10-28 — опыт, уровни и начисление Искр

- Добавлены серверная привязка RA, проверка достижений и однократное начисление
  опыта/Искр с сохранением на аккаунте; повтор и второе устройство не создают копию награды.
- Профиль и шапка показывают данные аккаунта, шкалу XP и историю последних наград.
  Подтверждённое начисление сопровождается короткой анимацией. Для обычного
  офлайн-запуска игры аккаунт по-прежнему не нужен.
- По поручению владельца выбран начальный баланс: 5-point достижение — 30 XP и
  15 Искр; первый переход уровня — 300 XP. Полный набор получает отдельную награду.
  [Точные формулы и ограничения](services/backend/progression.md).
- Исправлены возврат фокуса профиля, выбор человека после изменения Home-списка
  и переключение активного лобби при создании другого. Исправлена общая очередь
  хранилища токенов, вызывавшая плавающее падение при фоновой работе аккаунтов.
- Backend и оболочка установлены на Odin/Flip; профиль, экран наград и возврат
  проверены удалённо. Настройки и защищённые таблицы базы сохранены.
- Живое первое RA-начисление, поддержка, покупки и торговля не объявлены готовыми.
  [Фактическая приёмка](docs/PLAYER_PROFILE.md#начисление-опыта-и-искр--28-октября).

## 2026-10-28 — исправление преждевременного статуса профиля

- По замечанию владельца восстановлен общий функциональный объём: опыт,
  уровни, заработок/хранение Искр, поддержка и постоянные права ещё не реализованы.
  Оформление и перенос Online являются частичной поставкой, а не завершением профиля.
- Исправлена ошибочная трактовка «профиль перед экономикой», отозван переход к Home.
  [Сверка исходников и открытые условия](docs/PLAYER_PROFILE.md#функциональная-незавершённость--коррекция-28-октября).
  Изменены только записи состояния; экономика не добавлена, три сбоя проверок не закрыты.

## 2026-10-28 — общая Online и перенос личных экранов

- Social заменён на Online: Lobby / Bazaar / Crates / Chats. Чаты имеют
  компактный внутренний ряд Messages / Communities / Discover.
- Личные история, снимки и RA открываются поверх оболочки в профиле;
  в GameHub остаются игровые пространства/адаптер, в Apps — Apps / Browser / Files.
- Сохранённые старые адреса, уведомления, Home и настройки ведут в новые места.
  Возврат сохраняет выбранный разговор, черновик и карточку Crates; скрытые
  чаты не считаются прочитанными при просмотре каталога.
- Bazaar пока без игровых миров и торговли; Искры не получают выдуманный баланс.
  [Контракт, проверки и ограничения](docs/PLAYER_PROFILE.md#online-навигация-28-октября).
- Обновлены Odin/Flip с сохранением данных и индивидуальных настроек; сборочные
  файлы и откат находятся на microSD. Удалённая проверка не закрывает физическую
  приёмку; три расхождения общих Home/Lobby-тестов остаются открытыми.

## 2026-10-28 — аватар в играх и инструкция SDK

- Добавлены пошаговое [подключение персонажа](sdk/AVATAR_QUICKSTART.md) и готовая
  Godot-сцена с анонимным образом, обновлением внешности и действиями.
- Исправлен тёмный участок лица в Compatibility: SDK адаптирует vertex colors,
  сохраняя UV, кожу/скелет и корректирующие формы. Mobile не меняется.
- Настоящий PlatformHost и Pocket Golf проверили новые глаза, две палитры,
  сохранение рига до конца удара, применение нового образа и отзыв профиля.
  [Доказательства и ограничения](docs/AVATAR_IMPORT_20261027.md#godot-sdk-followup).
- Golf 0.1.24 с обновлённым SDK установлен на Odin/Flip. Проверены персонаж,
  портреты, подключение SDK и управляемое завершение; оболочка не заменялась.

## 2026-10-27 — утверждённые аватары в общем SDK и гардеробе

- Импортированы тело с головой 0.92 и исправлением шорт, отдельная майка,
  четыре принятые причёски и шесть характеров глаз в base/feminine вариантах.
  Вместе с round/almond в гардеробе доступны 14 пар; существующие образы сохранены.
- Пакет revision 4 загружается через прежний SDK и рецепт внешности. Серверный
  валидатор обновлён и установлен; отдельные авторские GLB/Blender сохранены.
- Установлено и визуально проверено на Odin/Flip, включая смену глаз в черновике,
  отмену, возврат в Home и реальную выдачу модели через SDK. Есть резервные копии.
- Пройдены 6 avatar, 14 platform и 23 backend теста, UI smoke. Godot и физическая
  приёмка не заявлены. [Отчёт и доказательства](docs/AVATAR_IMPORT_20261027.md).

## 2026-10-27 — 3D-профиль на Odin/Flip и сборки на microSD

- Доставлен 3D-персонаж в профиль и гардероб; на обеих портативках проверены
  изменение внешности в черновике, отмена и возврат в Home. Настройки и данные
  профилей/приключений/сессий сохранились, прежняя сборка доступна для отката.
- Сборка теперь требует Quick3D/AssetUtils/QuickTimeline. Пять native проверок
  аватара прошли; отсутствие обязательной зависимости корректно останавливает
  конфигурацию. [Доказательства и границы](docs/PLAYER_PROFILE.md#сборка-3d-профиля-27-октября).
- На Odin сборочное дерево, старые кэши доставки и контейнерное хранилище
  перенесены на microSD с проверкой копий. Внутренний раздел получил более
  20 ГиБ свободного места; игры, сохранения и рабочие профили не переносились.
  [Правило для дальнейшей разработки](docs/ARMADA_PLATFORM.md#build-storage--26-october-2026).
- Это заменяет ограничение первоначальной поставки с эмблемой ниже. Живой
  кошелёк Искр, общая Online и физическая приёмка этим изменением не завершены.

## 2026-10-26 — профиль A, расширенная шапка и Искры

- Профиль открывается отдельным окном почти на весь экран поверх интерфейса,
  с затемнением фона и свободной вертикальной компоновкой.
- Профиль использует действительные сессии и подтверждённые RA-награды;
  история, снимки и точное достижение открываются через существующие контроллеры
  с возвратом к профилю и исходному разделу. Редактор имени и гардероб сохранены.
- В шапке рядом с именем добавлены уровень и баланс. **Искры / Sparks** заменяют
  публичное название Coins; единый символ — золотая звезда в стеклянной монетке.
- При отсутствии серверных данных показаны «—», а не демонстрационные суммы.
  Экономика и Online этим изменением не завершены. [Границы и проверки](docs/PLAYER_PROFILE.md).
- Установлено на Odin/Flip с сохранением предыдущей сборки, настроек и данных;
  проверены окна и переходы. 55 interaction + 9 scoped experience проверок прошли.
  На портативках пока эмблема: Qt Quick3D отсутствует в текущем ARM64 builder.
## 2026-10-27 — отдельная исправленная основа персонажа

- Исправлено отсутствие отдельного файла актуального тела: оно сохранено
  как `trainer-body.glb` и `trainer-body.blend`, без майки, обуви и волос.
- Точно сохранены одобренные пропорции головы, правка дефекта шорт, полный
  меш тела, UV, веса, текстуры, корректирующие формы и восемь анимаций.
- Добавлены [прямая ссылка на основу](assets/avatar/approved/base-body/README.md),
  воспроизводимое извлечение и локальная проверка Blender. SDK не обновлён.

## 2026-10-27 — одобрена вторая версия чиби-глаз

- Добавлены шесть характеров глаз: хулиганские, наивные, ехидные, спокойные,
  сонные и решительные; у каждого есть более женственный вариант.
- После отклонения первой версии изучены игровые примеры; увеличены радужки,
  смягчены уголки и брови, переработаны ресницы. Владелец оценил результат положительно.
- Сохранены редактируемая сцена, отдельные компоненты, подготовленное лицо,
  визуальное сравнение и локальные проверки привязки к голове.
  [Одобренные файлы](assets/avatar/approved/2026-10-26/chibi-eyes/README.md).
  Импорт в SDK/систему оставлен на отдельный согласованный этап.

## 2026-10-26 — утверждены анимешные причёски

- Исправлены отмеченные просветы над ушами пересборкой боковых прядей;
  сохранены острые анимешные пучки и прежние одобренные пропорции/майка.
- Владелец принял результат. Сохранены редактируемый исходник, четыре
  отдельные причёски, общий GLB, визуальные и машинные проверки.
- [Одобренные файлы и границы](assets/avatar/approved/2026-10-26/anime-hair/README.md):
  локальные проверки экспорта и привязки в 8 клипах; интеграция в runtime
  и установка на устройства остаются отдельной работой.

## 2026-10-26 — утверждённые майка и пропорции персонажа

- Создана отдельная спортивная майка с тонкими лямками и исправленной
  привязкой под проймами; голова вместе со всеми причёсками уменьшена на 8%.
- По поручению владельца сохранены Blender-исходник, GLB-модели, сравнение
  и результаты локальных проверок. В модели сохранена локальная правка
  залома шорт; тело, одежда и причёски остаются раздельными объектами.
- [Утверждённые файлы](assets/avatar/approved/2026-10-26/README.md) ещё не заменяют
  runtime revision 3 и не поставлены на устройства. Проектирование новой
  линии волос не выдано за завершённую или принятую переделку причёсок.

## 2026-10-26 — выбран профиль A с уровнем, Coins и личной историей

- Вместо отдельных вкладок RA и игровой путь представлены последними наградами
  и событиями с переходами к полным экранам; сохранён просторный вариант A.
- В макет добавлены Mastery/уровень аккаунта и Coins, включая потенциальный
  баланс и доплату поддержки из #262. Нет данных — нет фиктивного нуля/бонуса;
  кеш явно обозначен. Числа, шкала и награды — демонстрационные.
- Семь локальных Qt-рендеров проверяют композицию и состояния; рабочие экранные
  переходы, Backend и устройства не изменены. [Сверка требований](docs/PLAYER_PROFILE.md).

## 2026-10-26 — варианты игрового профиля и общая Online

- Подготовлены отдельные QML-макеты карточки Trainer и сцены с персонажем,
  на существующей теме и общем 3D-аватаре, с демонстрационными данными.
- По решению владельца профиль получает My Story/снимки/RetroAchievements;
  Online заменяет Social и объединяет Лобби, Базар, каталог Crates и Чаты.
- Обновлена карта переходов; сначала профиль, затем перенос существующих
  маршрутов. Это проектирование, не новая установленная функциональность.
  [Контракт и воспроизводимые макеты](docs/PLAYER_PROFILE.md).

## 2026-10-26 — уточнены Economy v2 и Bazaar

- По #262–264 разделены Mastery и Coins, обновлены правила наград/контента и
  ретроактивной доплаты поддержки. Старые ограничения «только косметика» и
  «без доплаты за прошлые награды» явно заменены; Crates не создают Coins.
- Описан путь GameHub → Bazaar → явная установка → точная комната → возврат,
  существующие владельцы и зависимости от SDK, Lobby, Backend и единой 3D-игры.
- Обновлены карта готовности и покрытие issues. Изменения только в документации;
  runtime, серверные API и установленные сборки не изменялись.
  [Контракт и предлагаемый следующий блок](docs/BAZAAR.md).

## 2026-10-26 — оптимизации интерфейса доставлены на Odin 2 и Flip 2

- Объединены ускорение Home/Games и завершённые в другом направлении изменения
  3DS/Xbox; обе портативки работают на общей production-сборке `9310653d…`.
- Проверены запуск, вкладки Home/Games/GameHub/Apps и сохранение выбранной игры
  после возврата. Личные файлы, настройки, пакеты и записи библиотеки/истории
  сохранены; игр и новых сессий проверка не создавала. Резервные копии оставлены.
- Эта установка заменяет предыдущую отметку «только исходники и сборка»;
  глубокая/физическая приёмка остаётся на потом.
  [Квитанции и границы](docs/PERFORMANCE72.md#26-октября-2026--повторная-работа-при-навигации).

## 2026-10-26 — меньше повторной работы при переключении вкладок

- Games сохраняет карточки текущей раскладки при переходе на другую вкладку;
  коллекции больше не пересчитывают весь состав при каждом перемещении фокуса.
- Home повторно использует карточки достижений до изменения данных или аккаунта;
  поиск описаний достижений и выбор жанровых обложек требуют меньше работы.
- ARM64: series 31 и interaction 53 passed, UI-переходы Home ↔ Games прошли.
  В полном Experience остаются три ранее существовавших сбоя. Изменения пока
  в исходниках и проверенной сборке, без замены установленных оболочек.
  [Проверки и ограничения замеров](docs/PERFORMANCE72.md#26-октября-2026--повторная-работа-при-навигации).

## 2026-10-26 — уточнён следующий функциональный блок core

- Сверены issues и текущие исходники; предложено закончить browser file/prompt
  dialogs, сетевые подключения Files, выбор полей ScreenScraper и список проблемных
  игр в System health через существующие службы.
- По решению владельца глубокие/физические проверки и полировка идут после
  функционала; прежнее предложение повторить PC-игровую приёмку снято с ближайшего
  шага. [Объём и границы](docs/CURRENT_TASKS.md#coremain-функционал-перед-приёмкой--26-октября-2026).
  Это изменение плана core, без новых функций или обновления устройств.

## 2026-10-26 — Xbox System Link

- Добавлена интеграция System Link на 2–4 устройства: Lobby/Ready/Start,
  собственная Xbox на каждом устройстве и соединение через общий транспорт.
- Временный сетевой адрес не меняет личные ключи, HDD и обычные настройки.
  При обрыве можно продолжить управлять игрой и выйти штатно.
- Установлено на Flip/Odin (`7220e65b`, shell `207bc511…`). Production-сборка,
  native NIC и транспорт на 2–4 участника проверены; личные данные сохранены.
  [Механизм и состояние](docs/emulators/xemu.md).
- Расширение DS до четырёх остановлено по решению владельца; приоритет —
  платформы без реализованного мультиплеера. После доставки Xbox владелец
  попросил приостановить работу; следующие платформы не начинались.

## 2026-10-26 — группы 3DS и завершение комнаты через реле

- На Flip и Odin установлен запуск 2–4 игроков через Lobby и штатную комнату Azahar, без ручного
  ввода адресов. Каждый гость получает только свой канал и назначенное место.
- Выход гостя передаётся с квитанцией до закрытия транспорта: остальные участники
  больше не ждут переподключения уже завершённой комнаты.
- Проверены реальные native сетевые библиотеки, локальные защищённые каналы и
  интернет-реле, аварийный обрыв и повтор группы. Сохранены личные данные и
  остальные пакеты. Это не сертификация всех игр.
  [Результаты и границы](docs/evidence/azahar-groups-20261026/README.md).

## 2026-10-26 — возврат между разделами и проверка навигации

- GameHub корректно восстанавливает режим галереи и её контекст после переходов.
  Закрытие старого локального профиля Trainer больше не открывает лишнее меню Home.
- Сценарии Start, ScreenScraper, Recent, Games и Home+X приведены к текущему
  поведению. Полные core/interactions/hall прошли на Windows и ARM64 без ошибок.
- Сборка установлена на Odin/Flip; проверены профиль по аватару, Games ↔ GameHub,
  Start → Downloads → Back. Сохранения и прежняя история сохранены.
  [Receipts и ограничения проверки](docs/evidence/navigation-20261026/README.md).

## 2026-10-26 — единая сборка разных веток на обеих портативках

- Обновлены Odin 2 и Flip 2: текущий core вместе с SDK/Crates/multiplayer,
  первичной настройкой и интерфейсом Updates. Сохранены актуальные игры и runtime packages.
- Исправлено залипание CPU governor после Eco, сброс темы/World editing при
  редактировании библиотеки и null-падение пустой библиотеки.
- Проверены браузер, клавиатура, Settings/Start/Downloads, возврат аппаратных
  параметров после EOF/crash и managed запуск/выход Golf. Сохранения, настройки
  и прежняя история в проверенном наборе на месте; rollback сохранён.
- 37 suites прошли; core/interactions целиком остаются открытыми.
  [Доказательства, состав веток и точные границы](docs/evidence/combined-handheld-20261026/README.md).

## 2026-10-26 — применение performance-профиля во время игры

- В Game settings текущей игры Apply & save меняет питание, GPU clock и CPU
  governor без перезапуска. Reset возвращает системные настройки сразу; профиль
  сохраняется для дальнейших запусков. Совместимость Proton требует нового запуска.
- Запрос принадлежит фактической игре и Trainer, выполняется последовательно с
  завершением сессии. Отказ новых параметров возвращает последний рабочий режим;
  ошибка восстановления сохраняет журнал. Другая выбранная игра не меняет живую.
- Это заменяет next-launch-only ограничение предыдущей записи. [Контракт и
  проверки](docs/GAME_PERFORMANCE.md); Odin/Flip не подключались, приёмка
  действительных host-настроек остаётся открытой.

## 2026-10-26 — профили производительности игр и общий runtime-кеш

- Game settings получил компактные Performance / Compatibility, отдельное
  сохранение по Trainer/game и сброс к настройкам хоста. Режим питания,
  GPU clock и CPU governor доступны только по реальным возможностям provider.
- Профиль включается с запуском игры; обратное применение и журнал защищают
  возврат после ошибки/завершения. Сейчас редактирование действует со следующего
  запуска, включая вход через Home живой игры.
- Для Proton добавлены DXVK/WineD3D и диагностическое отключение Esync/Fsync.
  Runtime versions открывают официальный GE-Proton каталог; Downloads показывает
  загрузку, отмену и retry. SHA-256, архитектура, staging и неизменяемый кеш
  отделены от выбора версии и личного prefix каждой игры.
- [Реализация и ограничения](docs/GAME_PERFORMANCE.md). Подготовка без Odin/Flip;
  аппаратные режимы, Wine/FEX и первичная загрузка SteamRT не приняты.

## 2026-10-26 — оформление импорта и настройки PC-игр

- Импорт получил выбор локальной обложки и необязательное добавление в Steam.
- Из карточки игры и Home доступны компактные настройки запуска, компонентов,
  оформления и существующего контроллерного профиля. Native Linux не получает
  неработающих Wine-переключателей.
- Установленные версии Wine/Proton выбираются отдельно для каждой игры. При смене
  runtime подготавливается копия окружения с сохранением предыдущего; патчи EXE/MSI,
  Windows settings и Winetricks используют окружение выбранной игры.
- Steam-ярлык сохраняет стабильный ID, обращается к актуальной конфигурации через
  оболочку и ждёт завершения игры. Проверяются принадлежность записи, резервная
  копия shortcut-базы и состояние Steam; чужие ярлыки и игровые данные сохраняются.
- [Границы реализации и доказательств](packaging/pc/README.md#pc-game-settings--26-october-2026).
  Устройства не использовались. Загрузка новых runtime и реальная Linux/Armada/Steam
  приёмка остаются открытыми.

## 2026-10-26 — подготовка импорта и установки PC-игр

- В Games → PC разделены «Установить игру» и «Добавить готовую». Мастер использует
  компактные строки, выбор хранилища, игрового файла и рабочей папки.
- ZIP/7Z/RAR распаковываются через libarchive в общей службе Files с прогрессом
  и отменой в Downloads. Исходник сохраняется, выход за папку, ссылки,
  перезапись и превышение лимита распаковки отклоняются.
- Подготовлены EXE/MSI/Linux installer, отдельный prefix, отслеживание дочерних
  процессов, Apps Home/return и мышь с контроллера. Карточка создаётся только
  после подтверждения; незавершённый импорт можно восстановить или удалить.
- Портативки не подключались и не обновлялись по указанию владельца.
  [Границы исходников и открытые части](packaging/pc/README.md#pc-import-and-installer-preparation--26-october-2026),
  включая artwork/Steam и Armada-приёмку.
- Добавлен Home+X: переключение общей клавиатуры, сохранение черновика формы
  при скрытии, одиночный Home при отпускании. Для игр/приложений подготовлена
  отдельная поверхность той же клавиатуры и ввод в активное принадлежащее им
  окно X11/Xwayland. Это локальная подготовка, не физическая проверка на Armada.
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

## 2026-10-26 — отдельный Dreamcast Online

- Добавлен **Online (in-game)** в общий Lobby: подготовка DCNet, явный Start и ручной
  выбор комнаты в игре, без автоматического Rejoin.
- Собственные VMU/flash сохраняются между сессиями через backup/readback и проверку
  владельца/игры. Авария или конфликт оставляют копию для восстановления.
- Доступность определяется внутренним кодом диска, а не именем файла. GGPO/cabinet
  и параллельная поставка Crates сохранены.
- [Реализация, проверки и состояние доставки](docs/emulators/flycast-dcnet.md).
  Предложенный ранее путь принят владельцем; запуск не является доказательством матча.
- Доставлено на Flip/Odin: реализация `62e97022`, production `83cceb33…`, native `993dbf4d…`.
  Пройдены штатный Home/exit и повторное чтение собственных VMU; сохранность личного
  состояния подтверждена. [Результаты](docs/evidence/dcnet-20261026/README.md).

## 2026-10-26 — границы интеграции DCNet

- Исследован native Online Dreamcast на установленном Flycast 2.7; зафиксирован
  [предлагаемый путь из Lobby](docs/emulators/flycast-dcnet.md) с выбором комнаты
  внутри игры. Вопрос о таком пользовательском пути ещё открыт.
- На Flip/Odin проверена передача изолированного окружения внутри Flatpak;
  передача XDG-путей через внешние `--env` не прошла эту проверку.
- Это исследование и проверка окружения, не включение нового режима или матч.
  Рабочая оболочка, эмуляторы и личные настройки не заменялись.

## 2026-10-26 — native arcade cabinet link

- Добавлен отдельный режим двух arcade-кабинетов в общий Lobby, с собственным
  экраном у каждого игрока и автоматической подготовкой direct-соединения.
- Native Flycast определяет поддержку; GGPO и личные настройки/прогресс сохранены.
- Обрыв связи прекращает передачу, оставляет игру запущенной; автоматического
  Rejoin нет. [Контракт](docs/emulators/flycast-cabinet.md),
  [доставка и доказательства](docs/evidence/cabinet-link-20261026/README.md).
- Native Dreamcast game-server Online и более двух кабинетов остаются незавершёнными.
- Сохранена параллельная поставка Crates через объединение `b92e48a8`; новая
  production-оболочка включает оба изменения вместо замены свежей версии старой.
- Совмещённая `776bbb25` установлена на Flip/Odin; запущенные файлы и новый пакет
  совпадают, история/проверенные личные файлы/Crates сохранены. Другие 17 emulator
  packages не изменены, предыдущая оболочка оставлена для отката.

## 2026-10-26 — общий arcade NetPlay

- Naomi, Naomi 2 и Atomiswave подключены к существующему Flycast Dojo/Lobby:
  Nearby и Online через public relay, два игрока, явный Start и временный прогресс.
- ZIP/7z, parent/merged sets, BIOS и GD-ROM проверяются по полному native каталогу.
  Одинаковые распакованные ROM/BIOS соединяются независимо от упаковки архива.
- Helper/native проверки прошли; Dolphin Blue загрузился и начал общую GGPO-сессию
  на Flip/Odin. Cabinet link остаётся отдельным режимом. Пять нечитаемых собственных
  архивов отмечены в игровой таблице без удаления/замены файлов.
  [Контракт](docs/emulators/flycast.md#naomi--naomi-2--atomiswave--26-october-2026) и
  [доставка](docs/evidence/arcade-netplay-20261026/README.md).
- `f8b90298` установлен на обе портативки; shell/package сверены, история и
  проверенные личные файлы сохранены. Прежние версии оставлены для отката.

## 2026-10-26 — единая поставка оставшихся multiplayer-форматов

- CIA/ZCIA получили штатную установку Azahar, явную команду в свойствах,
  отмену и восстановление при сбое. В совместимости учитываются update/DLC.
- Dolphin добавляет native ELF/DOL, Wii NFS и списки дисков; PS2 — M3U/M3U8
  и сравнение фактического CHD payload. Составные наборы защищены от частичного
  переноса/удаления. Новых списков разрешённых названий нет.
- Объединена новая установленная SDK/Crates-ветка, чтобы сохранить параллельную
  работу. [Доказательства и состояние доставки](docs/MULTIPLAYER_CONTENT_FORMATS.md#единый-проход-оставшихся-форматов--26-октября-2026).
- Реализация `a21d9a50` установлена на Flip/Odin: production shell `45b97fc1…`,
  обновлённые Azahar/Dolphin/PS2 packages, native проверки и запуск оболочки прошли.
  История и проверенные личные файлы сохранены; прежние версии оставлены для отката.
## 26 октября 2026 — восстановление Crates после прерывания

Прерванные установки и удаления восстанавливаются при старте без сети.
Исправлены преждевременная замена ярлыка и ложная ошибка уже установленного
пакета; очередь/паузы сохраняются, Retry завершает оставшуюся очистку удаления.
Проверены возврат той же записи библиотеки и сохранение данных при переустановке.
Оболочка и helper доставлены на Odin/Flip, по 13 проверок установленного helper
с аварийным завершением прошли; пользовательские игры и история сохранены.
Физическая приёмка и отключение питания этой проверкой не подтверждаются.
[Подробности и доказательства](docs/evidence/crates-recovery-20261026/README.md).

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

## 2026-10-26 — доставка исправленного PS1 reader

- На Flip/Odin установлены новая оболочка и отдельный CBN/CBIN runtime;
  прежнее ядро остальных PS1-форматов сохранено.
- На обеих прошли native проверки чтения, хешей пакета и запуска оболочки.
  История и проверенные настройки не изменились, предыдущая сборка сохранена.
  [Доставка и границы](docs/MULTIPLAYER_CONTENT_FORMATS.md#cbncbin-исправленный-native-reader).

## 2026-10-25 — исправление reader CBN/CBIN для PS1

- Исправлены ошибки последнего блока, границ чтения и соседних файлов в native
  PCSX-ReARMed. Повреждённый сжатый образ больше не проходит как raw BIN.
- Подключён отдельный пакет для обычного запуска и NetPlay CBN/CBIN/M3U;
  остальные PS1-игры сохраняют прежнее ядро. Исходники, рецепт и проверки готовы;
  [доставка и ограничения](docs/MULTIPLAYER_CONTENT_FORMATS.md#cbncbin-исправленный-native-reader) учитываются отдельно.
- Для CIA/ZCIA найден штатный установщик Azahar и записана оставшаяся интеграция
  библиотечной карточки, updates/DLC и сохранности собственных данных.

## 2026-10-25 — доставка общего обновления мультиплеера

- На Flip/Odin установлены расширенные форматы и общий каталог, PSP native reader,
  Dolphin NetPlay/BBA bridge и обновлённый PS2 комплект с 56 LAN-играми.
- Новая ARM64-оболочка включает свежие изменения основной ветки: клавиатуру,
  браузер, загрузки и системные панели. Настройки устройств не заменялись старыми.
- Проверены native suites, запуск обеих оболочек, хеши пакетов, сохранность
  проверенных личных файлов и истории. Предыдущие binary/packages сохранены
  для отката. [Доставка и границы доказательств](docs/MULTIPLAYER_CONTENT_FORMATS.md#доставка-на-flip-и-odin--25-октября-2026).

## 2026-10-25 — форматы всех существующих сетевых семейств одним проходом

- Расширены идентификация и запуск PS1/PS2/PSP, Dreamcast, GameCube/Wii,
  DS/3DS; полная таблица и условия — в [общем реестре форматов](docs/MULTIPLAYER_CONTENT_FORMATS.md).
- Дорожки, дескрипторы, плейлисты и части образов сравниваются вместе;
  DS-архивы используют правильный личный SAV и защищённый возврат из сеанса.
- Собраны новые ARM64 PSP reader и Dolphin bridge с WAD-маркером совместимости.
  Пройдены профильные проверки и production-сборка Windows. Это исходники
  и пакеты: портативки не обновлялись. Отсутствующие сетевые механизмы,
  установочные пакеты 3DS и ограничения native readers сохранены явно.

## 2026-10-25 — обновление Lobby после изменения файлов игры

- Удаление, замена и восстановление зависимой дорожки/диска/BIOS, добавление
  PS1 SBI/SUB или конфликтующего дескриптора обновляют доступность без перезапуска.
- Устаревшие результаты фоновой проверки отбрасываются; неизменившиеся игры
  RetroArch не требуют повторного полного чтения при пересчёте каталога.
- Исправлено завершение игровой пати из-за временно пустого каталога.
  Реализовано в исходниках; портативки не обновлялись.
  [Подробности](docs/RETROARCH_MULTIPLAYER_PROFILES.md#dependency-aware-lobby-refresh--25-october-2026).

## 2026-10-25 — PS1 PBP/M3U/ISO в общем NetPlay

- Добавлены проверка состава дисков и подготовка существующего сетевого сеанса
  для PBP, M3U и ISO; ISO разрешён в обычной регистрации PS1.
- Изменение дорожки, позднего диска или дополнительных SBI/SUB данных мешает
  запуску по устаревшему приглашению. Временный сеанс начинает с первого диска.
- Личные карты, настройки и привязки эмулятора сохранены. Это исходники,
  не обновление портативок. [Границы](docs/emulators/pcsx-rearmed.md#pbp-m3u-and-iso-admission--25-october-2026).

## 2026-10-25 — архивы картриджей в мультиплеере

- ZIP/7z с одним GB/GBC/GBA/N64 ROM проходят общий сетевой допуск и подготовку
  запуска. Идентичность определяется распакованным картриджем.
- Убрано ограничение регистрации GBA-архивов; проверяется привязка сейвов владельца.
  Сетевой сеанс сохраняет внешнее имя контейнера и существующие правила возврата.
- Повреждённые, неоднозначные, зашифрованные и чрезмерно большие архивы отклоняются.
  Используется libarchive; исходные архивы не меняются. Это исходники и локальные
  проверки, не обновление устройств. [Подробности](docs/HANDHELD_MULTIPLAYER.md#zip7z-cartridges--25-october-2026).

## 2026-10-25 — PSP CSO/PBP в общем Ad Hoc

- Добавлено чтение PSP-идентичности из CSO/PBP через PPSSPP; PS1 EBOOT исключён.
- Запуск использует исходный файл, точное сравнение содержимого и прежний сетевой
  runtime. После установки helper список Lobby пересчитывается.
- Подготовлены ARM64-пакет и воспроизводимый рецепт. Проверены реальные читатели
  на синтетических образах и интеграция с запуском; устройства не обновлялись.
  [Границы форматов и доставка](docs/emulators/ppsspp.md#csopbp-multiplayer-identity--25-october-2026).

## 2026-10-25 — доступность совместимых игр в Lobby

- Убран неверный single-player фильтр для самостоятельных Link/wireless/LAN
  машин; shared-console NetPlay сохраняет отсев однозначно одиночных игр.
- Добавлены GC RVZ/WIA/GCZ/CISO в NetPlay, Wii CISO/GCM, WIA в библиотеке,
  DS SRL и 3DS `.3ds` в запуске. Native header и точное содержимое проверяются;
  SRL проходит ту же защиту сейвов, что NDS.
- GameCube BBA больше не ограничен отдельными регионами LAN-семейств.
  Общий Dolphin NetPlay не имеет списка разрешённых названий.
- [Аудит остальных семейств](docs/EMULATOR_MULTIPLAYER_MATRIX.md#аудит-доступности-игр-в-lobby--25-октября-2026)
  отделяет фильтры от ещё не подготовленных форматов/механизмов.
  Это исходники; занятые портативки не подключались и не обновлялись.
- Целевые проверки запуска, Lobby, сейвов и native ARM64 admission пройдены.
  Три сбоя полного LibraryTests в Settings/World editing сохранены отдельно.

## 2026-10-25 — готовые ARM64-пакеты Dolphin для GameCube LAN

- Собраны полный Dolphin с исправлением BBA и LAN-транспорт для ARM64/Fedora 44.
  Обычный NetPlay, Wii и передача контроллера остаются в той же сборке.
- Запуск Dolphin, чтение заголовка диска и зависимости проверены через QEMU;
  ARM64-транспорт прошёл 16 сценариев ICE/DTLS и локальных сокетов.
- Сохранён рецепт сборки на x86_64-сервере без портативок. Пакеты содержат
  лицензии, исходные патчи, архитектуру и контрольные суммы; смешивание архитектур
  и перезапись готового каталога отклоняются.
- Обновлённая оболочка TrainerOS для ARM64 и установка остаются следующим шагом.
  [Сборка и точные границы проверки](docs/emulators/dolphin.md#arm64-сборка-без-портативок).

## 2026-10-25 — отдельный GameCube LAN через BBA

- В исходниках добавлен отдельный LAN-режим рядом с обычным Dolphin NetPlay:
  две виртуальные GameCube, собственный экран и P1 у каждого участника.
- Готовый upstream TAP server связан с существующими Lobby и ICE/DTLS.
  Сеть подготавливается автоматически; игроки выбирают LAN в самой игре.
  Потеря связи сохраняет живую игру и не запускает её заново.
- Доступность определяется реальным disc ID и проверенным пакетом. Временные
  карты памяти отделены от личных сохранений; временный прогресс указан в выборе.
- Исправлен цикл чтения BBA после обрыва в закреплённом Dolphin; режим требует
  новой сборки с этой поправкой. Проверены Linux helper, упаковка, изменённый
  upstream TAP-класс, интерфейс и тесты оболочки. Это исходники, а не поставка на портативки
  или подтверждённый игровой матч. [Подробности](docs/emulators/dolphin.md).


## 2026-10-25 — Local Lobby без Fluxer и интернета

- В GameHub → Lobby добавлены Local-каталог и явный выбор типа при создании.
  Комнаты обнаруживаются в общей Wi-Fi/Ethernet-сети; IP вводить не нужно.
  Хозяин подтверждает запросы, затем используются обычные выбор игры, места,
  Ready и ручной Start. Просмотр другого каталога не меняет тип комнаты.
- Локальная личность и восстановление комнаты не зависят от аккаунта Fluxer.
  Возврат соединения не запускает игру; сохранения и выход остаются под общей
  защитой. Chat/voice/streaming и онлайн-доступ в Local не предлагаются.
- Используются уже связанные LAN-режимы эмуляторов; неподдерживаемые режимы
  скрыты. PS2 использует существующий helper без обращения к STUN.
  Общий PC LAN #251 этим изменением не объявлен готовым.
- Пройдены четыре профильных CTest-набора, 38 проверок Social/Lobby и Local
  QML-сценарий с виртуальным геймпадом/касаниями; QML warnings — 0.
- Изменения исходников; установки на Flip/Odin не было.
  [Проверки и технический контракт](docs/OFFLINE_LOBBY.md).

## 2026-10-25 — весь список PS2 LAN доступен для проб

- По запросу владельца снято ограничение на единственный профиль Battlefront II.
  Каталог охватывает все 56 названий исходного LAN-списка и 164 серийных кода
  изданий; распознавание по диску, с сохранением региональных ограничений списка.
- Предварительно проверенный CRC больше не требуется. Совпадение фактического
  образа, CRC и runtime у участников, защита настроек/карт и два места сохранены.
- Пройдены 6 новых проверок каталога, включая все 164 кода на синтетических ISO,
  и 24 существующие проверки PS2. Игровая совместимость отмечается отдельно.
- Изменение исходников; к занятым портативкам не подключались, пакет ещё не установлен.
  [Механизм и продолжение](docs/emulators/armsx2-lan.md).

## 2026-10-25 — подготовка и запуск PS2 LAN без частичного состояния

- Приватные настройки публикуются целиком после успешной подготовки. Ошибка
  копирования/проверки позволяет повторить попытку, не затрагивая личные файлы.
- Перед стартом проверяются запрос, соединение, runtime, каталог личных настроек
  и подготовленные INI. Устаревший или неполный сеанс не запускает эмулятор.
  Автоматического запуска или возвращения в игру не добавлено.
- 12 локальных проверок launcher, 7 конфигурации и 5 чтения дисков пройдены.
  Портативки заняты другим чатом: подключений и установки в этом проходе не было.
- В таблицу внесено подтверждение владельца: Battlefront II работает по LAN после
  настройки. Дефекты системной утилиты остаются открытыми, игра пока отложена.
  [Доказательства и границы](docs/emulators/armsx2-lan.md).

## 2026-10-25 — отдельная сенсорная раскладка клавиатуры

- Layout теперь выбирает Touch/PC; при отсутствии выбора включён Touch.
  Сенсорный режим имеет привычные четыре ряда, широкий пробел, 123/ABC,
  Shift и Return. Полная PC-клавиатура и настройки скрытых блоков сохранены.
- Ввод при отпускании позволяет перейти на соседнюю клавишу; удержание
  открывает акценты и Ё/Ъ. Удерживаемый пробел становится трекпадом.
  Shift/123 со скольжением вводят одну заглавную/цифру; Caps Lock выключается
  следующим Shift. Двойной пробел добавляет точку в обычном тексте;
  пароль, адрес и числовые поля исключены.
- Режим сохраняется для Trainer без потери текущего текста. Автокоррекция,
  предиктивные подсказки и набор целого слова свайпом ещё не реализованы.
  [Механизм и доказательства](docs/BROWSER71_IMPLEMENTATION.md#мобильный-ввод--25-октября-2026).
- Установлено и проверено на Odin/Flip. Сенсорный 50-шаговый Chromium-сценарий
  прошёл в светлой/тёмной темах; прежний PC-сценарий, профильные проверки
  и Settings/Downloads smoke проходят. Физическая оценка жестов остаётся открытой.

## 2026-10-25 — прямой ввод в браузере и удобство экранной клавиатуры

- Браузер получает текст сразу в активное поле, сохраняя выделение и обработчики
  сайта. Убрана прежняя замена всей строки по Apply; пароль не копируется в буфер
  клавиатуры. Tab/Enter передаются странице, Hide сохраняет уже введённое.
- Страница уменьшается над клавиатурой и остаётся доступной пальцем. Клавиши
  больше не забирают её фокус; смена контекста прекращает сеанс ввода.
- Общие поля получили курсор и выделение, Paste, touch Shift/символы/стрелки,
  однократный Shift, double-tap Caps Lock, удержание Delete и свайп по пробелу.
  Сохранены корпус, EN/RU и контроллерная навигация. По последнему решению
  владельца раскладка повторяет полноразмерную PC-клавиатуру: цифровой ряд,
  стандартные модификаторы, F-клавиши, навигация, стрелки и настоящий numpad
  с высоким Enter и широким 0. Ctrl-сочетания работают в формах и Chromium.
- Layout независимо отключает numpad, F-ряд, навигационный блок и системные
  клавиши. Оставшиеся клавиши используют свободное место; цифровой ряд
  сохраняется. Выбор запоминается для Trainer без потери текущего текста.
  Подключение клавиатуры к запущенным DOS/PC-играм ещё не выполнено.
- [Проверки и ограничения](docs/BROWSER71_IMPLEMENTATION.md#мобильный-ввод--25-октября-2026):
  настоящий Chromium, iframe/shadow DOM/contenteditable/пароль/textarea,
  профильные tests и Settings/Downloads smoke; физические жесты и все сайты
  не сертифицированы. Автокоррекция/предиктивный словарь не добавлены.
- Production-сборка установлена и проверена на Odin/Flip: ввод в страницу,
  настройки раскладки, сохранение текста при скрытии/возврате numpad;
  hash работающего процесса, целостность БД и отсутствие QML ошибок подтверждены.

## 2026-10-25 — медиа, Sound, автоматические коллекции и System health

- ScreenScraper пропускает уже заполненные выбранные данные до API/хеширования,
  скачивает видео по умолчанию и защищает ручные изменения при refresh/смене ID.
  У локальных превью есть задержка, отдельное включение звука и скруглённая маска.
- Start → Sound: реальные потоки с уровнем/mute, вкладка микрофонов с выбором
  основного входа и прежний выбор выхода. Запись и согласие на звонок не включаются.
- Автоматические коллекции: вложенные All/Any/None, preview, ручные исключения,
  сохранение по Trainer и совместимость с прежними правилами.
- System health: проверки существующих runtime/BIOS без запуска игры, Properties,
  офлайн-справка и локальный support TAR без личных данных.
- Установлено на Odin/Flip; проверены UI, базы, независимые беззвучные потоки,
  вход Odin, реальный preview коллекции и локальный архив. Вход гарнитуры Flip
  помечен недоступным. Физический звук и старый комплексный diagnostics smoke остаются открытыми.
- [Доказательства поставки и оставшийся объём](docs/CORE_POLISH_20261025.md).

## 2026-10-25 — очередь Downloads, папки назначения и виджет ScreenScraper

- Заменён отклонённый ниже вариант Downloads: компактная очередь слева,
  постоянные сведения/действия справа, прямые Pause/Cancel/Download first и drag.
  График и скорость используют реальные байты; описание Crates — его каталог.
- Browser и Crates управляют собственными очередями. Установщик Crates сохраняет
  частичный архив при паузе, проверяет Range/размер/хеш и защищает общий кеш блокировкой.
  Browser/Social сохраняют выбранную папку ещё до завершения и передают перенос
  Files с сохранением одноимённых файлов. Crates исключён из выбора папки.
- ScreenScraper перенесён из общего списка в информационный виджет: текущая игра
  и остаток слева, карточки выбора справа. Добавлены Aggressive/Cautious,
  подбор по сильному названию/псевдонимам на той же платформе и сохранение ручного
  выбора независимо от настроек медиа. Защита ROM/сейвов остаётся отдельной.
- [Проверки, устройства и остающиеся ограничения](docs/CONTROLS78_HOME_START.md#downloads-details-20261025).
  Полный #65 не закрыт: [оставшаяся работа](docs/SCREENSCRAPER.md).

## 2026-10-25 — компактная очередь Downloads и действия по выбранной задаче

> Этот дизайн отклонён владельцем и заменён записью выше; прежние проверки
> относятся именно к прежней сборке.

- Широкий список с тонкими разделителями, небольшими обложками и прогрессом;
  Light/Dark используют общую тему. Постоянный столбец крупных кнопок заменён
  компактным окном действий. B/крестик возвращают к очереди.
- Выбранная команда следует ID при перестановке; исчезновение задачи/команды
  возвращает к списку. Завершённая задача без команд не открывает пустую панель.
- Установлено на Flip/Odin; профильные unit/QML-проверки прошли, реальные списки
  просмотрены, базы и input helpers сохранены. Физическая приёмка остаётся открытой.
  Отдельный отказ общего ScreenScraper-теста на Xbox сохранён в
  [доказательствах поставки](docs/CONTROLS78_HOME_START.md#downloads-20261025).

## 2026-10-25 — обновление Armada на Flip/Odin и возвращение аудио Flip

- Обе портативки обновлены и перезагружены на `20261025.1ed5b2b` / Linux `7.2.6`.
  Предыдущие deployments закреплены; базы, настройки и TrainerOS сохранены.
- На Flip ADSP и встроенные выходы восстановились штатно после обновления.
  На обеих проверен беззвучный поток до аппаратного PCM. Flip — 20%, Odin — 0%;
  физическое прослушивание и гарнитура остаются непроверенными.
- На Odin освобождено место переносом старых резервных копий доставки на SD
  с проверкой содержимого; игры/сохранения не удалялись. После отказа обновлятора
  из-за места восстановлен прежний канал testing, повторная установка успешна.
- Официальное ядро заменило локальную сборку Iris. Прежние результаты видео/IDR
  остаются историческими; новая сборка в этом проходе не проверялась для Remote Play.
  [Доказательства и восстановление](docs/ARMADA_UPDATE_20261025.md).

## 2026-10-25 — выбор аудиовыхода из виджета громкости

- Компактный список системных выходов по нажатию значения Volume или `Y Audio
  output`. Сохранены ползунок, mute и возврат к выбранному виджету; неподключённый
  разъём недоступен для выбора. Общая DeviceService проверяет наличие устройства
  перед записью и фактический результат после неё.
- Пройдены `device`, `controls_dashboard`, `platform_qml_smoke`,
  `settings_qml_smoke` и production ARM64 build. Установлено на Odin/Flip.
  На Odin через UI проверено переключение default и уже работающего беззвучного
  потока туда/обратно; временный выход удалён. Физическое прослушивание и все
  игры не проверялись. [Доказательства и границы](docs/CONTROLS78_HOME_START.md#audio-20261025).
- На Flip при этой поставке отсутствовала ALSA-карта. Уточнение последующей
  диагностики: сжатая firmware ADSP присутствовала, но ранняя загрузка завершилась
  ошибкой. Автоматический `Dummy Output` исключён из выбора. Встроенный выход
  восстановился после отдельного [обновления Armada](docs/ARMADA_UPDATE_20261025.md).

## 2026-10-25 — устройства Bluetooth прямо из Start

- Bluetooth-виджет открывает компактный список через существующую службу
  Settings: поиск, Pair/Connect, PIN/код, Disconnect и Forget с подтверждением.
  Радио не выключается при открытии; Cancel доступен с контроллера и касанием.
- Wi-Fi и Bluetooth используют общую плоскую всплывашку. Закрытие и игровой Home
  отменяют операцию/клавиатуру; поздний ответ не подменяет новый список.
- Пройдены `device`, `settings_qml_smoke`, `platform_qml_smoke` и production ARM64
  build. Установлено на Odin/Flip; проверены реальные список/поиск на Odin и
  пустое состояние Flip. Физическое сопряжение и работа периферии остаются
  непроверенными. [Подробности](docs/CONTROLS78_HOME_START.md#bluetooth-20261025).

## 2026-10-25 — Start: оформление и надёжное редактирование виджетов

- Плоская панель с тонкими разделителями, лёгкими действиями и CRT-фоном Dark.
  Узкие старые виджеты показывают значок/значение, полное имя видно в строке фокуса.
  Wi-Fi, Bluetooth и Airplane занимают по 1×1; Downloads и Storage — по 4×4.
  Downloads показывает вертикальный список задач с состояниями и прогрессом.
- Страницы видны в Edit; касанием доступны Move, Place, Cancel, Size, Hide и Add.
  Перенос поддерживает обмен одинаковыми виджетами и соседнюю страницу; свайп
  перелистывает обычный экран. Отмена восстанавливает исходную страницу и соседей.
- Изменение размера сначала пробуется на месте. Перелистывание снимает режим
  регулировки, чтобы стрелки не изменяли другой виджет. Во время переноса закрыт
  вход в Add/системные действия; устаревшие и скрытые цели не активируются.
- Размеры 1×1/4×4 применяются один раз и к прежним раскладкам; скрытие и остальные
  размеры сохранены, старое расположение записывается в резерв. Существующий
  внешний текстовый виджет остаётся доступным при перестановке.
  Пройдены `controls_dashboard`, `platform_qml_smoke`, `settings_qml_smoke` и
  production ARM64 build. Установлено на Odin/Flip, просмотрены реальные экраны;
  на Odin проверена отмена переноса между страницами, на Flip — личные две страницы.
  [Доказательства и оставшаяся приёмка](docs/CONTROLS78_HOME_START.md#start-20261025).
  Физические кнопки/сенсор и оценка владельца остаются отдельной приёмкой.

## 2026-10-25 — калибровка, жесты и тёмная CRT-тема на портативках

- Калибровка шести осей с замером покоя/диапазона и живой схемой; профиль
  устройства применяется в оболочке и проверенном Linux RawPad-маршруте.
- Tools редактора: захват кнопки, клавиши/сочетания Ctrl/Alt/Shift, tap/hold/double,
  копирование раскладки другой игры текущего Trainer. У колец появились имена,
  подписи, значки, готовые наборы и безопасный preview.
- Единые Light/Dark по Trainer вместо общей настройки базы. Dark существенно
  затемнён по замечанию владельца: графитовый корпус, почти чёрная поверхность,
  статичная CRT-текстура только на фоне. Служебные значки получили светлый контраст.
- Windows/UCRT64: сборка, `storage`, `trainer_profiles`, `input_profiles`,
  `diagnostics`, `settings_qml_smoke` пройдены. На Linux/Odin: 25 overlay/helper
  и 17 mapping/watchdog тестов. Просмотрены светлые/тёмные QML-рендеры и
  реальные Settings на обеих портативках.
- ARM64 оболочка и helpers установлены на Odin/Flip с резервными копиями.
  Найденное при первой попытке несовместимое с Qt устройства имя свойства
  исправлено; прежняя оболочка была восстановлена, затем проверен изолированный
  запуск исправления и выполнена повторная поставка. Портативки не перезагружались.
- На Odin проверены сохранение игрового профиля через UI, обычный запуск Pong,
  Home/Continue/подтверждённый Exit и возврат InputPlumber в mode 0. Home вызван
  тестовым запросом существующего helper; это не физическое нажатие. Временная
  раскладка удалена. Физические стики/жесты, внешние контроллеры, PC gameplay и
  оформление владельцем остаются приёмкой; сон не проверялся.
- Эта поставка заменяет отметку «не установлено» предыдущего Settings-инкремента
  [3e5e51b](https://github.com/EriArk/TrainerOS/commit/3e5e51bda19d4e6ce55173cda9ddfbcb6852c4f6).
  Полные #77/#234/#250 остаются открытыми. [Подробности](docs/INPUT_PROFILES.md).
## 26 октября 2026 — имена и аватары общих таблиц

Добавлены серверные публичные карточки, синхронизация общего аватара оболочкой и карточки участников в Golf. Повторные обновления безопасны, смена владельца отменяет устаревшие ответы. [Контракт и ограничения](services/backend/profiles.md), [проверки](docs/evidence/backend-profiles-20261026/tests.txt).


## 2026-10-25 — Pocket Golf и групповой SDK подключены к серверным результатам

- Совмещены group records и host-owned Play API; Golf использует общий вход
  Fluxer и не получает credentials. Никакого второго логина или настройки сервера игроком.
- Оператор зарегистрировал неизменные правила/контент острова. Карточки всех
  участников дают общие рекорды/победы; локальные/ботовые партии вне зачёта.
- [Полная серверная цепочка на 2/4/5/8](docs/evidence/backend-golf-20261025/README.md)
  и casual fallback проверены. SDK/Golf пакеты подготовлены без портативок/push.
- Это peer-confirmed результаты, не серверный физический античит. Имя/аватар
  публичного профиля и более сильные критерии рейтингов/наград остаются открытыми.

## 2026-10-25 — серверные матчи и общие таблицы через SDK

- Одна цепочка: host-owned game grant → состав/Start → карточки участников →
  durable проверка → общие рекорды, победы и личная статистика. До 16 игроков,
  команды по 2/3 с общим счётом, включая неравные составы.
- Повторы не дублируют матч/победу; спор или операторская отмена убирают итог из
  таблиц без удаления источников. Правила/контент не меняются задним числом,
  равным значениям присваивается одинаковое место, страницы связаны revision.
- SDK не получает account/refresh/grant token. Disconnect/смена владельца
  прекращают callbacks; сервер проверяет отзыв account session на каждом запросе.
- Backend установлен; [57 тестов и сквозная приёмка](docs/evidence/backend-play-20261025/README.md),
  native build/SDK/Settings, публичные маршруты и isolated restore прошли.
- Trust этой версии — подтверждение участников, не physics anti-cheat.
  Реальные game rules/UI, серверная игровая проверка, рейтинг силы/турниры/
  экономика ещё не подключены. Включён только отдельный SDK demo ruleset.
  Портативки и GitHub publication не затронуты.

## 2026-10-25 — вход без ручного кода, host session и SDK identity

- Обычный вход возвращается из Fluxer на одноразовый loopback endpoint. Claim
  требует одновременно исходный verifier и browser-only handoff; пересланной
  ссылки/опроса сервера недостаточно. Backend установлен с миграцией 0004.
- Settings: вход, отмена ожидания и выход; общие действия для touch/controller.
  Host использует QtKeychain/systemd-creds, отдельный owner lock и запись pending
  перед одноразовым refresh. Потерянный ответ не приводит к replay старого ключа.
  Сохранены защита активной игры/операций и независимые Social/локальный Trainer.
- SDK `account.identity:1`, `account.get`, `context.account`: только состояние и
  Player UUID; смена аккаунта отзывает старые соединения. Токены играм не выдаются.
- [Проверки](docs/evidence/backend-native-return-20261025/README.md): 43 серверных,
  12 клиентских, 13 SDK passed/1 прежний skip; QML Settings без warnings, полная
  Linux-сборка, живой native OAuth/refresh/revoke и восстановление backup.
- Портативная поставка/физическая приёмка и целевое хранилище не проверялись.
  Scoped grants, push revocation, cleanup удаления Trainer и recovery остаются
  открытыми. Изменения сохранены в отдельной backend-ветке без GitHub push.

## 2026-10-25 — живая авторизация Fluxer на Backend

- Получен и защищённо установлен секрет приложения владельца, зарегистрирован
  callback, активирован OAuth; Compose сохраняет overlay при обычном обновлении.
- Исправлен отказ настоящего браузерного HTML POST: `same-origin` на странице
  подтверждения сохраняет Origin, прочие ответы остаются `no-referrer`.
  `null`/чужой Origin по-прежнему запрещены. 34 серверных теста прошли.
- [Живая приёмка](docs/evidence/backend-oauth-live-20261025/README.md): отмена,
  consent, повторный вход в тот же Player UUID, список сессий, refresh и отзыв.
  Временные Backend-сессии отозваны; Social session не затронута.
- Установлен `traineros-backend:oauth-live-20261025`, без новой миграции БД.
  SDK/native return без ручного кода, recovery и портативная приёмка остаются открытыми.

## 2026-10-25 — отдельное OAuth-приложение и HTTPS Backend

- Создано приложение **TrainerOS** в постоянном аккаунте владельца, отдельно от
  Lobby Directory. Получение client secret ожидает подтверждения паролем в Fluxer;
  callback/provider login пока не активированы.
- На сервере подключён отдельный HTTPS tunnel для `traineros-api.abysstail.art`,
  с публикацией `/v1/*` и `/health/live`. Readiness/OpenAPI не публикуются.
  [Семь проверок](docs/evidence/backend-oauth-setup-20261025/README.md) прошли;
  Lobby/Crates службы сохранили работу. Добавлены конфигурационные шаблоны и
  read-only `check-public.py`. Runtime image и схема БД не менялись.
- Уточнён принятый UX: обычный вход через Fluxer с возвратом в TrainerOS,
  без ручного кода как обязательного шага. Безопасный native return и SDK binding
  ещё не реализованы; текущий кодовый flow остаётся промежуточным.

## 2026-10-25 — аккаунты и сессии Backend через Fluxer

- Добавлен серверный [модуль Accounts](services/backend/accounts.md): постоянный
  UUID по Fluxer subject, OAuth code + PKCE S256, browser/state binding,
  ручное подтверждение кода с устройства и одноразовая выдача сессии оболочке.
- Реализованы список/отзыв собственных устройств, ротация access/refresh,
  отзыв сессии при повторе refresh, expiry/suspension и audit/outbox.
  Provider credentials не сохраняются в БД и не выдаются играм.
- Расширен draft-контракт LoginAttempt: `verification_code`; architecture-draft.3
  сохраняет остальные модули как проект. [Серверные проверки](docs/evidence/backend-accounts-20261025/README.md)
  отделены от live Fluxer, SDK и портативок.
- Код установлен с отключённым provider login. Для активации остаются отдельное
  OAuth-приложение TrainerOS в постоянном аккаунте владельца, HTTPS callback и
  реальная проверка consent/cancel/relogin. Lobby-приложение не изменялось.

## 2026-10-25 — общий серверный каркас Backend

- По указанию владельца сборка, PostgreSQL и дальнейшие runtime-проверки выполняются
  непосредственно на сервере; предыдущая граница «установка только в основном чате»
  для Backend снята. GitHub-публикации и проверки портативок не выполнялись.
- Добавлены [API состояния, миграции, транзакционные команды, очередь и события](services/backend/README.md),
  отдельная ограниченная роль БД, повторяемая контейнерная установка и резервное копирование.
- 17 проверок прошли на сервере с реальной PostgreSQL в изолированном контейнере.
  [Серверная приёмка](docs/evidence/backend-foundation-20261025/README.md) отделена
  от будущей приёмки авторизации, результатов, рейтингов и экономики.
- API/worker/БД установлены отдельно от Lobby; новые продуктовые capabilities
  пока не объявлены. Временные базы и окружение сборки убраны с рабочего каталога
  компьютера в корзину, исходники сохранены.

## 2026-10-25 — формальные контракты всей серверной системы

- [Architecture-draft.2](services/backend/contracts/README.md): OpenAPI, JSON Schema,
  логическая модель данных, события, предложенные SDK-методы и policy gates всех модулей.
- Определены one-shot login/refresh/reauth, ограничения evidence upload под SDK
  64 КиБ, независимые operator/provider credentials, permanent dedup и сохранение
  существующего рецепта аватара со всеми цветами/пресетами.
- Генерация воспроизводима; OpenAPI/JSON Schema validators, связи сущностей,
  покрытие владельцев и 36 граничных примеров прошли локально. Смысловая авторизация,
  БД/транзакции, провайдеры, сервер и игры этими проверками не подтверждаются.
- Runtime-код сервиса и текущий SDK не менялись; публикации/развёртывания нет.

## 2026-10-25 — общая серверная архитектура до реализации сценариев

- По уточнению владельца снято предложение начинать с рабочего сценария гольфа:
  сначала подготовлен [проект всей серверной системы](docs/TRAINEROS_BACKEND_PLAN_RU.md#architecture-v1).
- Раскрыты данные/инварианты, API/SDK, события и транзакции для аккаунтов,
  результатов, таблиц, соревнований/кланов, наград, кошелька, магазина и подписок.
- Добавлены границы operator/provider-доступа, приватность и удаление, миграции,
  backup/restore, отказоустойчивость и перечень оставшихся продуктовых решений.
- Изменены только документы. Реализация, нагрузочные/провайдерные проверки и
  развёртывание ещё не выполнены; игры, сервер, Lobby-бот и портативки не менялись.

## 2026-10-25 — подготовка общего Backend для игр и TrainerOS

- Подготовлен [проект серверного основания](docs/TRAINEROS_BACKEND_PLAN_RU.md#foundation-20261025):
  постоянный TrainerOS ID, общая обработка результатов, таблицы и связи с SDK.
- Определены правила повторной отправки, уровни проверки, спор/аннулирование,
  офлайн-события и независимые владельцы будущих наград/кошелька/инвентаря.
- Гольф предложен первым полным потребителем; рекорды отделены от статистики
  побед и будущего рейтинга. Тренировка и пользовательские повторы исключены
  по решению владельца. Правила зачёта и стек обозначены как проект реализации.
- Проверка этого прохода ограничена исходными контрактами, документами и diff.
  Runtime/API не реализованы, сервер и портативки не изменены, публикации нет.

## 2026-10-25 — лёгкие Settings и игровые профили ввода

- Настройки объединены в шесть разделов. Убраны объёмная рамка, caps и заливки
  каждой строки; добавлены отдельные схемы контроллера и кольцевого меню.
- Auto/manual Nintendo, Xbox, PlayStation, Steam и Generic меняют общие glyphs
  и семантические Confirm/Back. Сохраняются override, зона покоя, инверсия и сброс;
  после изменения требуется нейтральное положение контроллера.
- Для PC/native игр сохраняется профиль отдельного Trainer: клавиатура/мышь,
  стики, слой с модификатором и до четырёх колец. Touch и контроллер используют
  общий редактор. Применение — со следующего запуска игры.
- Linux X11/Xwayland helper получил mapping и независимое освобождение выхода
  при потере focus/Home/disconnect/EOF/timeout. Home зарезервирован; существующие
  защита сохранений и выход из сеанса сохранены.
- Windows/UCRT64: сборка, `input_profiles`, `diagnostics`, `settings_qml_smoke`;
  Python: 13 mapping/watchdog проверок и отдельный RawPad fixture. Просмотрены
  рендеры 960×540/1280×720. `Main.cpp` также компилируется без UI test define.
  Общий `core` не зелёный: два старых сценария (строки 63 и 276) дают те же
  отказы с исходным `ShellController` из `fe06fe4`; они не закрыты этим изменением.
- На устройства не установлено. Реальный X11/InputPlumber loop, физические
  кнопки/hotplug, sleep/recovery и оценка оформления владельцем остаются открытыми.
  Полные #77/#234/#250 не закрываются. [Подробности](docs/INPUT_PROFILES.md).

## 2026-10-25 — общий предел Lobby: 16 участников

- Хозяин, игроки и зрители вместе занимают не больше 16 мест в комнате.
  Семнадцатый участник не принимается через обычный вход или одобрение хозяина;
  принятый ранее участник может переподключиться к полной комнате.
- Обновлены проверки сетевого состояния, восстановления и каталога TrainerOS.
  Старый checkpoint сверх лимита остаётся на диске, состав не обрезается.
- Пройдены Windows/UCRT64 сборка и CTest `lobby`, 27 Python-проверок каталога.
- Это изменение исходников; новая оболочка и бот ещё не установлены.
  [Контракт и ограничения](docs/LOBBY.md).
## 2026-10-25 — подготовка группового SDK до 16 игроков

- Crates activity объявляет максимум 2–16 мест; SDK принимает состав от двух
  участников, включая хоста, и выдаёт отдельные каналы хост–клиент.
- Очереди и подтверждения независимы. Выход/смена состава/потеря связи закрывают
  текущий матч, сохраняя существующий lifecycle комнаты. Старые дуэли совместимы.
- Проверка 16 участников использует настоящие TLS helper-процессы с локальным
  заменителем provider signaling. Это не интернет-приёмка и не доставка на портативки.
- [Контракт SDK](sdk/NETWORK.md), [стык с Lobby](docs/SDK_GROUP_LOBBY_HANDOFF.md).
  Lobby UI остаётся отдельной работой владельца в другом чате.

## 2026-10-24 — обновление Crates без устаревшего протокола Lobby

- Работающий TrainerOS замечает внешнюю установку, обновление и удаление Crates
  по атомарным receipts. Изменения передаются существующим потребителям inventory,
  включая список игр Lobby и SDK-регистрацию.
- Исправляется воспроизведённый на обеих портативках `invalid_activity` при
  запуске обновлённого Golf 0.1.19. Протокол игры не откатывается и проверки
  совместимости не отключаются. ARM64 CratesTests: 18 passed.
- Исправленная оболочка установлена на Odin/Flip. Повторение прежнего отказа
  через живой SDK теперь успешно: `pocket-golf.6` зарегистрирован на обоих.
  Это проверка регистрации после обновления, а не новый игровой матч.

## 2026-10-24 — сетевой стандарт и BIOS на Odin/Flip

- Lobby использует единый сетевой runtime/core, даже если обычная игра привязана
  к другому эмулятору. Сборки, влияющие настройки и firmware проверяются строго.
- Устранён ложный Import для PS1 Metal Slug X на Odin: проверены Ready/Start,
  два игрока в уровне и выход в оболочку. Физические кнопки и разные сети не проверялись.
- Выровнены Neo Geo BIOS, недостающие FDS/PCE-CD BIOS и ARMSX2; старые файлы
  сохранены для отката. Патченный PPSSPP не заменялся, личные карты/INI сохранены.
- Все десять новых Crates-пакетов установлены на портативки; прежнее ожидание
  выхода из активной игры снято. Neo Geo CD picker и полный цикл новых карточек
  ещё открыты. [Подробности](docs/LOBBY_RUNTIME_ALIGNMENT.md).

## 2026-10-24 — публикация карточек в Crates

- Восемь аркад 0.1.2, Artillery 0.1.3 и Golf 0.1.16 опубликованы в каталоге
  revision 33. Карточки используют общий аватар; нативные игры запускаются из Lobby.
- Пройдены проверки двух разных образов через настоящий SDK, установщика
  десяти x86_64-пакетов и локальные ARM UI-проверки. Портрет отображён на Odin.
- Новые пакеты через Crates на портативках ещё не установлены: активная партия
  на Flip сохранена, у владельца запрошен штатный выход для обновления.
  [Границы доказательств](docs/SHARED_AVATAR_MINIMUM.md).

## 2026-10-24 — снимки аватара для карточек игроков

- Добавлены повторно используемые Qt-карточки и Godot-захват портрета 256px.
- Используются существующие avatar.subscribe/resolve и рецепт участника;
  устаревшие результаты блокируются после смены или отзыва личности.
- Сцена выгружается после снимка. Проверены настоящий Qt/Godot-рендер и
  протокольные сценарии Windows; установка игр на устройства ещё впереди.
  [Интеграция](sdk/qt/README.md).
- Пробный запуск нативной игры на Odin показал настоящий портрет; размер
  текста карточек теперь следует их размеру на экране.

## 2026-10-24 — проверка внешности соперника в Golf

- Golf 0.1.15 обновлён через Crates на Odin/Flip. Проверены запуск из Lobby,
  передача разных образов, правильное положение персонажа до удара на обеих
  сторонах, два встречных удара и выход с сохранением комнаты.
- Исправления видимости/позиции находятся в игре; общий пакет моделей прежний.
  Полный матч на устройствах, физические кнопки, разные сети и художественная
  оценка остаются открытыми. [Доказательства](docs/SHARED_AVATAR_MINIMUM.md).

## 2026-10-24 — оформление редактора персонажа

- Добавлены отдельная сцена предпросмотра с мягким фоном, карточки причёсок
  и глаз, видимые палитры пяти цветов и поворот персонажа стрелками/касанием.
- Выбранные варианты и фокус различаются; в компактном окне настройки
  прокручиваются вслед за контроллером, кнопки Save/Cancel остаются на месте.
- Разрешение 3D-предпросмотра учитывает масштаб интерфейса на новых Qt.
  Изменения остаются черновиком до Save; тело, лицо и пакет моделей сохранены.
- Проверки изоляции/сохранения внешности проходят на Windows и ARM.
  Компактный UI smoke проходит без ошибок QML. Редактор установлен на обеих
  портативках; на Flip проверены прямой выбор, палитры, поворот и Save.
  [Проверки интерфейса и устройств](docs/SHARED_AVATAR_MINIMUM.md).

## 2026-10-24 — запуск SDK-игр из Lobby

- Список мультиплеера строится по установленным декларациям; запуск клиента
  больше не нужен для появления игры в списке. Start использует обычный
  защищённый запуск TrainerOS, а SDK ждёт регистрации обоих клиентов.
- Проверен запуск двух процессов только после Start и новая сессия после
  завершения, с сохранением игры в списке. Старым пакетам нужна декларация.
- Исправлена передача управления при необязательном возврате из SDK-игры
  в Lobby: используется существующее безопасное сворачивание.
- На Odin/Flip проверены выбор установленного Golf при закрытой игре,
  Ready/Start, обмен ударами и возврат в ту же комнату. Разные сети не проверены.
- Godot-клиент отправляет hello сразу после TCP connect; контракт учитывает
  подготовку первого кадра, которая на Flip задерживала приветствие.
- Golf 0.1.13 обновлён через Crates на обеих консолях: холодный вход Flip с новым
  графическим кэшем, два встречных удара и возврат в комнату прошли. На Odin
  не отобразился персонаж соперника; этот визуальный дефект остаётся открытым.

## 2026-10-24 - Shared AbyssME Directory Rollout

- Deploy the existing shared service with independent limits: 32 TrainerOS
  listings and one AbyssME public room per account. Preserve meeting metadata,
  credentials, channel configuration and all 12 original database records.
- Keep matching source/SQLite rollback material. Pass 26 service tests on Windows
  and Linux, including a regression for merged v1 metadata leaking into v2 and
  changing its room identity. The deployed version did not contain that defect.
- Android/device and public-provider evidence is separate from service unit tests;
  no TrainerOS application or gameplay support is released by this change.
  [Rollout record](services/lobby-directory/ROLLOUT_20261024.md).

## 2026-10-24 — вход в редактор внешности

- В меню пользователя добавлен Appearance. Работает без аккаунта общения;
  использует существующий редактор персонажа и единое действие для сенсорного
  ввода и контроллера. Четыре направленные проверки на ARM проходят.
- Установлено на Odin/Flip; проверены вход, смена причёски и сохранение.
  Пакет revision 3 устраняет пересечение майки с грудью: сглаживание ограничено
  посадкой с зазором. Тело и лицо сохранены побайтно.

## 2026-10-24 — майка без физики ткани и интеграция веток

- Свободная майка следует костям торса; убраны ошибочные веса рук/бёдер и
  скопированные корректировки сгибов тела. Посадка спереди и сзади приближена
  к телу с небольшим зазором. Исходные данные тела и лица не изменены.
- Совмещены общий аватар, сетевые исправления, каталог AbyssME и групповой
  хост Remote Play. Windows/ARM сборки и 69 проверок Lobby проходят;
  три Linux-проверки управления групповыми дескрипторами проходят.
- Обновлены Odin и Flip с сохранением профилей/истории и резервными копиями.
  Установщик/OTA не включены. Живой цикл гольфа остаётся отдельной проверкой.

## 2026-10-24 — персонажи игроков в Pocket Golf

- Подключены общий GLB местного игрока и компактный рецепт внешности соперника.
  Принимающий SDK собирает модель из своего набора в фоновом потоке.
- Образы связаны с участниками допущенной сессии. Смена внешности ждёт окончания
  удара, выход соперника убирает только его образ. Физика мяча сохранена.
- Проверены два процесса с настоящими TLS helpers и повторная сессия.
  Портативки не обновлялись. [Подробности](docs/SHARED_AVATAR_MINIMUM.md).

## 2026-10-24 — общий персонаж и минимальный редактор внешности

- Профиль хранит причёску, форму глаз и цвета волос, глаз, кожи, майки и шорт.
  Сохранённая внешность доступна играм через `avatar.local`; черновик редактора
  остаётся локальным до Save.
- Добавлен Godot-клиент: внешний GLB загружается из общего кэша TrainerOS,
  обновляется по подписке и удаляется при отзыве профиля. Модели в игре не нужны.
- По разрешению владельца подготовленный пакет добавлен в репозиторий.
  Тело/лицо сохранены, одежда и причёски привязаны к общему скелету.
- Майка получила свободную посадку и высокую спинку. Проверены нативный
  редактор, сохранение/миграция профиля и загрузка/смена/отзыв аватара в Godot.
- Портативки не обновлялись. [Объём, проверки и незавершённые условия](docs/SHARED_AVATAR_MINIMUM.md)
  отделяют эту основу от художественной приёмки и запуска внутри гольфа.
## 2026-10-24 — PS2 LAN: изоляция, запуск и первый нативный сеанс

- Установлены на Flip/Odin привязка PS2 к явному Start в Lobby, точная
  ISO/CHD-идентификация и отдельная сеть ARMSX2 через существующий ICE/DTLS.
  Обрыв оставляет игру запущенной; автоматического возврата в игру нет.
- Исправлены неверное значение Ethernet backend, доступ GPU в изолированном
  запуске, вложенный путь настроек и ожидание старой сетевой библиотеки.
  Личные карты памяти сохранены; настройки сеанса записываются отдельно.
- Пройдены Linux-сборки, транспортные и Lobby/lifecycle-проверки. Battlefront II
  загрузилась на обеих портативках, нативный хост принял второго участника.
  Матч пока не пройден: Network Configuration Utility теряет ввод после смены
  ELF. Ошибка внесена в таблицу; следующий шаг — исправить этот переход.
  [Доказательства и границы](docs/emulators/armsx2-lan.md).

## 2026-10-24 — начало реализации PS2 LAN

- Добавлен режим PS2 в исходники общего транспорта: ограниченные локальные
  UDP-сокеты передают Local Link без изменения пакетов; отдельная проверка
  режима внутри защищённого допуска не смешивает PSP, PS2 и Remote Play.
- Подготовка временного ARMSX2 gamecfg сохраняет личные настройки и карты памяти.
  Пройдены локальная socket-проверка и пять проверок конфигурации.
- Это ещё не готовый запуск из Lobby: точные издания, изоляция listener,
  запуск/выход и доставка остаются открыты. Полный Linux helper не проверен;
  автоматическая проверка отклонила команду запуска Odin builder и загрузки
  CHD-зависимости. Установленные PSP/Remote Play пакеты не заменялись.
  [Запись обслуживания и следующий шаг](docs/emulators/armsx2-lan.md).

## 2026-10-24 — рекомендация первого пути PS2 LAN без VPN

- Изучены официальный WebUI XLink и существующие helper/LobbyConnection TrainerOS.
  У XLink есть управление login/private arena, но игровой трафик P2P и актуальная
  совместимость старого WebUI API не подтверждена. Это не готовое NAT-fallback реле.
- Рекомендовано повторно использовать unordered ICE/DTLS канал TrainerOS для DEV9
  Local Link; записаны недостающие endpoint/изоляция/launch/offline границы.
  Сетевой код и настройки устройств этим проходом не изменены.
- По решению владельца сейчас работать с LAN-списком без VPN; будущая общая
  VPN-страница с информационным блоком сохранена в R145.
  [Основания и следующий шаг](docs/PS2_NATIVE_MULTIPLAYER.md).

## 2026-10-24 — новые требования PS2 и AbyssME

- Прочитаны #257–259 и сверены комментарии. #259 закрепляет PS2 DEV9 LAN через
  общий P2P. По уточнению владельца изучены реальная реализация ARMSX2 и альтернативы,
  без преждевременного написания адаптеров. Серверный Online рассматривается отдельно.
- Статически проверены оба установленных AppImage: версии различаются, но исходники
  Local Link в указанных ими ревизиях одинаковы. Записаны формат UDP/L2, ограничения
  NAT/допуска и сравнение с PCAP/XLink, виртуальным Ethernet, независимым userspace
  DEV9 и Sockets/revival. Путь не выбран, настройки устройств не менялись.
  [Исследование](docs/PS2_NATIVE_MULTIPLAYER.md).
- В реестр добавлены #257 (тот же directory bot для AbyssME) и #258 (будущий
  Linux-порт и интеграция runtime), в готовность — R143/R144. Новые реализации
  этим проходом не созданы. [Требования](docs/REQUIREMENTS_COVERAGE_RU.md).

## 2026-10-24 — завершена доставка настроек соединения на Flip

- После перезагрузки владельцем Flip снова доступна. Установлены та же оболочка
  и пакет реле, что на Odin; сверены хеши PPSSPP и обоих помощников.
- Подтверждены живой запуск и экран Home в текущем сеансе KDE. Личные настройки
  и сохранения PSP не изменились, настройки загрузки сохранены. Индикатор батареи
  показывает 9% и зарядку; исправление ADSP для Odin здесь не понадобилось.
- Эта запись закрывает прежнюю незавершённую доставку на Flip ниже.
  [Подробности](docs/emulators/ppsspp.md#host-relay-and-pdp-threading--24-october-2026).

## 2026-10-24 — восстановление показаний батареи Odin

- Локализован прочерк индикатора: прошивка ADSP запрашивалась до появления rootfs,
  процессор оставался offline, драйвер не отдавал процент заряда.
- Повторный запуск ADSP восстановил реальные показания без перезагрузки;
  на экране подтверждены процент и зарядка. В существующую службу Armada добавлен
  однократный повтор после local-fs; работающие и crashed DSP он не перезапускает.
- Исправление установлено на Odin; три regression-теста и проверка systemd прошли.
  Следующая загрузка с новым правилом пока не подтверждена.
  [Диагностика, установка и откат](docs/POWER86.md#прочерк-батареи-odin--24-октября-2026).

## 2026-10-24 — настройки соединения и журнал игровых проверок

- На карточке игры Lobby появилась шестерёнка: стандартное реле по умолчанию,
  ручной выбор реле на портативке хоста для PSP; несовместимые варианты скрыты.
  Для RetroArch сохранён автоматический/региональный выбор. Смена сбрасывает Ready,
  автоматического переключения транспорта или запуска PSP нет.
- Исправлены совместный доступ потоков к буферу PDP в PPSSPP и ошибка адреса
  прослушивания upstream-реле. Пройдены сборки, транспортные и lifecycle-тесты,
  проверка меню контроллером/касанием. Ridge Racer загрузила совместную гонку
  через реле хоста; полный запуск этого пути через живой Fluxer-аккаунт отдельно
  не подтверждён.
- Добавлена [таблица проверенных игр](docs/MULTIPLAYER_TESTED_GAMES.md).
  Sonic записана с неисправным переходом в гонку; владелец остановил её дальнейший
  разбор. Прежняя запись о немедленном продолжении Sonic ниже больше не действует.
- PPSSPP обновлён на Flip/Odin, оболочка и пакет реле установлены на Odin.
  Установка оболочки/реле на Flip осталась незавершённой из-за потери доступности.
  [Подробности доставки](docs/emulators/ppsspp.md#host-relay-and-pdp-threading--24-october-2026).

## 2026-10-24 — PSP: реальные проверки пяти добавленных игр

- На Flip/Odin через существующее реле проверены Ridge Racer, Virtua Tennis,
  Killzone, Sonic Rivals 2 и Shin Budokai. Первые две, Killzone и Shin Budokai
  дошли до совместного геймплея; Tennis запустила второй матч без перезапуска.
- В Sonic воспроизведены три отказа при старте гонки. Два успешных запуска
  с подробным журналом указывают на зависимость от времени, но не закрывают дефект.
  Следующая работа остаётся в PSP; прежний немедленный переход к PS2 отменён.
- Личные настройки и сохранения обеих портативок не изменились. Новая сборка
  не выпускалась. [Подробные результаты](docs/emulators/ppsspp.md#five-game-paired-checks--24-october-2026).

## 2026-10-24 — PSP: обнаружение потери сети без закрытия TCP

- Соединение с сервером координации ограничивает ожидание неподтверждённых
  TCP-данных 15 секундами. В проверке с полной потерей пакетов обрыв обнаружен
  за 17,196 секунды с учётом служебного ping; краткий провал и тихое соединение
  с подтверждениями TCP не отключались.
- Новая сборка установлена на обе портативки. Сохранены личные настройки,
  сохранения, ручной повторный вход через игру и возможность отката.
- Текущий набор сетевых исправлений PSP завершён; далее выбрана реализация PS2
  LAN/Online по сохранённым спискам. [Подробности](docs/emulators/ppsspp.md#silent-coordination-loss--24-october-2026).

## 2026-10-24 — PSP: закрытое соединение с сервером координации

- Исправлено игнорирование закрытия TCP-соединения сервером и сохранение части
  старого пакета при следующем подключении. Временное отсутствие данных и полный
  буфер не считаются разрывом.
- Добавлена проверка реальными TCP-сокетами по коду PPSSPP; пройдены сборка,
  сетевые регрессии и проверки запуска мультиплеера TrainerOS. Обновление
  установлено на обе портативки с сохранением личных файлов и варианта отката.
- Автоматического входа в матч PSP не добавлено. [Подробности](docs/emulators/ppsspp.md#coordination-stream-recovery--24-october-2026).

## 2026-10-24 — списки PS2 LAN/Online и продолжение после PSP

- Сохранены исходные CSV владельца: 56 LAN- и 319 Online-позиций. Содержимое
  сверено с вложениями; автоматический runtime-допуск по ним не добавлялся.
- Зафиксированы 49 пересекающихся позиций с учётом пяти вариантов названий,
  отличия LAN от серверного Online и неподтверждённые классификации.
- После текущей PSP-работы выбран PS2 native DEV9/LAN/Online. Подготовка
  документации не означает поставку PS2-мультиплеера.
  [Разбор и точка продолжения](docs/PS2_NATIVE_MULTIPLAYER.md).

## 2026-10-24 — ещё пять PSP-игр на обеих портативках

- По запросу владельца скопированы с его сервера Ridge Racer, Virtua Tennis:
  World Tour, Killzone: Liberation, Sonic Rivals 2 и Dragon Ball Z: Shin Budokai.
- Одинаковые US-издания добавлены в PSP-библиотеку Flip/Odin с названиями,
  жанрами и числом игроков. Объём — 2,57 GiB на каждую; старый контент не удалялся.
- Проверены результат переноса, размеры файлов и библиотечные регистрации.
  Исправленная сборка PPSSPP и личные настройки не менялись.
  [Подборка и границы результата](docs/MULTIPLAYER_SELECTION_DELIVERY.md#дополнительный-набор-psp--24-октября-2026).

## 2026-10-23 — PSP восстанавливает relay после длительного отказа

- Убрано постоянное отключение relay после 15 секунд ошибок PPSSPP. Повторные
  попытки идут с паузами 1/5 секунд; зависшее ожидание сетевой операции ограничено
  15 секундами. Linux TCP timeout применяется только к сокетам relay.
- После отключения локального relay больше чем на минуту Tekken 6 снова нашёл
  соперника и загрузил бой без перезапуска эмуляторов. Вызов/подключение к матчу
  остаются ручными действиями самой игры.
- PPSSPP `b5acbf94…` и оболочка `dfd6e117…` установлены и запущены на Flip/Odin;
  hash сверены, ошибок QML нет. Сохранения и личные настройки не изменились.
- Пройдены проверки сетевых таймаутов, повторного подключения и пять ARM64-наборов.
  [Воспроизведение дефекта, сборка и границы результата](docs/emulators/ppsspp.md#long-outage-recovery--23-october-2026).

## 2026-10-23 — исправлен приём данных PSP через relay

- Обновлена закреплённая upstream-библиотека PPSSPP 1.20.4: обработка неполных
  TCP-пакетов, закрытого соединения и буферов PDP/PTP. Status/poll эмулятора
  учитывают уже принятые сообщения; новый сетевой протокол не создавался.
- Сетевая сессия больше не наследует одиночную паузу при потере фокуса/сворачивании.
  Настройки, MAC, управление и сохранения каждого устройства сохранены.
- Исправленный PPSSPP `6db5a5bc…` установлен на Flip/Odin; прежняя ветка оставлена
  для отката. Поиск Flatpak умеет выбирать активную ветку при наличии резервной.
- Tekken 6 завершил матч через локальный relay и вернулся в бой новым вызовом
  после перезапуска relay без перезапуска эмуляторов. Автоматический перезапуск
  PSP не добавлен: возвращение остаётся действием в самой игре.
- Пять ARM64-наборов проверок прошли; оболочка `b0fdbd39…` установлена и запущена
  на обеих портативках, hash совпал, QML errors — 0.
- [Воспроизведение дефектов, сборка, проверки и границы результата](docs/emulators/ppsspp.md).

## 2026-10-23 — ручной Rejoin для дополнительных платформ RetroArch

- Добавлены PicoDrive, Beetle PCE Fast/SuperGrafx и Stella. Допуск теперь также
  охватывает FDS, SG-1000, Master System, Sega CD и аркадные профили FBNeo через
  общую таблицу платформ/ядер; всего 20 совместимых пар с проверенными builds.
- Возврат остаётся явным действием **Rejoin game**. Чат, открытие лобби и возврат
  связи не запускают эмулятор; матч хозяина и защищённое завершение гостя сохранены.
- На четырёх дополнительных native-сценариях повторный P2 прошёл без перезапуска
  хозяина. Все 20 пар проверены интеграционным циклом; четыре ARM64-набора прошли.
- Сборка `c4232eb6…` установлена и запущена на обеих портативках, QML errors — 0.
- [Охват, ограничения и проверки](docs/LOBBY_LIVE_JOIN.md).

## 2026-10-23 — возврат в матч по кнопке

- По уточнению владельца удалён автоматический запуск rejoin. Восстановление
  интернета и вход в лобби оставляют игрока в чате; игра запускается после
  **Rejoin game**. Ранее доставленный автоматический цикл больше не используется.
- Сохранены продолжающийся матч хозяина и резерв прежнего контроллера.
  После нажатия кнопки собственная временная сессия закрывается штатно;
  ошибка завершения блокирует запуск новой игры.
- Ручной возврат добавлен для PS1/PCSX ReARMed и Neo Geo/FBNeo; native-повтор
  подтвердился на CTR US и Metal Slug 3 без перезапуска хозяина.
- Четыре ARM64-набора проверок пройдены; сборка `63bcf4b0…` установлена и запущена
  на Flip/Odin, QML errors — 0.
- [Контракт возврата](docs/LOBBY_LIVE_JOIN.md).

## 2026-10-23 — автоматический возврат в матч NetPlay

- После потери соединения гость возвращается автоматически, сохраняя прежний порт
  контроллера; игра хозяина продолжается без перезапуска. Реализовано для проверенных
  FCEUmm, Snes9x и Genesis Plus GX.
- Возврат ограничен тремя попытками и 180 секундами. Явный выход, смена игры/комнаты/
  аккаунта и ошибки безопасного завершения отменяют повторы.
- В лобби видно зарезервированное место и доступен ручной **Rejoin game**;
  ожидание автовозврата можно отменить. Разрешение новых игроков не требуется
  для возврата прежнего участника.
- Четыре ARM64-набора проверок пройдены; сборка `cb72c2b9…` установлена и запущена
  на Flip/Odin, ошибок QML в журналах нет.
- [Контракт, охват и проверки](docs/LOBBY_LIVE_JOIN.md).

## 2026-10-23 — восстановление Lobby без пересоздания

- Временная ошибка доставки больше не удаляет членство в комнате.
- Устранены зависания подготовки после потерянного подтверждения и быстрого
  возврата связи. Старые Ready не переносятся в следующий запуск.
- Выход из игровой пати, ошибка NetPlay и перезапуск гостя освобождают игровое
  состояние комнаты. Следующая игра использует тот же Lobby; сохранения и выход
  остаются под контролем обычного жизненного цикла игры.
  ARM64-проверки пройдены, обновление установлено на Flip/Odin.
  [Подробности](docs/LOBBY63_PREPARATION.md#восстановление-комнаты-после-сбоев--23-октября-2026).

## 2026-10-23 — восстановление подтверждения запуска мультиплеера

- Исправлено зависание Lobby в «запускается» при потере первого сообщения гостя
  об успешном старте или ошибке. Результат повторяется до ответа хозяина в пределах
  текущего запуска; новая комната и повторный старт эмулятора для этого не нужны.
- Отмена до подтверждения заменяет успех на отказ. Старый результат не переносится
  в следующую игру, а повтор прекращается при смене контекста или истечении срока.
  [Воспроизведение и проверки](docs/LOBBY63_PREPARATION.md#доставка-результата-запуска--23-октября-2026).

## 2026-10-23 — NetPlay: устойчивость выбора реле к разовому сбою

- Исправлен преждевременный отказ от региона при первом неудачном запросе каталога
  или TCP-подключении. Перед исключением выполняется один повтор с новым адресом
  из каталога. Успешные регионы не проверяются заново.
- Ручной выбор сохраняется; постоянный отказ ограничен двумя попытками. Отмена
  и новая сессия прекращают старый отложенный повтор.
  [Воспроизведение и проверки](docs/NETPLAY_RELAY_SELECTION.md#повтор-после-временного-сетевого-сбоя).

## 2026-10-23 — NetPlay: автоматический и ручной выбор реле

- Добавлен автоматический выбор региона по задержке и разбросу измерений всех игроков.
  Создатель комнаты может выбрать регион в GameHub → Lobby → Lobby options → Relay.
  Выбор сохраняется в комнате; его изменение сбрасывает готовность. Ручной регион
  не заменяется другим без решения хозяина.
- Снято требование одинаковых хэшей бинарников эмулятора/ядра между игроками.
  ARM/x86 сборки могут подключаться при совпадении игрового профиля, содержимого,
  BIOS и настроек. Проверки внутри эмуляторов и локальная целостность сохранены.
  Подбор пакетов для Steam Deck — после появления устройства.
- Исправлено сохранение устаревшего выбранного реле после выхода из игры.
  [Проверки, установленная сборка и откат](docs/NETPLAY_RELAY_SELECTION.md).

## 2026-10-23 — постоянная поставка Iris и сохранение Wi-Fi latency default

- На Flip/Odin загружен полный `7.2.6-traineros-iris1`: 214 исходных патчей Armada
  и два исправления Iris, исходные device features и все 27 DTB сохранены.
  Геометрия Flip и запрос IDR на обоих прошли свежие аппаратные проверки 180/180.
- На Flip проверены реальный bootc rollback на прежнее ядро и повторная установка.
  На Odin проверены reboot после кодирования и повторный probe; все 1200 сверенных
  личных файлов save/config сохранены без изменений.
  Источники, сборка, хэши, резервные копии и границы — [в записи](docs/ARMADA_IRIS_ENCODER.md).
  Это заменяет состояние «Iris не установлен» предыдущих записей, не закрывая Remote Play.
- Исправлена обнаруженная при перезагрузке неполнота первой Wi-Fi поставки:
  конфиг теперь загружается после Armada `99-valve-wifi-backend.conf`, а установщик
  проверяет итоговое значение NetworkManager. Явные настройки сетей сохранены.
  На Flip после перезагрузки подтверждено off без ручного повторного применения.

## 2026-10-23 — NetPlay: очередь соединения, linked rollback и кэш рендерера

- На Flip/Odin установлен общий RetroArch-мост с ограничением чтения по свободному
  месту очереди: временно медленный получатель больше не вызывает обрыв на 8 МиБ.
  Старый сбой воспроизведён в обоих направлениях; исправление передаёт 32 МиБ целиком.
- SameBoy/mGBA linked rollback теперь получают штатную адаптацию 0–6 кадров;
  netpacket/RFU и правила возврата личного сохранения остаются отдельными.
- Dolphin, Azahar и RMG сохраняют кэш рендерера между приглашениями, отдельно
  от временных настроек/карт. Два native запуска Dolphin на каждой портативке
  подтвердили сохранение кэша. Личные каталоги не импортировались в него.
- Проверены профили остальных подключённых NetPlay-семейств, совпадение core hashes,
  исправлены устаревшие ссылки и переносимые исходники. ARM64 suites прошли;
  полный перечень и два skipped RMG fixture — [в записи](docs/NETPLAY_PLATFORM_REPAIR_2026_10_23.md).
  Длительные матчи, конкретные фризы владельца и WAN остаются отдельной приёмкой.

## 2026-10-23 — NetPlay: профиль PS1 и задержки Wi-Fi

- На Flip/Odin установлена оболочка с корректным отключением threaded GPU
  в приватной сессии PS1 и штатной адаптацией задержки RetroArch 0–6 кадров.
  Старый PS1 профиль не смешивается с новым; личные карты/обычные настройки сохранены.
- Добавлен поддерживаемый NetworkManager default без Wi-Fi power save;
  явные настройки отдельных соединений имеют приоритет. На одном AP измерено
  снижение средней RTT Flip → Odin с 16,7 до 7,1 ms, без потерь в обеих выборках.
- Свежие ARM64 профильные тесты 60/60; парный диагностический запуск отдельно
  от обычного Lobby, физического управления и WAN. [Подробности](docs/NETPLAY_STABILITY_2026_10_23.md).
  Полное устранение сообщённых фризов не заявлено. Текущий Iris по-прежнему
  проваливает IDR на обоих устройствах и геометрию Flip; системное исправление не установлено.
## 2026-10-24 — офлайн-визард и подготовка managed installer/OTA

- По последнему решению владельца аккаунты не требуются для первого запуска.
  Accounts удалён; Social/ScreenScraper/RetroAchievements предлагают вход там,
  где он используется, и объясняют назначение. Старый незавершённый шаг
  продолжается без повторного создания Trainer; сохраняются PIN и библиотека.
- Подготовлены Armada/ОС-диск probe, KDE Setup, собственные версии/receipt и
  журналы ярлыков/системных файлов, repair, безопасное удаление и совместимый
  ручной rollback. Личные данные не переключаются вместе с executable.
- Managed Settings получают реальную installed identity; Apply проходит
  подтверждение и protected exit. Launcher удерживает runtime lease, ждёт
  потомков и отдельно отмечает первый кадр. Отмена/обычный выход не применяет
  оставленный запрос; автоматического отката нет.
- Задание загрузки сохраняется между запусками с обязательной повторной
  проверкой; добавлена очистка кэша. Локальный publisher готовит GitHub assets,
  публичный bootstrap и provenance; ничего автоматически не публикует.
- Локально прошли native build, 17 first-run и 19 updater QtTest checks,
  QML-пути до Home/подтверждения OTA, 2 целевых ScreenScraper checks,
  19 release + 29 channel + 22 installation Python checks. Два Linux lifecycle
  теста пропущены на Windows и не считаются доказательством работы на Armada.
- Сборка с `BUILD_TESTING=OFF` прошла; first-run/OTA smoke-опции отвергаются
  обычным CLI, тестовые маркеры отсутствуют в executable.
- Портативки не затрагивались. Public key/feed/Release, полный ARM64 payload,
  автоматическая подготовка отсутствующих host dependencies, bootstrap upgrade,
  миграция ручных установок и реальная аппаратная приёмка ещё открыты.
  [First run](docs/FIRST_RUN.md), [installer/OTA](docs/EARLY_BETA_INSTALLER_RU.md).

## 2026-10-24 — OTA consumer в Settings → System → Updates

- Добавлена страница установленной версии, Beta/Preview, ручной проверки,
  размера и прокручиваемых изменений. Канал и выбор фоновых проверок сохраняются.
- Асинхронный consumer использует существующий `channels.py`; Download выполняется
  отдельным действием, job управляется из Settings и общего Downloads. Выход со
  страницы сохраняет работу, пауза/повтор заново проверяют подписанный канал.
- Фоновая проверка настроенного источника не скачивает архив; доступность новой
  версии попадает в общий inbox. Crates открывается явно, OS updater не подменяется.
- Обычная сборка ещё без production bootstrap: `Development build`/unavailable,
  без сети и выдуманного установленного релиза. Apply/Rollback пока не предлагаются.
  [Реализация и оставшееся подключение](docs/EARLY_BETA_INSTALLER_RU.md).
- Пройдены 29 channel tests, 16 QtTest checks и QML smoke с виртуальным
  контроллером/касаниями; локальные кадры 960×540 и 1920×1080 просмотрены.
  Смена релиза между Check и Download требует повторного выбора, без загрузки
  другого пакета. UI fixture и реальный локальный HTTPS проверены отдельно.
- Сборка с `BUILD_TESTING=OFF` прошла; тестовый OTA-вход отклоняется обычным
  бинарником. Это локальная Windows-проверка, не ARM64 installation acceptance.
- Портативки, их установленная сборка и параллельный ремонт мультиплеера не менялись.

## 2026-10-24 — получение Software OTA из подписанных каналов GitHub

- По решению владельца пакеты/установщики размещаются в GitHub Releases,
  указатели Beta/Preview — также на GitHub. Сервер владельца не раздаёт обновления.
- Общий CLI installer/OTA получает и проверяет signed channel → release manifest
  → пакет. Проверка наличия не скачивает архив; подготовка требует отдельного
  действия и повторяет проверку. Просрочка, replay, подмена, несовместимость
  target/updater/data останавливают получение кандидата.
- Есть локальная команда издателя для подписания канала, журнал доверенных
  последовательностей, продолжение загрузки через общий механизм; пользовательские
  данные и активная установка не меняются. [Подробности](docs/EARLY_BETA_INSTALLER_RU.md).
- 28 channel + 19 release tests прошли, в том числе CLI через настоящий локальный
  HTTPS redirect. GitHub CDN/ARM64/портативки не проверялись; production key/feed,
  публичных артефактов, Settings/Downloads binding и активации пока нет.
- Все изменения локальны для этой функции. GitHub Actions не включался,
  портативки и параллельная работа над мультиплеером не затронуты.

## 2026-10-24 — обязательные аккаунты и подписанный Software-пакет

- По уточнению владельца Fluxer и ScreenScraper обязательны для завершения
  нового визарда; прежняя необязательность ниже заменена. Проверяются реальный
  connected/userId Fluxer и совпадение подтверждённого сервером имени ScreenScraper.
  Сохранённый пароль и progress marker не заменяют вход. RA остаётся optional.
- Wi-Fi открывается из Accounts. Незавершённый Ready перепроверяет аккаунты;
  завершённые установки сохраняют офлайн-работу. [Первый запуск](docs/FIRST_RUN.md).
- Локальная сборка, 16 тестов визарда и QML-путь до Home с SDL/pointer прошли;
  просмотрены экраны 960×540/1920×1080. ScreenScraper: 27 passed, 1 прежний fail
  по каталожному xbox; новая проверка авторизации прошла.
- Общий CLI installer/OTA собирает и проверяет подписанный Software-manifest,
  продолжает HTTPS-загрузку и готовит проверенный cache. 19 локальных тестов
  прошли с настоящим OpenSSL и файловыми операциями. Это подготовка кандидата,
  не установка/активация/rollback; [что реализовано и осталось](docs/EARLY_BETA_INSTALLER_RU.md).
- Портативки и их мультиплеер не менялись; реальных онлайн-входов и Armada-install
  в этом проходе нет. Production release key/feed не создавались и не публиковались.

## 2026-10-24 — аккаунты и настройки внутри первого запуска

- После Trainer добавлены необязательные Accounts и Comfort: существующие
  Fluxer/RA/ScreenScraper, экран/звук/медиа/коммуникация/nearby.
- Добавлено продолжение касанием без ложного зачёта физических кнопок;
  Back возвращает к исходной карточке. Незавершённые личные шаги после рестарта
  проходят обычный выбор/PIN; старые завершённые установки не сбрасываются.
- Секреты остаются в сервисах; закрытие форм очищает неподтверждённые черновики
  и останавливает проверку микрофона. [Подробности и проверки](docs/FIRST_RUN.md).
- Работа локальная, без подключения/обновления портативок. Установщик Armada,
  локализация и OTA остаются незавершёнными частями принятого объёма.
- Проверен QML-путь до Home с виртуальным контроллером и касаниями, кадры
  960×540/1920×1080; расширенный набор не полностью зелёный, точные ограничения
  перечислены вместе с результатами в документе первого запуска.

## 2026-10-22 — девять игр 0.1.1, пять новинок и реальные обновления Crates

- Опубликованы девять релизов для ARM64/x86_64 из Crates `037bdd5`.
  В Workshop добавлены Falling Blocks, Minesweeper Race, Chain Reaction,
  Brick Racing и Brick Tanks; обновлены скриншоты четырёх прежних игр.
- Подписанный каталог — ревизия 18, 15 проектов/33 записи сборок.
  Проверены подпись, размер/SHA256 всех 18 новых архивов и сохранность прежних 15 записей.
- На обоих устройствах проверен Update all четырёх игр с 0.1.0 на 0.1.1:
  данные/история сохранены, предыдущие объекты пакетов остались доступны.
  Пять новых игр установлены через обычный Download. На Odin дополнительно
  проверены Versions → 0.1.0 → Update → 0.1.1 для Pocket Artillery.
- ARM: 30 проверок аркад, 7 Artillery и 9 каталога прошли. Ограниченные запуски
  и Home → Exit проверены; физический ввод и интернет-матч остаются открытыми.
  [Полный объём](docs/CRATES77_CATALOGUE.md). Artillery использует новый
  `pocket-artillery.2`: обновиться должны оба игрока. Оболочка не заменялась.

## 2026-10-21 — три новые аркады и Crates/SDK на обеих портативках

- Pong, Snake Arena и Light Cycles 0.1.0 опубликованы для Linux x86_64/ARM64;
  подписанный каталог обновлён до ревизии 9 с сохранением прежних записей.
- Odin/Flip получили новую оболочку, Crates/SDK helpers и все пять авторских
  приложений через обычный Download. Проверены локальные игровые окна, Home/выход,
  Timer Start-виджет и Wi-Fi список. [Точная проверка](docs/CRATES77_CATALOGUE.md).
- Общий Home/Exit поддерживает нативные managed Crates-игры с произвольным именем
  бинарника. Исправлена ошибка QML-анимации Downloads, найденная при установке.
  Окно Downloads из Start больше не скрывается под панелью виджетов.
- Парный интернет, физический ввод и собственная кнопка возврата Timer остаются
  открытыми; системный Home → Minimize работает. Это экспериментальные приложения,
  не объявление релиза TrainerOS или полной совместимости.

## 2026-10-21 — сборки Crates для разных архитектур

- Серверный конфиг хранит варианты одной версии по `(id, version, architecture)`.
  Оболочка и worker выбирают свою архитектуру; новая чужая сборка не вытесняет
  доступную местную, а подтверждение experimental не обходит эту проверку.
- Publisher допускает добавление архитектуры, сохраняя неизменность прежних файлов.
  Серверный валидатор обновлён; Linux-регрессии и Windows production-сборка прошли.
- Session Timer и Pocket Artillery 0.1.0 собраны для Fedora 44 / Qt 6.11.2 ARM64;
  CTest обоих приложений прошёл под QEMU. [Подробности](docs/CRATES77_CATALOGUE.md).
  ARM-пакеты добавлены в существующие релизы 0.1.0 и подписанную ревизию 6.
- На x86_64 и эмулируемом ARM прошёл публичный цикл установки/запуска/удаления/
  переустановки с сохранением данных; Timer подключился к SDK и считал через виджет.
  Delta 4 → 6 — 8715 байт, unchanged — 109; прежние записи/релизные файлы сохранены.
  На портативки эта редакция не доставлена; аппаратная и интернет-приёмка открыты.

## 2026-10-21 — Session Timer и Pocket Artillery в Crates

- Опубликованы карточки и записи первых авторских пакетов Linux x86_64 в подписанном
  каталоге, ревизия 4. Workshop и тематические ящики используют реальные скриншоты.
  Прежние проекты/пакеты сохранены; просмотр не запускает установку.
- Publisher добавляет принятую карточку вместе с релизом; объединена поправка
  SDK discovery для установленного приложения. Пакеты остаются на GitHub Releases.
- Проверены публичный delta/unchanged и реальный Linux цикл Download → install →
  launch → remove/reinstall с сохранением данных; Timer подключился к настоящему
  SDK и считал время через Start-виджет. [Подробности](docs/CRATES77_CATALOGUE.md).
- Два сравнения Lobby используют явный JSON → QString для Qt 6.4.
  Новая редакция не установлена на устройства; ARM и физическая/интернет-приёмка открыты.

## 2026-10-21 — компактный Start и Wi-Fi popup

- Уменьшены панель, заголовок и обрамление виджетов; небольшие страницы занимают
  меньше высоты. Сохранены единая сетка, редактирование и внешние SDK-виджеты.
- Wi-Fi открывает список доступных сетей прямо в Start. Выбор сети, секретный
  пароль, Connect, поиск и возврат используют общий сетевой контроллер и клавиатуру.
  Тот же путь подключён к игровому Home → Start.
- Общая экранная клавиатура вписывается в доступную ширину: при масштабировании
  оболочки цифровые клавиши больше не должны уходить за правую границу.
- Пройдены целевые проверки Device/Controls и настоящего QML, просмотр кадров,
  сборка с `BUILD_TESTING=OFF` и обычный startup probe без smoke-флагов.
- [Проверки и границы](docs/CONTROLS78_HOME_START.md#start-wifi-20261021) отделяют
  локальный тестовый сетевой сервис от реального подключения. На портативки
  эта редакция не устанавливалась; полный #233 и остальные сценарии открыты.

## 2026-10-21 — SDK discovery из установленных Crates-приложений

- Путь к SDK оболочки сохраняется при настройке приватных XDG-каталогов пакета.
  Добавлена проверка реального запуска, включая явно заданный endpoint.
- Установщик и publisher поддерживают релизы `EriArk/crates` с прежними проверками
  источника, хеша и подписи. Чужие репозитории и произвольные URL не допускаются.
- Проверено в изолированном Linux-контейнере; публичный каталог и устройства
  этим изменением не обновлялись. [Упаковка](packaging/crates/README.md).

## 2026-10-21 — SDK activity и двухсторонний канал через Lobby

- Запущенное внешнее приложение можно выбрать в существующем GameHub Lobby.
  Совместимость app/protocol, подготовка, Ready и явный Start используют обычный
  runtime; каталог эмуляторов и приложения не перезаписывают друг друга.
- Два допущенных участника получают reliable ordered records через существующий
  защищённый helper. Есть send/consume/ack, ограничение очереди, отзыв при обрыве
  и повторная сессия в той же комнате. Новая криптография/сервис комнат не добавлялись.
- Опубликованы [контракт, пример и установка helper](sdk/NETWORK.md). Пример
  обменивается сообщениями; готовая игра этим не объявляется.
- Пройдены [локальные процессные проверки](docs/PLATFORM_SDK.md), SDK/Lobby и
  целевые Social regressions, QML и startup сборки с `BUILD_TESTING=OFF`.
  TLS был настоящим, provider signaling — тестовым.
  Полные #238/#239, реальные accounts/internet/NAT и аппаратная приёмка открыты;
  портативки не подключались и новая версия на них не установлена.

## 2026-10-21 — локальный Platform SDK и внешний Start widget

- Добавлен необязательный JSON API из отдельной программы: discovery, согласование
  версии/capabilities, реальный контекст и подписки. Язык/движок не предписаны;
  учётная запись и публикация в Crates не нужны для локальной разработки.
- Реализован полный первый UI-путь: регистрация → Start/Edit/Add → нажатие →
  callback → обновление виджета → удаление при завершении процесса. Оболочка
  владеет отображением, раскладкой и управлением; внешний код внутри неё не исполняется.
- Смена профиля отзывает подключения; устаревший контекст отклоняется. Добавлены
  [wire contract и авторский пример](sdk/README.md), проверки сокетов, отдельного
  процесса и реального QML. [Свидетельства и ограничения](docs/PLATFORM_SDK.md).
- Обновлены структура/готовность; core proposals Crates сохранены как функции
  консоли. Сетевой, медийный, файловый SDK и остальные слоты остаются открытыми.
  Это исходники/локальная проверка, без новой установки на портативки.

## 2026-10-21 — завершение пяти пробелов структурной карты

- Добавлены F09–F12: публикация/отзыв Crates, отзыв/рейтинг, внешние роли SDK и
  восстановление при сне, перезапуске, потере сети, переносе профиля и обновлении.
- [Готовность](docs/FEATURE_READINESS.md) расширена с 90 до 139 строк с постоянными
  ID; отдельно видны account, результаты, wallet, cosmetics, subscription,
  соревнования, SDK capabilities и унаследованные требования.
- [Полный индекс](docs/REQUIREMENTS_COVERAGE_RU.md) связывает 253 issue с R/S/F;
  superseded UX и состояние GitHub отделены от реальной готовности. Глобальных
  планов или очереди не добавлено.
- Исправлены устаревшие review gate и описание ещё «не существующего» Crates
  каталога; выделены существующий publisher и незавершённый путь стороннего автора.
- Только документация: проверены ссылки/полнота/связи, без runtime изменений,
  новой сборки, подключения портативок или закрытия issues.

## 2026-10-21 — сквозные цепочки и влияние изменений

- В [структурную карту](docs/STRUCTURE_MAP_RU.md#flows) добавлены F01–F08:
  установка/запуск, завершение, адаптер/save, Lobby, результаты/награды,
  подписки/косметика, обновление/удаление и смена игрока.
- Каждая цепочка отделяет существующие точки подключения от целевых контрактов
  и оставшейся проверки; обратная таблица связывает 15 владельцев со сценариями.
- По текущему коду уточнена роль Downloads: представление и маршрутизация команд,
  с очередями у исполнителей. Новый общий планировщик не требуется.
- Уточнён незакрытый recovery между активацией пакета и регистрацией карточки.
  Изменения только в документации, без новой сборки или подключения устройств.

## 2026-10-21 — карта структуры и связей TrainerOS

- Создана [единая карта структуры](docs/STRUCTURE_MAP_RU.md): владельцы общих
  функций консоли, контракты между ними и роли игр, программ, адаптеров и дополнений.
- Добавлены входы/выходы, правила завершения/отказа, независимость состояний,
  связь с исходниками и явные открытые вопросы. Монетизация, Crates и внешние
  сервисы включены в ту же структуру.
- Все 90 строк [готовности](docs/FEATURE_READINESS.md) привязаны к владельцам
  и зависимостям без изменения статусов. Обновлены правила сопровождения карт.
  Изменения только в документации; глобальная очередь не вводится.

## 2026-10-21 — готовность функций вместо глобальных планов

- По решению владельца сняты глобальная очередь, этапы и категория «отложено».
  Требования, незавершённые задачи и условия проверки сохранены.
- Создана [карта с галочками](docs/FEATURE_READINESS.md): сделано, недоделано,
  не сделано, не проверено; у каждой строки есть подтверждение или остаток.
  Готовые части отделены от незавершённых продолжений.
- Обновлены правила работы и точки входа; ROADMAP оставлен указателем, а не планом.
  Это сверка документации, без изменения кода, поставок и новых проверок устройств.

## 2026-10-21 — импорт PC-папки, общий File Picker и состав библиотек

- Добавлен первый путь Games → PC: копирование готовой папки общим Files job,
  проверка типа executable, явное подтверждение и обычная игровая карточка.
  Лаунчер сохраняет жизнь дочерних процессов; Home распознаёт управляемое
  PC-окно по текущему дереву процессов. [Механизм и незавершённые части](packaging/pc/README.md).
- Общий File Picker стал мини-файловым менеджером: места/накопители, путь,
  список/значки, непрерывная прокрутка и отдельный выбор. Используется для
  PC, вложений, библиотеки и Lobby. Поставку и границы проверки см. в PROJECT_STATUS.
- Восстановлена незавершённая работа после сбоя чата. Меню Home просмотрено на
  обеих портативках, Continue/Exit завершены на Odin. Flip потерял сеть во время
  проверки. После перезагрузки владельцем связь восстановилась; штатный Exit
  на Flip не отмечен выполненным.
- Личный файл коллекций сохраняет скрытие прежних серий при редактировании
  жанровых коллекций. ARM SeriesTests пройдены, production-сборка установлена
  на обеих портативках. Временное PC-приложение удалено с обеих, базы/история целы.
- Уточнён [состав библиотек](docs/MULTIPLAYER_SELECTION_DELIVERY.md): согласованная
  подборка плюс только совпадающие старые игры, одинаковые жанровые коллекции,
  оба личных комплекта Sacred. Копирование завершено на обеих: 359 копий / 357
  карточек, 12 жанров; Sacred — 24 файла / 20,27 GiB установщиков отдельно.
  Прежние ошибки установщиков не считаются устранёнными совпадением копий.
- По новому решению владельца Xbox 360/PS3 исключены: активная подборка теперь
  содержит 314 игр, 24 семейства и 178,80 GiB на устройство. Другие платформы
  оставлены без дополнительного ограничения размера. На обеих удалены полные
  и частичные копии исключённой очереди; исходники и личные сейвы сохранены.
- Владелец отменил длительное полное хеширование SD после подтверждения всех
  482 файлов по наличию/размерам. Оно остановлено на обеих; полная SHA-сверка
  скопированной подборки не заявляется. Завершённая сверка старых игр сохранена.
- Созданы 12 тематических обложек жанров встроенным image_gen. Личные коллекции
  сохраняют свою локальную обложку при редактировании; круглые карточки теперь
  корректно кадрируют разные пропорции изображений и показывают значок при ошибке.
  [Изображения и промпты](assets/genres/README.md). Состав и история игр не меняются
  от выбора обложки. Временные файлы переноса Sacred удалены после проверки копий.
  ARM SeriesTests и production build пройдены; `67a6832d…` установлена на обеих,
  все 12 обложек просмотрены на каждой, ошибки QML при запуске — 0.

## 2026-10-20 — устойчивый Game Picker, перенос подборки и PC-подготовка

- Убран сброс списка при Lobby/catalogue refresh: видимая игра, положение и фокус
  сохраняются по ID. Игра представлена одной строкой; выбор режима — в компактном
  окне. Выбранные варианты закреплены сверху, отмена не меняет комнату.
- Установлено на Odin/Flip, просмотрено в обеих темах; запущенные бинарники
  одинаковые, базы/история сохранены. ARM SocialTests 197/197, QML-проверка
  160 игр/133 секунды без сброса и ошибок. [Детали](docs/LOBBY.md#game-picker--20-октября-2026).
- Начат перенос одинаковой подборки: 489 файлов / 236,75 GiB на устройство.
  Для места на Odin удалены две Steam-игры, личные файлы сохранены.
  Копирование/полная сверка ещё идут; новая совместимость не заявляется.
- На Odin проверен UMU с имеющимся Proton, включая консольную PE32/i386 команду
  через FEX. PC installer/import UI, игровой ввод и LAN ещё впереди.
  Личные Sacred пока не прошли проверку установщиков; файлы сохранены.


## 2026-10-20 — согласован PC UX и управление играми

- Faugus принят основным референсом: «Установить игру» или «Добавить готовую игру»,
  выбор накопителя, настоящий installer и подтверждение итогового запуска.
- Согласованы выбор/загрузка совместимых Proton/Wine/FEX из настроек игры,
  сохранённый общий кэш, использование подходящих версий Armada/Steam и отдельные
  игровые окружения. Steam-ярлык — необязательная галочка и действие в настройках.
- В игровой профиль входят переназначения геймпада, модификаторы, кольцевые меню
  и экранные кнопки, отправляющие клавиши/сочетания. Sacred служит проверочным
  примером общего механизма. Системные профили контроллера остаются отдельными.
- Issues #246–250/#77 и [план](docs/CURRENT_TASKS.md) приведены к согласованному
  поведению. Это **планирование, не сообщение об установленной PC-функции**.

## 2026-10-20 — согласование Picker и PC

- Согласована очередь Game Picker → установка/импорт/запуск PC-игр → PC LAN через интернет; параллельно одинаковая подборка на обеих портативках.
- Объединена новая архитектурная документация main с актуальными экранными решениями; My Story, единый Start, ручной Start хозяина и installer-first сохранены. SDK/account/backend остаются целями, а не готовыми возможностями.
- Старые промежуточные планы не восстановлены; исторический AGENTS из main сохранён отдельно. Цикл сна исключён из проверок по просьбе владельца.

## 2026-10-20 — Home при запуске, локальный браузер и меню Power

- Новый запуск TrainerOS открывает Home. Места внутри разделов сохраняются
  для последующего переключения; пробуждение не должно сбрасывать экран.
- Браузер начинает с локальной страницы красивых ярлыков закладок. Прежние
  вкладки сохранены и ждут выбора; Chromium не запускается ради стартовой страницы.
- Добавлены всплывающее меню удержания Power, Sleep и Keep awake для работы
  с закрытой крышкой Flip. Включён системный suspend, сохранены настройки отката.
  Сон защищён проверкой текущих записей; активную игру пока нужно закрыть.
- Установлено на Odin и Flip; проверены Home, браузер, меню и переключатель.
  BrowserTests 7/7, StorageTests 12/12, PowerButtonTests 4/4; базы целы,
  запущенные бинарники одинаковые, ошибок QML после проверки нет.
- По просьбе владельца **реальный цикл сна не запускался**. Физические Power/крышка,
  сохранность работы после сна и сон активных эмуляторов не объявлены проверенными.

[Результат, ограничения и откат](docs/POWER86.md).

## 2026-10-20 — согласованная подборка для мультиплеера

- Сохранён предоставленный владельцем список: 321 игра, 26 платформ/семейств.
  Он заменяет прежнюю автоматически подготовленную подборку для переноса.
- Перенос на Flip/Odin запланирован после подключения устройств; дальнейшая
  доводка опирается на этот набор, одинаковые издания и общие механизмы мультиплеера.
- Это документация и согласованный объём: игры ещё не перенесены, новая
  совместимость не заявлена.
- Владелец заранее разрешил очистку мусора и удаление нескольких игр на обеих
  портативках ради этой подборки. Сохранения, настройки и серверные оригиналы
  сохраняются; очистка ждёт подключения устройств.

[Подборка](docs/MULTIPLAYER_GAME_SELECTION.md) ·
[План переноса и проверки](docs/MULTIPLAYER_SELECTION_DELIVERY.md).

## 2026-10-19 — завершение звонка у собеседника

- Личный звонок автоматически завершается на второй портативке после отбоя
  собеседника: исчезает панель, освобождается голосовой процесс.
- Ожидание ответа, частичные события и временное переподключение не считаются
  отбоем; групповая голосовая комната сохраняется при уходе участника.
- Установлено на Odin и Flip. Реальный отбой только на одной стороне проверен
  в обоих направлениях; ARM SocialTests 193/193. Предыдущая проверка кнопок
  завершения не покрывала этот сценарий, что явно исправлено в документации.

[Доказательства и границы проверки](docs/CALL84.md).

## 2026-10-19 — понятные звонки и уведомления

- Входящий звонок получает отдельную всплывашку с аватаром, Answer/Decline;
  открытая личка больше не подавляет вызов. Отказ показывает ожидание/ошибку.
- В Messages/группах добавлены постоянные кнопки микрофона, звука и завершения
  звонка. Звонок другому человеку требует явного подтверждения переключения.
- Просмотренные уведомления исчезают; крестики доступны на Home, в меню Home,
  игровом меню и временном баннере оболочки. Clear updates сохраняет ожидающие
  звонки, приглашения и заявки в друзья; содержимое переписки не удаляется.
- Поиск людей показывает активный фильтр и сброс; рядом с неотправленным
  сообщением есть Retry, кнопки поясняются при выборе контроллером.
- Установлено на обе портативки: ARM SocialTests 189/189, реальные вызовы,
  очистка/чтение уведомлений и входящий поверх игры проверены. Речь/гарнитура
  и мобильная сеть остаются отдельной приёмкой.

[Результаты проверок, поставка и границы](docs/CALL83.md).

## 2026-10-19 — восстановление Fluxer и аудио

- Исправлено зависание клиентских соединений после потери маршрута: конечный
  срок REST/Gateway, новый пул и повтор загрузки данных без повторной отправки сообщений.
- Refresh лобби выделен синей кнопкой с состоянием загрузки.
- На Odin восстановлен встроенный микрофон через UCM и две DT-связи; исходная
  загрузка сохранена для отката, новая загрузка проверена. На Flip восстановлен
  обычный незаглушённый выход вместо сохранённого тестового предпочтения.
- Сборка установлена на обе портативки. ARM SocialTests 180/180; восстановление
  после блокировки старых соединений проверено на обоих устройствах. В реальном
  звонке подтверждены передача сигнала Odin → Flip и Mute. Качество речи,
  гарнитура и настоящая смена Wi-Fi/мобильной сети требуют проверки владельцем.

[Сеть и ограничения](docs/SOCIAL.md), [аудио, воспроизводимость и откат](docs/AUDIO82.md).

## 2026-10-19 — скриншоты рядом с видеозаписями

- В `videos/screenshots/` собраны 196 существующих снимков со съёмки и кадров
  проверки монтажа. Разделены экраны системы, игровой процесс и подготовка.
- Добавлена локальная галерея; копии проверены по SHA-256, оригиналы сохранены.
  Изображения остаются локальными. Новых снимков или изменений устройств нет.

[Галерея](videos/screenshots/index.html), [описание подборки](videos/README.md).

## 2026-10-19 — единая папка видеозаписей

- Собраны 45 непустых MP4 в `videos/`, готовые варианты отделены от исходников
  и промежуточных нарезок. Приложены SRT, указатель и контрольные суммы.
- Все копии проверены по SHA-256; оригиналы сохранены. Съёмка не возобновлялась,
  устройства не изменялись. В Git добавлен указатель, видео остаются локальными.

[Подборка](videos/README.md).

## 2026-10-19 — отключаемые подписи к общему обзору

- Добавлен отдельный вариант 75-секундного обзора с короткими русскими
  субтитрами и самостоятельный SRT. Чистый оригинал сохранён, музыка не добавлена.
- Подтверждены неизменность видеодорожки и обратное чтение текста/таймкодов.
  Это локальное оформление без новых проверок устройств или публикации.

[Файлы и ограничения плееров](docs/DEMO_VIDEOS.md#вариант-с-отключаемыми-подписями).
Исходный обзор: [`e9489be`](https://github.com/EriArk/TrainerOS/commit/e9489be).

## 2026-10-19 — общий видеообзор интерфейса и совместной игры

- Собран 75-секундный обзор из готовых записей: Home с адаптером Emerald,
  Games, GameHub, меню Home/Start, Apps/Files/Browser, Crates, Social и лобби
  с совместной Metal Slug 3. В MP4 добавлены восемь глав для навигации.
- 720p без аудио; скорость фрагментов сохранена, паузы вырезаны. Проверены
  полное декодирование, длительность, главы и кадры всех разделов.
  Новых проверок устройств, изменений приложения и публичной публикации не было.

[Файл и таймкоды](docs/DEMO_VIDEOS.md#общий-обзор--75-секунд).
Предыдущая досъёмка: [`d234497`](https://github.com/EriArk/TrainerOS/commit/d234497).

## 2026-10-19 — новый игровой фрагмент Metal Slug для видеосерии

- Досняты движение, прыжок и стрельба обоих игроков по очереди в настоящей
  парной сессии. Подготовлены отдельные 22 секунды игры и обновлённый ролик
  Lobby → игра на 66 секунд. 720p без аудио, полное декодирование и кадры проверены.
- При окончании захвата графическая сессия Flip снова закрылась; видео сохранено,
  оболочка восстановлена без перезагрузки. Выход Flip — `interrupted`, Odin —
  штатный `returned`. Временный BIOS возвращён к оригиналу с проверкой.
  Исправление причины сбоя по решению владельца остаётся отложенным.

[Файлы, монтаж и границы](docs/DEMO_VIDEOS.md#досъёмка-действий-обоих-игроков).
Предыдущая серия: [`7cd221e`](https://github.com/EriArk/TrainerOS/commit/7cd221e).

## 2026-10-19 — продолжение видеосерии: Social, Apps, Crates и совместная игра

- Подготовлены четыре локальных ролика: настоящая переписка между тестовыми
  аккаунтами (27 с), приложения/файлы/браузер (30 с), витрина Crates (22 с),
  создание лобби, приглашение, голосование, Ready/Start и Metal Slug 3 (67 с).
  Все файлы 720p без аудио проверены полным декодированием и просмотром кадров.
- Восстановление Odin после перезагрузки подтверждено. Владелец отложил диагностику
  захвата до окончания съёмки; прежняя запись «восстановление не подтверждено» ниже
  теперь историческая. При завершении одного дубля лобби закрылась сессия Flip;
  она восстановлена, причина не исправлялась. Последующие игровые записи завершились,
  обе игры закрыты штатно через Home, обе сессии имеют результат `returned`.
- Для парного дубля временно использован одинаковый BIOS Neo Geo; оригинальные
  файлы восстановлены с проверкой. Это не поставка исправления совместимости.
  Исходники и установленные сборки не менялись, публикации видео не было.

[Сюжеты, файлы и ограничения](docs/DEMO_VIDEOS.md). Предыдущий этап:
[`c24bc2b`](https://github.com/EriArk/TrainerOS/commit/c24bc2b).

## 2026-10-19 — демонстрация Home/Start и инцидент захвата

- Подготовлен локальный ролик на красном Odin: Now playing, Game settings,
  системные виджеты и возврат к стартовому меню Emerald. 21 секунда, 720p, без звука;
  файл проверен полностью и по кадрам. Настройки и сборка не менялись.
- После завершения записи игры Gamescope упал в цепочке Vulkan/PipeWire.
  Armada вернулась в рабочий стол; оставшийся RetroArch не завершился по SIGTERM.
  Запрошена перезагрузка, восстановление пока не подтверждено. Повторный захват
  отложен; наличие готового ролика не означает исправление этого сбоя.

[Видео, монтаж и ограничения](docs/DEMO_VIDEOS.md). Предыдущий GameHub:
[`3d91437`](https://github.com/EriArk/TrainerOS/commit/3d91437).

## 2026-10-19 — демонстрация GameHub

- Записан настоящий интерфейс бирюзового Flip: My Story, горизонтальная история
  сессий, галерея с плёнкой, выбор игры RetroAchievements и фильтр Earned.
- Показана ранее полученная Kirby’s Awakening и переход из её карточки к
  сохранённому кадру. Прогресс, снимки и история для видео не создавались искусственно.
- Код и установленная сборка не менялись. Это локальный ролик без звука;
  получение награды во время игры и джингл в этот сценарий не входили.

[Видео и границы проверки](docs/DEMO_VIDEOS.md). Предыдущая запись Games:
[`713f13f`](https://github.com/EriArk/TrainerOS/commit/713f13f).

## 2026-10-19 — короткая демонстрация Games

- После одобрения Home записан отдельный 35-секундный ролик на бирюзовом Flip:
  коллекции и платформы, коллекция Super Mario, колесо, постраничный список,
  полки и сетка. Odin остаётся красным для другой части серии.
- Локальный MP4 720p/30 без аудио проверен полным декодированием и по кадрам.
  Приложение, эмуляторы и сохранения не изменялись; публичной публикации не было.
- Дальше предложена съёмка GameHub; она ещё не выполнена.

[Результат и сценарии](docs/DEMO_VIDEOS.md). Первая проба Home:
[`4f7ebfd`](https://github.com/EriArk/TrainerOS/commit/4f7ebfd).

## 2026-10-19 — первая короткая видеопроба

- Записаны 20 секунд настоящего интерфейса Odin: Home с Pokémon Emerald и
  адаптером, Quick Apps, Recent/★ и возврат. Красная тема на Odin, бирюзовая на Flip.
- Локальный MP4 720p/30 без аудио проверен декодированием и по кадрам.
  Код приложения и установленная сборка не менялись; ролик не опубликован.
- Составлены предложения отдельных роликов Games, GameHub, Home/Start,
  Social, Lobby/Metal Slug, Apps и Crates. Они ещё не отсняты.

[Сценарии, доказательства и границы](docs/DEMO_VIDEOS.md).

## 2026-10-18 — подтверждён ввод восьми оставшихся образцов

- На Flip: Mega Drive / Gunstar Heroes, SNES / Super Bomberman 2,
  32X / Virtua Fighter, WonderSwan Color / WonderCell. На Odin: PS1 / Hot Shots
  Golf 2, N64 / Mario Kart 64, Dreamcast / ChuChu Rocket, GameCube / Auto Modellista.
- Все запущены обычным Games → A, показали реакцию на контроллер и штатно закрыты.
  Первоначальные восемь частичных результатов ниже заменены положительными;
  это не подтверждение ввода всех игр, обоих устройств или физической приёмки.
- Сборка и настройки эмуляторов не менялись. Для WSC добавлен авторский WonderCell
  v0.2 через обычное обновление библиотеки. Неясный ввод Swan Driving и Chaotix
  не объявлен исправленным; положительный результат получен на других образцах.
- Итог до Xbox original / Wii U: 40 маршрутов с базовой проверкой (35 из общего
  прохода и пять прежних), 65 пока без тестового содержимого. PS3/Switch отдельно.

[Доказательства и границы](docs/LAUNCH80_LAUNCHER_AUDIT.md#закрытие-восьми-проверок-ввода) ·
[Предыдущая поставка](https://github.com/EriArk/TrainerOS/commit/3787c4b).

## 2026-10-18 — общий проход запуска до Xbox original / Wii U

- За один заход проверены 35 доступных платформенных маршрутов из Games:
  27 подтвердили запуск и реакцию на контроллер; восемь оставлены частичными по вводу.
  Пять прежних ранних результатов сохранены; 65 строк без образца не выданы за пройденные.
- Добавлен Xbox original / xemu в общий запуск, discovery и Home/выход.
  Mojo! на Odin запускается и управляется. Каталог расширен до 107 ID.
- Исправлены имя BIOS ColecoVision, регистрация имеющихся BIOS Sega CD,
  устаревшее имя контроллера Dolphin; для melonDS выделена рабочая копия прошивки
  и заполнены незаданные кнопки. Исходные BIOS/сейвы сохранены, предусмотрен откат.
- Одинаковая production-сборка `63a8f41b…` установлена на Flip/Odin.
  ARM standalone/RetroArch 2/2, helper 23/23, ремонтные проверки 4/4; базы целые.
- Остались неподтверждёнными в этом проходе: Mega Drive, SNES, WonderSwan Color,
  PS1, N64, 32X, Dreamcast, GameCube. Прежние парные доказательства N64 сохранены.
  Это проверка отдельных образцов и удалённого ввода, не всех игр, звука или мультиплеера.

[Поимённая таблица](docs/LAUNCH80_PLATFORM_REGISTER.md) ·
[Доказательства, исправления и ограничения](docs/LAUNCH80_LAUNCHER_AUDIT.md#общий-проход-до-xbox-original--wii-u).

## 2026-10-18 — четыре ранние консоли на Flip

- Проверены запуск из Games и ввод: Channel F / BUFO, Atari 2600 / Berta and
  Butterflies, Odyssey² / Bird Hunt, Intellivision / Space Raid. Все игры штатно закрыты.
- Добавлены небольшие авторские homebrew-образцы и недостающие BIOS из имеющейся
  библиотеки владельца с проверкой чтением. Бинарники/BIOS не входят в репозиторий.
- Для Bird Hunt включена готовая настройка O2EM перестановки портов на уровне игры;
  остальные игры и глобальная раскладка не изменены. Конфигурация сохранена в Git.
- Это удалённая проверка через ввод устройства, не физическая приёмка кнопок,
  проверка звука/сейвов или совместимости всех игр. На Odin эти образцы не проверялись.

[Результаты, источники и границы](docs/LAUNCH80_LAUNCHER_AUDIT.md#ранние-консоли--18-октября).

## 2026-10-18 — сокращённый критерий прохода LAUNCH-80

- По уточнению владельца сейчас проверяются только запуск из интерфейса TrainerOS
  и реакция на контроллер. После успеха — штатное закрытие и следующая система.
- Сейвы/повторные запуски, глубокий gameplay, отдельные Home/Continue-циклы и звук
  отложены. Дополнительная диагностика нужна лишь при конкретной проблеме запуска/ввода.
  Это изменение плана, не новая проверка устройств и не подтверждение отложенных свойств.

Критерий закреплён в [текущей задаче](docs/CURRENT_TASKS.md) и
[реестре платформ](docs/LAUNCH80_PLATFORM_REGISTER.md).

## 2026-10-18 — RPCS3/Eden, обновление обеих портативок и реальные homebrew

- Уточнён порядок: добавление PS3/Switch расширяет общий список, не даёт им
  приоритета. Внеочередной проход был ошибкой исполнения; продолжение возвращено
  к ранним системам. Доводка PS3/Switch остаётся в конце общей очереди.
- Добавлены общие маршруты PS3/Switch, начальные SDL-привязки и поддержка Home/выхода.
  Одинаковая production-сборка установлена на Flip/Odin; предыдущие привязки и сейвы сохранены.
- На Odin PS3 Ping Pong дошёл до матча: ввод, Home/Continue, выход и повторный запуск проверены.
  Исправлены зависание на выбранном shader-interpreter режиме и повторное подтверждение выхода.
- Switch 2048 работает через Eden/Turnip: проверены ввод, сохранение через `+`,
  повторное открытие того же поля/счёта и выход через Home. Конфигурации с резервными
  копиями и откатом внесены в репозиторий. Ключи/прошивки не добавлялись.
- Switch пока не завершён: Qt-запрос ключей мешает прямому запуску homebrew,
  внутренний выход оставляет библиотеку Eden, AppImage скрывает код падения ребёнка.
  Проверенный SDL-фронтенд этого пакета падает; возвращён рабочий Qt-вариант.
- ARM standalone/RetroArch 2/2, helper 23/23; проверены запущенные хеши и базы обоих устройств.
  Коммерческая совместимость, физический ввод/звук и весь каталог не объявлены проверенными.

Доказательства и точные версии: [LAUNCH-80](docs/LAUNCH80_LAUNCHER_AUDIT.md#odin-homebrew--18-октября),
[RPCS3](docs/emulators/rpcs3.md), [Eden](docs/emulators/eden.md).

## 2026-10-18 — LAUNCH-80 на Flip и расширение проверки на PS3/Switch

- На Flip доставлен production-комплект из [`a09cef0`](https://github.com/EriArk/TrainerOS/commit/a09cef0)
  с новыми standalone-маршрутами Cemu/DuckStation и помощником Home/выхода;
  существующие Libretro-привязки и сохранения не мигрировались.
- ARM-проверки standalone/retroarch 2/2; запущенный хеш совпал, база целая,
  история при установке не изменилась. NES Pong прошёл запуск из Home,
  Start, Home/Continue и подтверждённый Exit с возвращением в оболочку.
- Владелец включил PS3/Switch в обычный запуск: теперь в реестре все 106 ID.
  Для Odin подготовлены homebrew Ping Pong и 2048. Это заменяет прежнее
  исключение этих систем из запуска; их мультиплеер остаётся отложенным.
- Odin ждёт включения; игровые проверки новых standalone и остальных платформ,
  физический ввод/звук и сохранения остаются открытыми.

Доказательства, хеши и границы: [LAUNCH-80](docs/LAUNCH80_LAUNCHER_AUDIT.md#поставка-и-первый-игровой-цикл--18-октября),
[поимённый реестр](docs/LAUNCH80_PLATFORM_REGISTER.md).

## 2026-10-18 — сокращение и сверка документации

- Удалены 82 устаревших/пустых документа: промежуточные планы, дубли issues и очереди;
  их содержание остаётся в Git, ссылки на доказательства закреплены на коммит.
- AGENTS, контракт продукта, архитектура, roadmap, текущая задача и накопительный
  PROJECT_STATUS сведены к актуальному состоянию. Нет новой папки «архив».
- Исправлены устаревшие описания Home/Start, Lobby Ready/Start, Flycast/RMG/DS,
  первой беты и зависимостей Files/Browser. Сохранены технические записи по
  эмуляторам/сейвам, лицензии, история CHANGELOG и незакрытая приёмка.
- Исходники, устройства, README-изображения и состояния GitHub issues не менялись.
  Проверки этого прохода — документационные; новой игровой совместимости нет.
- Рабочий объём root/docs сокращён примерно на 45%; локальные ссылки и закреплённые
  исторические пути проверены, все 14 README-изображений сохранены.

Точки входа: [документация](docs/README.md), [контракт](docs/PRODUCT_SPEC.md),
[текущая работа](docs/CURRENT_TASKS.md). Предыдущее дерево и все удалённые записи:
[снимок до чистки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs).

## 2026-10-18 — фиксированный стандарт эмуляторов для мультиплеера

- Зафиксированы обязательные версии/сборки, сетевые режимы и настройки
  совместимости. Произвольный установленный runtime не допускается автоматически
  к встроенному мультиплееру; молчаливый переход на альтернативу исключён.
- Автоматическая подготовка и согласованные обновления должны сохранять текущие
  игры и прогресс. Это уточнение [требований](docs/EMULATOR_STANDARD.md), а не
  уже выполненная миграция или подтверждение совместимости всех платформ.

## 2026-10-18 — продолжение LAUNCH-80 на Flip

- Исправлена необоснованная зависимость одиночных проверок от доступности Odin.
  На Flip подготовлен полный отдельный ARM64 builder с WebEngine/libfm и
  запущена сборка `a09cef0`. Система портативки и установленная версия сохранены.
- Сборка/установка пока не объявлены завершёнными. Следом — проверка результата,
  установка на Flip и игровой прогон. [Подробности](docs/LAUNCH80_LAUNCHER_AUDIT.md).

## 2026-10-18 — общий запуск: готовые механизмы и дополнительные маршруты

- Сначала общий проход по всему каталогу и подключение известных маршрутов;
  затем игровые проверки от старых систем к новым. Платформы не превращаются
  в отдельные проекты. [Реестр источников и покрытия](docs/LAUNCH80_LAUNCHER_AUDIT.md).
- В исходниках добавлены Cemu и DuckStation к общему standalone-запуску,
  автоматическому обнаружению и существующему Home/выходу. Пользовательские
  профили, текущие привязки игр и расположение сохранений сохраняются.
- Отозван прежний вывод об ошибочных Cemu/ARMSX2 core-привязках: на обоих
  устройствах подтверждены реальные ARM64 Libretro-библиотеки.
- Финальные профильные тесты Windows прошли 2/2; helper оверлеев на Flip — 23/23.
  Точка подключения в приложении скомпилирована отдельно; это не ARM-доставка.
- Установка новой версии и последовательный игровой прогон ещё не выполнены:
  Odin стал недоступен по SSH во время ARM-сборки. Рабочая версия устройств
  остаётся прежней; результаты проверки исходников указаны в аудите.

## 2026-10-18 — полный охват базового запуска, старые системы первыми

- Отменено предложение начинать с PS2/Wii U; активная очередь идёт от ранних
  консолей и компьютеров к новым поколениям.
- [Поимённый реестр](docs/LAUNCH80_PLATFORM_REGISTER.md) сверён со всеми 106 ID
  каталога. 104 в работе; PS3/Switch по-прежнему отложены. Аркады и компьютеры
  больше не скрыты в общей строке «остальные через RetroArch».
- Это фиксация охвата и порядка, а не заявление о новых работающих запусках.

## 2026-10-18 — компактный игровой кадр, категории настроек и аватары

- Убран широкий фон вокруг превью в игровом Home и огромная область кадра
  в настройках. Компактная скруглённая рамка сохраняет пропорции изображения.
- Основные настройки формата/пикселей выделены отдельно; шейдеры и рамки
  находятся в своих категориях. Крестовина перемещает фокус по сетке;
  операции эмулятора и границы «сейчас / при следующем запуске» сохранены.
- Home/Start получили более округлые поверхности, рельеф и тёплые акценты.
  Буквенные аватары различаются цветом, реальные фото сохраняются.
- В существующий выбор фото профиля добавлены Explorer, Pilot, Mage, Robot,
  Fox и Diver. Просмотр набора ничего не публикует; смена остаётся явным действием.
- Предыдущая визуальная компоновка заменена после отклонения владельцем.
  Коррекция установлена на Flip/Odin, профильные тесты 3/3 пройдены;
  новая визуальная приёмка владельцем ещё впереди.
  [План, проверки и оставшаяся приёмка](docs/CONTROLS78_HOME_START.md).

## 2026-10-18 — новые меню Home и Start

- Home показывает текущую игру с Continue/Minimize и отдельным Exit, её
  поддерживаемые настройки и достижения, текущее лобби/голос и уведомления.
  Игровые настройки сохранены в Home; прежний план переноса в Start отменён.
  Общие ссылки Social и старые Play together/Nearby из этого меню убраны.
- Start получил общую настраиваемую сетку встроенных виджетов, системные
  Settings/Power/Switch и существующие Downloads. Есть перенос, компактный
  размер, скрытие, возврат элемента и страницы с сохранением на пользователя.
  Switch Trainer находится в собственном профиле. Модули/SPI отложены.
- ScreenScraper может заполнить пропущенные данные одним действием, сохраняя
  обычные настройки скрейпинга. Ответы из игрового Home используют существующий
  миничат, привязанный к конкретным аккаунту, каналу и процессу.
  На Flip проверен переход из уведомления в миничат поверх одиночной игры,
  закрытие в Home и возврат в тот же процесс RetroArch без отправки сообщений.
- Сохранены разделение обычного игрового Start и Home → Start, защищённое
  сворачивание и отдельный штатный выход. Исправлен стартовый сброс ACL
  встроенного геймпада InputPlumber без нового фонового сервиса.
- ARM-проверки навигации, раскладки, Social, ScreenScraper и helper прошли.
  Установка и экраны проверены на Odin/Flip с обновлённой Armada;
  физическая оценка, голос и настоящая переписка требуют отдельной приёмки.
  [Реализация, проверки и оставшиеся ограничения](docs/CONTROLS78_HOME_START.md).

## 2026-10-18 — системные модули отложены

- По решению владельца отменён предложенный следующий шаг с проектированием
  модулей Crates. API/SPI, фундамент и демонстрационный модуль откладываются
  до конкретной потребности. Работа возвращается к остальным согласованным задачам;
  #231 остаётся открытым. Изменений установленной системы нет.

## 2026-10-18 — Crates: подписанный каталог и ещё три рецепта

- Реализованы snapshot/delta/unchanged, проверка Ed25519, атомарный кеш и ручная
  публикация уже одобренных проектов. Обращение к серверу — при входе в Crates,
  без фоновых проверок GitHub и автоматических установок.
- Отозванные версии исчезают из доступных загрузок, сохраняя установки и данные.
  Непроверенная совместимость требует явного выбора; неподходящая архитектура
  не запускается установщиком.
- Подготовлены ARM64-рецепты Hextris, Breakout и Qalculate!; сервер поднят,
  ARM-тесты прошли. Все три пакета скачаны через витрину, запущены и штатно
  закрыты на Odin/Flip; калькулятор проверен вычислением выражений.
- Исправлен вход в восстановленный при старте Crates: открытие первого ящика
  обновляет каталог, не требуя переключаться на другую вкладку. Сам запуск
  оболочки по-прежнему читает только локальный кеш.
- Каталог опубликован в ревизии 2, пакеты с соответствующими исходниками — в
  [тестовом prerelease](https://github.com/EriArk/TrainerOS/releases/tag/crates-examples-20261018).
  Физические кнопки, звук и полная игровая совместимость пока не подтверждены.
  [Реализация](https://github.com/EriArk/TrainerOS/commit/f084779).
  [CRATES-77](docs/CRATES77_CATALOGUE.md).

## 2026-10-18 — Crates: действия и первые пакеты

- В карточку проекта добавлены Download/Play/Open, статус, меню Actions с
  версиями, обновлением и удалением с сохранением данных.
- Общий установщик проверяет архив, устанавливает через staging, сохраняет
  прежнюю версию при прерывании и ждёт закрытия занятого приложения.
- Добавлены рецепты 2048 и FeatherPad для Armada ARM64. Игровой прогресс
  разделён по Trainer-профилям; удаление сохраняет идентичность и историю Games.
- Установлено на Odin/Flip: реальное скачивание, запуск обоих пакетов и возврат
  проверены. На Odin удаление/переустановка 2048 сохранили файлы прогресса и партию.
- Web-раннер использует проверенный Vulkan-путь на этих двух портативках;
  отменённая установка отображается как отмена, меню действий стало компактнее.
- Пакеты и соответствующие исходники опубликованы в отдельном тестовом
  [prerelease](https://github.com/EriArk/TrainerOS/releases/tag/crates-test-20261018).
  Это не релиз операционки. Серверная синхронизация ещё не реализована.
  [Исходная реализация](https://github.com/EriArk/TrainerOS/commit/449beea).
  [План и проверки](docs/CRATES76_INSTALLER.md).

## 2026-10-18 — Crates: каталог и карточки проектов

- Внутри ящиков — обычные карточки 3×2, перелистывание страниц и сохранение выбора.
- Добавлена всплывашка со снимками, автором, описанием, лицензией и просмотром
  версий; управление работает с касаний и через общий контроллерный диспетчер.
- По просьбе владельца подобраны временные примеры: 2048, Hextris, Breakout,
  FeatherPad и Qalculate!. Настоящие изображения и upstream-уведомления включены;
  карточки помечены Example. Пакеты, рейтинги и подтверждённая совместимость
  не выдумываются, установка пока не предлагается.
- Каталог создаёт только текущие шесть карточек и освобождает экранные ресурсы
  при уходе. Просмотр снимков не пересоздаёт карточки списка.
- Установлено на Odin/Flip; проверены реальные экраны, возврат, одинаковый бинарник
  и целостность баз. [Проверки и оставшаяся работа](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/CRATES75_CATALOGUE.md).

## 2026-10-18 — Crates: объём и свободные отступы

- Вместо плоских широких карточек — ящики с видимыми боковинами, верхними
  плоскостями, угловыми усилителями и более выраженной толщиной крышки.
- Увеличены промежутки и боковые отступы; нижний ряд получил чуть больше высоты.
- Установлено на Odin/Flip, просмотрены реальные снимки. Поведение не менялось.
  [Проверки и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/CRATES74_SHOWCASE.md).

## 2026-10-18 — Crates: иллюстрированная витрина

- Заглушку Crates заменили шесть вручную оформленных ящиков в существующем
  интерфейсе Apps: два крупных сверху и четыре тематических ниже.
- Добавлены объёмные крышки/защёлки, эмблемы, оригинальные панорамные иллюстрации
  и световой контур выбранного ящика. Рамка, вкладки и глобальные панели сохранены.
- Открытие сопровождается короткой пропускаемой анимацией; возврат сохраняет
  выбор. Уход с экрана отменяет незавершённое открытие; Reduced Motion учитывается.
- Установлено на Odin/Flip. Пока показывается оформленное пустое состояние:
  вымышленные игры и рейтинги из концептов не стали каталогом.
- [CRATES-74: проверки, доставка и оставшаяся работа](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/CRATES74_SHOWCASE.md).

## 2026-10-18 — выбор игр и компактная история RetroAchievements

- Добавлен экран выбора игр библиотеки с обложками и подтверждённым прогрессом;
  неизвестные данные не превращаются в «закрытые достижения».
- Просмотр другой игры не меняет Home; B возвращает к выбранной обложке.
- Общая история аккаунта открывается одной небольшой кнопкой или R3 во всплывашке:
  название, платформа, прогресс и доступная дата последнего достижения. Запросы
  постраничные, только по действию пользователя. Web API key добавляется в RA account.
- Сохранены существующие витрина, карточка достижения и переход к снимку момента.
- Профильные ARM-тесты RA, Hall и QML-сценарий прошли. Расхождения общего набора
  Experience отдельно воспроизведены со старым контроллером и не объявлены исправленными.
- Установлено на Odin/Flip; проверены настоящие обложки и возврат к выбранной игре,
  базы и история запусков сохранены.
- [Проверки, доставка и остающаяся приёмка](docs/RA73_GAME_SELECTION.md).

## 2026-10-18 — отзывчивость интерфейса и расход памяти

- Убраны повторные обновления экранов от неизменившихся сетевых соседей и
  пересборки списка мультиплеерных игр при обычном перемещении фокуса.
- Неактивные окна и скрытые варианты Games больше не создают лишние карточки;
  фоновые помощники выполняют меньше опросов системы.
- Превью браузера компактнее, восстановленные вкладки открываются по выбору,
  скрытые страницы замораживаются по рекомендации Chromium с сохранением
  состояния. Загрузки продолжаются; запись прогресса на диск объединена.
- Проверка владельца лобби больше не собирает полный JSON комнаты; исправлен
  use-after-free при завершении игрового контроллера.

Установлено на Odin/Flip. На одинаковом маршруте CPU дерева снизился на 34%/48%,
PSS — с 978/711 до 871/631 MiB. Внешний вид и принятая навигация сохранены.
Подробные измерения, регрессионные проверки и незакрытая приёмка —
в [отчёте PERF-72](docs/PERFORMANCE72.md).

## 2026-10-18 — встроенный браузер

Browser в Apps открывает настоящие сайты и сохраняет вкладки при переходах.
Адрес/поиск находится сверху; назад, вперёд, обновление, закладки, история и
полный экран — в нижнем ушке корпуса. В полном экране инструменты уходят к
физическим краям. Закладки и история открываются простыми списками с прокруткой.
Загрузки доступны в общем Downloads и продолжаются после закрытия вкладки;
паузу, отмену и подходящие многопоточные загрузки выполняет сам движок.

Установлено на Odin/Flip. ARM-тесты и загрузки с проверкой результата прошли;
полная физическая/медийная приёмка ещё впереди. На Flip встроенному браузеру
потребовался Vulkan в оболочке из-за повреждения страницы через OpenGL.
[Реализация, результаты и оставшаяся работа](docs/BROWSER71_IMPLEMENTATION.md).

## 2026-10-18 — компактное ушко Files

Убраны широкие пустые поля по краям нижней панели: форма теперь следует ширине
ряда кнопок. Размеры и позиции самих кнопок сохранены; края плавно уходят в корпус.
По замечанию владельца убраны тонкие светлые линии на боковых стыках;
добавлена мягкая тень, блик оставлен только на верхней кромке.
Изменение установлено и просмотрено на Odin/Flip.
[Проверка](docs/FILES68_IMPLEMENTATION.md#18-октября--ширина-нижнего-ушка).

## 2026-10-17 — встроенный Files в Apps

Добавлен встроенный файловый экран на libfm-qt: места и накопители слева, тонкие breadcrumbs сверху, управление в ушке корпуса с промежутком после Y. Цветные папки и типы файлов Papirus, сетка/список, копирование, перемещение, переименование, корзина и удаление с подтверждением. Конфликты предлагают Skip/Keep both/Replace; фоновые задачи доступны в Downloads. [Реализация, проверки и оставшаяся приёмка](docs/FILES68_IMPLEMENTATION.md).

Доставлено на Odin/Flip; ARM: 13 проверок прошли, визуальная проверка обоих устройств,
реальное Copy/Paste/Keep both на Odin. Физическая и расширенная файловая приёмка открыта.

## 2026-10-17 — Discover и выход/удаление комьюнити

- Компактные People/Communities, недавние напарники и три карточки комьюнити
  TrainerOS в ряд. Есть заполненное и пустое состояние, адаптация к низкой высоте.
- Человек открывает общий профиль; комьюнити/приглашение — предпросмотр с Join.
  По незнакомому полному тегу отправляется только подтверждённая заявка.
  Используется native Fluxer discovery; своего серверного каталога нет.
- Recently Together учитывает подтверждённую совместную игру с названием/временем;
  прежний учёт простого присутствия в комнате заменён. Зрители не включаются.
- В меню комьюнити добавлены Leave и Delete владельца, подтверждение точного
  объекта, проверка прав и скрытый пароль/MFA по требованию Fluxer.
- Установлено на Odin/Flip. Social: 174 успешных проверки; Lobby: 45,
  три прежних пропуска. Проверены QML, размеры и настоящие меню/отмена.
  Живые комьюнити не удалялись; полная приёмка этих действий остаётся открытой.

[Поставка и оставшаяся приёмка](docs/SOCIAL67_DISCOVER.md),
[коммиты блока](https://github.com/EriArk/TrainerOS/commits/codex/apps-workspace/docs/SOCIAL67_DISCOVER.md).

## 2026-10-17 — исправление Social: друзья, группы и управление

- Удаление друга и выход из группы возвращены в базовое меню с подтверждением.
  Удаление дружбы сохраняет переписку. Прежнее сокращение меню только до Pin/Mute
  заменено этим решением владельца.
- Служебные группы новых лобби отделены от Social устойчивой меткой и ID;
  закрытие удаляет участников и затем хозяина, незавершённая очистка повторяется.
  Передача управления не закрывает действующую комнату.
- Видимый фокус геймпада проходит заголовок, сообщения и строку ввода;
  R3 открывает клавиатуру напрямую вместо промежуточного меню.
- По разрешению владельца удалены 20 тестовых групп; на обоих аккаунтах
  подтверждено отсутствие групп и сохранение прежних личных переписок.
- Установлено на Odin/Flip. Проверки: Social 168, Lobby 45 (3 прежних пропуска),
  QML без предупреждений; меню и фокус просмотрены на обеих портативках.
  Полный цикл нового лобби с офлайн-гостем и физическая приёмка остаются открытыми.

[Доказательства и ограничения SOCIAL-66](docs/SOCIAL66_LIFECYCLE_CONTROLS.md).

## 2026-10-17 — Social: люди и компактные разговоры

- Messages теперь показывает людей, включая друзей без переписки, знакомых и
  запросы. Лички сохраняют свои ID и историю; группы перенесены в Communities.
- Вход в комьюнити заменяет левый список каналами; Back возвращает общий список.
  Закрепления разделены по профилям/аккаунтам. Добавлен локальный поиск людей.
- Обычные меню сокращены до закрепления и уведомлений. Профиль и управление
  группой открываются через имя/аватарку; игровые и навигационные дубли удалены.
- Убрана розовая боковая заливка: общий светлый фон, тонкий узор цвета корпуса,
  круглые аватарки и лёгкое выделение. R3 — действия ввода, L3 — информация;
  глобальные X/Y сохранены. Общие файлы/Downloads доступны и в Social.
- Поставка Odin/Flip, 163 проверки Social, 45 Lobby (3 прежних пропуска),
  адресные QML-проверки без предупреждений. Визуальная приёмка владельцем и
  дальнейшие экраны Social остаются открыты.

[Реализация и границы SOCIAL-65](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/SOCIAL65_SIMPLIFICATION.md).

## 2026-10-17 — уточнение Social и временная отсрочка Watch

- По решению владельца Watch / переход зрителя в игрока временно отложены;
  обсуждается Social, при этом GameHub не объявлен завершённым.
- Зафиксирована суть переделки: Messages как список людей с личкой справа,
  Groups/Communities во втором разделе с заменой левого списка при входе.
- Разобраны отклонённые перегруженные меню: базовые действия оставить,
  игровые/навигационные дубли убрать, редкое управление скрыть в информации
  о соответствующем объекте. Пока изменена только документация.
  [SOCIAL-65](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/SOCIAL65_SIMPLIFICATION.md).

## 2026-10-17 — LOBBY-64: игровой миничат и файловые вложения

- Установлены на Odin/Flip компактная панель участников и тёмный миничат без
  подсказок кнопок. Отправка не закрывает чат; захват ввода ограничен взаимодействием.
- Home показывает Create lobby без членства и My Lobbies при участии.
  Приглашения остаются в уведомлениях, без плавающего HOME.
- Lobby получил обычные файлы через popup picker, потоковую отправку с
  прогрессом/отменой/повтором и скачивание в общие Downloads. Имя и содержимое
  сохраняются; файлы не запускаются и не импортируются автоматически.
- Исправлена гонка подготовки гостя, из-за которой Ready мог не срабатывать.
  Регрессионный тест и реальное подтверждение Ready на Flip прошли.
- Проверена передача файла между портативками с совпадением SHA-256.
  Тёмный миничат просмотрен поверх игры на обоих устройствах и проверен владельцем.
  Целевые тесты и QML-проверки прошли; голосовая/физическая приёмка отдельно.
  Social не переработан. [Доказательства и ограничения](docs/LOBBY64_ENTRIES_HUD.md).

## 2026-10-17 — уточнение входов, HUD и набора чата

- Зафиксированы Lobby/Home как входы в мультиплеер и будущая Create lobby на Home
  без участия в комнатах. Приглашения остаются в уведомлениях без свёрнутого UI.
- Принята компактная внутриигровая панель участников; чат — текст, смайлы, файлы
  через `+` и файловую всплывашку, без собственного меньшего лимита размера.
  GIF, отдельные картинки и голосовые сообщения исключены только для Lobby;
  живой голос остаётся. Social сохраняет свои требования и очередь после
  GameHub; перед работой над ним нужно перечитать актуальные issues.
- Изменена только документация. Реализация, установка и проверки этого блока
  ещё впереди. [Решения и чек-лист LOBBY-64](docs/LOBBY64_ENTRIES_HUD.md).

## 2026-10-17 — LOBBY-63: подготовка, Ready и отдельная Start

- Подтверждённая игра проверяется автоматически; недостающий локальный файл
  можно выбрать через общий файловый диалог. Проверка совместимости предшествует
  добавлению в библиотеку; отмена и ошибка не перезаписывают сохранения.
- Ready/Not ready сразу показывают крутилку и ждут подтверждения. Все Ready
  открывают хозяину крупную Start справа в карточке игры. Это заменяет прежний
  автоматический запуск после готовности последнего игрока.
- Общее окно одиночного и сетевого запуска: фон игры, текущий этап и отмена.
  После выхода сохраняются комната и разговор; готовность нужно подтвердить снова.
- Удалён отклонённый жёлтый плавающий HOME; приглашения доступны в уведомлениях.
- Установлено на Odin/Flip. Проверен парный цикл NES Pong: все Ready без
  автозапуска → Start хозяина → соединение P1/P2 → штатный выход в прежнюю
  комнату и сброс Ready. 250 целевых модельных/интеграционных тестов прошли;
  QML/SDL-проверка Start и комнаты — без ошибок QML. Физическая приёмка,
  другие игровые маршруты и разные сети остаются отдельно.
  [Проверки и ограничения](docs/LOBBY63_PREPARATION.md).

## 2026-10-17 — согласование подготовки и сплеша запуска

- Зафиксирован следующий цикл Lobby: автоматическая подготовка, Ready, запуск
  и возврат. Технический индикатор отделён от Preparing/Ready под аватаром.
- Добавлено требование окна запуска с игровым фоном, реальными этапами,
  крутилкой и отменой; подсказки управления — из подтверждённых данных.
- Проверены существующие механизмы и документация ScreenScraper. Изменена
  документация; код и сборки на устройствах этим согласованием не менялись.
  [План и границы LOBBY-63](docs/LOBBY63_PREPARATION.md).

## 2026-10-17 — LOBBY-62: создание, выбор игры и роли

- Одно окно создания: название, игра, категория, доступ и время. До финального
  подтверждения комнаты нет; закрытие сбрасывает заполнение без сохранения.
- Game Picker с коллекциями Games, режимами и выбором до четырёх кандидатов.
  Голосование в комнате; организатор подтверждает результат, игра сама не запускается.
- Прежняя кнопка «Стать зрителем» у игроков/организатора убрана. Watch — отдельный
  вход; Leave последнего игрока закрывает лобби даже при оставшихся зрителях.
  Иначе Fluxer передаёт владельца игроку до выхода; при ошибке выхода нет.
- Установлено на Odin/Flip. Проверки исходников и интерфейса прошли; живая парная
  передача, групповое голосование и физическая приёмка остаются отдельно.
  [Доказательства и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY62_CREATE.md).

## 2026-10-17 — вертикальное My Lobbies

- Горизонтальная всплывашка заменена вертикальным окном; данные карточек
  распределены по узкой колонке без пустой правой половины.
- Вместо Back — крестик. Create lobby перенесена вправо вверх: размер и
  оформление совпадают с кнопкой каталога. Управление геймпадом следует
  расположению: ↑ из первой комнаты — создание, ↓ — обратно к комнатам.
- Исправлена замеченная на Flip пустая карточка: чтение неактивного состояния
  больше не создаёт в нём пустые поля. Настоящее членство и разговоры сохранены.
- [Доказательства и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY60_MY_LOBBIES.md).

## 2026-10-17 — LOBBY-60: несколько лобби и компактное My Lobbies

- Комнаты сохраняются независимо; одна активная игровая сессия и Ready только
  в одной комнате. Просмотр запланированной встречи не переключает игру.
- Общая всплывашка из каталога и карточки Home: игра, места, режим, время,
  организатор и аватары. По замечанию владельца окно уже, карточки плотнее;
  высота следует числу комнат. Без комнат Home возвращается к прежней компоновке.
- Видимый выход с передачей организатора через Fluxer, отдельное закрытие;
  Preparing/Ready под аватарами, увеличенные имена и центрированные плюсы.
- «Стать зрителем» доступно рядом с голосом и Ready. Опция выбора существующей
  групповой беседы убрана: подключение разговора автоматическое.
- Временная дружба учитывает все общие комнаты; бот поддерживает несколько
  публикаций организатора. Установлено на Odin/Flip, целевые модельные проверки
  прошли. Живая парная/физическая/голосовая приёмка остаётся отдельно.
- Далее обсуждаем визард создания, затем Game Picker.
  [Проверки и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY60_MY_LOBBIES.md).

## 2026-10-17 — согласование My Lobbies перед Game Picker

- Записаны несколько членств через Fluxer, всплывашка с карточками комнат из
  каталога/Home и полное скрытие Home-блока при отсутствии лобби.
- Выход организатора передаёт управление; закрытие комнаты остаётся отдельным.
- Уточнена подпись Preparing: игрок ещё не нажал Ready, это не прогресс подготовки.
- Game Picker одобрен как полноценное окно с категориями, списком, режимами и
  мультивыбором; реализация после My Lobbies. Изменена документация, runtime и
  установленные сборки не менялись. [План](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY60_MY_LOBBIES.md).

## 2026-10-17 — LOBBY-59: открытая комната и плотная лента зрителей

- Компактная игра, крупные аватары игроков, свободные места с плюсом;
  Ready и управление микрофоном/звуком внизу справа.
- Зрительские аватары заменены тонкой полосой под чатом. Она переключает всю
  правую колонку на плотные строки «ник: сообщение», без аватарок и композера.
  Один Fluxer-разговор фильтруется по текущим ролям: игроки и зрители отдельно.
- Игроки читают зрительскую ленту без отправки; общий голос не переключается.
  R3 раскрывает чат, L3 меняет ленту, B сохраняет членство и возвращает в каталог.
- Подготовка через существующий runtime запускается автоматически один раз на
  контекст, не закрывает активную игру без согласия и не нажимает Ready за игрока.
- 149 Social-тестов и QML/SDL-проверка прошли. Установлено на Odin/Flip;
  физическая/голосовая приёмка и следующие экраны остаются открытыми.
  [Реализация и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY59_ROOM.md).

## 2026-10-17 — LOBBY-58: каталог полностью доступен с геймпада

- B переводит фокус от комнат к категории, A — от выбранной категории к комнатам.
- Слева доступны поиск, категории и фильтры; справа направления соответствуют
  сетке 2×3. Боковая граница перелистывает страницу при её наличии.
- ↑ из первого ряда выбирает Create/My lobby; ↓ возвращает к прежней комнате.
  Обновление каталога сохраняет выбранный ID, а не случайный индекс.
- Левая сторона получила видимый фокус, подсказки следуют активной стороне.
  Композиция каталога сохранена. 146 Social-тестов и SDL/QML-сценарий прошли;
  сборка установлена на Odin/Flip, на Odin проверена после перезагрузки.
  [Схема и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY58_CONTROLLER.md).

## 2026-10-17 — LOBBY-57: комнаты и назначенный сбор

- Каталог GameHub: категории, поиск и фильтры слева; комнаты 2×3 со страницами,
  аватаром/ником создателя, названием, игрой, местами и назначенным временем.
- Добавлены Party Games и Competitive. Категорию публикации выбирает создатель,
  независимо от выбранной игры. Каналы и конфигурация бота подготовлены.
- Other games перенесена в конец. Choosing Together — подпись вместо названия
  ещё не выбранной игры на карточке; отдельная категория убрана.
- Автоматическое вступление в комьюнити каталога после входа в Fluxer заменяет
  прежний ручной Join. При временном сбое клиент повторяет попытку в фоне.
- Установщик бота для собственных комьюнити и лобби отложен на поздний этап.
- В Lobby options появились название и время сбора. После согласия участника
  создаётся локальное напоминание за 15 минут; перенос/отмена обновляют его.
  Сейчас напоминаем после пробуждения до начала сбора. Будить устройство и
  выбирать поведение в настройках будем позже.
- Обновлена публичная проекция существующего Fluxer-бота, без нового сервера
  напоминаний. Local без Fluxer перенесён после мультиплеера через Fluxer.
- Одинаковая ARM-сборка установлена на Odin/Flip; 145 Social-проверок,
  10 серверных тестов и визуальные проверки прошли. Приёмка интерфейса
  владельцем, физическое управление и прослушивание остаются отдельными.
  [Доказательства LOBBY-57](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY57_CATALOGUE.md).

## 2026-10-17 — Исправлена очередь незаконченного GameHub

- Отменён преждевременный переход к Social: сначала оставшийся GameHub → Lobby.
- В CURRENT_TASKS введён текущий чек-лист экранов с доказательствами доставки,
  отдельными незавершёнными пунктами и отложенной приёмкой. История поставок
  больше не стоит перед активной очередью ROADMAP.
- Следующий шаг — согласование корневого экрана Lobby. Изменена только документация.

[Текущий чек-лист](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/CURRENT_TASKS.md#active-screen-checklist).

## 2026-10-17 — Приёмка достижений на этапе финальной полировки

- По решению владельца оценка всплывашки, прослушивание джингла и физические
  проверки перенесены на конечный этап проверок и полировки. Они не блокируют
  следующую согласованную работу; реализация и устройства не изменялись.

[Сохранённые границы приёмки](docs/RA56_ACHIEVEMENT_LOOP.md#осталось-принять--ограничения).

## 2026-10-17 — Награда в игре и настоящий памятный кадр (RA-56)

- Подключён штатный achievement-захват RetroArch 1.22.2: чистый кадр связан
  с конкретной наградой, игрой, аккаунтом и сессией, без отдельного снимка рабочего стола.
- Добавлены объёмный пассивный баннер TrainerOS и короткий оригинальный
  мажорный джингл с отдельной громкостью/выключением в Sound.
- Из карточки достижения можно открыть его момент в Screens и вернуться обратно;
  витрина показывает подтверждённое полученное и оставшееся количество.
- Повторы не создают новые фото/празднования; удаление старого фото из буфера
  не удаляет награду. Исправлен учёт служебных предупреждений RA как достижений.
- Установлено на Odin/Flip. На Flip обычной игрой получена Kirby’s Awakening,
  проверены родной кадр и подтверждение RA 1/54. Прослушивание джингла,
  физические кнопки и приёмка живого баннера остаются отдельно.

[Реализация, проверки, границы поддержки и откат](docs/RA56_ACHIEVEMENT_LOOP.md).

## 2026-10-17 — Достижения как полный игровой цикл (план RA-56)

- Закреплён приоритет живого получения наград: TrainerOS-всплывашка,
  оригинальный джингл, связанный кадр и витрина полученного/оставшегося.
- Следующий блок объединяет существующие #25/#204/#205, начинает с RetroArch
  и его готовых механизмов. Отдельного нового движка достижений не создаём.
- Проверено текущее подключение: текстовое уведомление после игры не означает
  готовый live-баннер со звуком. Изменены только план и документация.

[Конкретный порядок](docs/RA56_ACHIEVEMENT_LOOP.md).

## 2026-10-17 — Крупнее достижения, компактнее карточка (HUB-55)

- Убрана подпись Locked под каждым значком; освободившееся место отдано
  увеличенным иконкам. Состояния различаются значками, Hardcore отмечен H.
- Вместо полноэкранной детали — всплывающая карточка поверх витрины, с оправой
  значка, описанием, реальными режимом/датой и рамкой для момента получения.
- Возврат сохраняет выбранное достижение и прокрутку; длинный текст доступен
  касанием и крестовиной. Компактный размер окна проверяется отдельно.
- Снимок момента пока отсутствует: exit-фото не подставляется. Для дальнейшего
  #204 найден штатный автоматический захват RetroArch; подключение ещё предстоит.
- Установлено на Odin/Flip, сборки и целевые проверки прошли; просмотрены
  реальные кадры, сохранность истории и фотографий проверена.

[Точный блок и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB55_ACHIEVEMENT_POPUP.md).

## 2026-10-17 — Витрина достижений текущей игры (HUB-54)

- RetroAchievements в GameHub сразу показывает текущую игру: шесть значков
  в ряд, два ряда, вертикальная прокрутка и мягкое свечение выбранной оправы.
- Настоящие RA-иконки, двухстрочные названия, явные Earned/Locked/Unknown;
  Standard/Hardcore и прогресс отображаются только по подтверждённым данным.
- Select: фильтры, сортировка, обновление и RA-аккаунт. Недоступные даты не
  превращаются в вымышленную хронологию. Выбор привязан к стабильному ID.
- Смена игры или аккаунта безопасно перепривязывает набор. Исправлен случай,
  когда восстановление навигации адаптера скрывало универсальную витрину.
- Установлено на Odin/Flip; native/ARM, целевые тесты и реальные кадры проверены.
  Карточка отдельного достижения сохранена для следующего обсуждения.

[Точный блок и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB54_RA_GALLERY.md).

## 2026-10-17 — 100 последних фото и отдельное избранное (HUB-53)

- Неограниченный накопительный архив заменён буфером 100 обычных снимков;
  старые удаляются автоматически. Отмеченные ★ не входят в этот лимит.
- R3 и касание заголовка переключают обычную фотоленту и избранную библиотеку
  в той же композиции с тремя рамками и плёнкой. Каждый вид помнит свой кадр.
- Старые доступные снимки и звёзды переносятся при обновлении. Звёзды и очистка
  записываются атомарно; сохранения, история игры и последний кадр Home отдельно.
- Это продолжение существующего захвата при подтверждённом выходе из игры;
  новые автоматические снимки достижений #204 остаются отдельной задачей.
- Установлено на Odin/Flip. Перенос между библиотеками и сохранность звезды
  после перезапуска проверены, временные отметки сняты. Лимит и откат записи
  проверены тестами; базы целостны, история и последние кадры Home не изменены.

[План и состояние доставки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB53_SCREEN_BUFFER.md).

## 2026-10-17 — Фотоальбом Screens (HUB-52)

- Первоначальная галерея внутри My Story использовала настоящие кадры
  в объёмных рамках, даты и вертикальную прокрутку; эта компоновка заменена ниже.
- Избранное касанием/L3 относится к снимку; Select открывает фильтр по игре
  или отмеченным кадрам. Состояние просмотра отделено от Home и адаптеров.
- Предложенный отдельный экран просмотра заменён прямым просмотром в альбоме;
  накопление всех кадров и снимки достижений этим интерфейсом не подменяются.
- Первый установленный вариант галереи отклонён визуально: ровная сетка рамок
  оказалась невыразительной. Выполнена переработка композиции.
- Новое решение владельца: большой центральный снимок и два соседних под ним,
  с разными наклонами; горизонтальная плёнка сразу переключает всю тройку.
  Предложения альбомных разворотов/вертикальной ленты отменены.
- Новая композиция установлена на Odin/Flip. Отдельный вход в просмотр убран;
  доступны перемотка, касание миниатюры/соседнего кадра, звёзды и фильтры.
  Сборки и целевые тесты прошли; визуальная приёмка нового вида остаётся.
- Рамки облегают снимок после удаления чёрных полей эмулятора; исправлен
  пересчёт при смене пропорций, миниатюры выдаются уменьшенными. Перемотка
  и оба оформления проверены на устройствах без запуска игр и QML-ошибок.

[Реализация и фактические проверки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB52_SCREENS_ALBUM.md).

## 2026-10-16 — My Story по всем играм (HUB-51)

- Согласовано название **My Story**; композиция сохраняется, наполнение
  переключается с выбранной игры на общий путь игрока.
- Общие время/игры/подтверждённые ачивки, Timeline с названиями разных игр,
  коллаж и просмотр существующих сохранённых кадров. Home и адаптеры отдельно.
- Возвращение на вкладку сохраняет последнее место: без сброса Games в корень;
  режим Apps и внутренний путь адаптера сохраняются. B остаётся переходом вверх.
- Полная галерея и новые источники снимков остаются следующими блоками.
  Native/ARM, целевые тесты и QML smoke прошли; установлено и просмотрено
  на Odin/Flip. Проверены возврат между вкладками, снимки разных игр и история;
  базы целостны, новых игровых сессий и QML-ошибок нет. Приёмка владельцем отдельно.

[План и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB51_PLAYER_JOURNEY.md).

## 2026-10-16 — Overview становится общим дневником игрока

Историческая фиксация решения до HUB-51. Последующее уточнение выше сохраняет
композицию HUB-50 и заменяет её наполнение; этап обсуждения уже завершён.

Владелец изменил назначение Overview: общий путь и достижения по всем играм,
без привязки к выбранной игре. Предыдущая композиция HUB-50 и предложение
добавить в неё запуск/Resume больше не являются целевым решением.
Горизонтальная Timeline и стиль коллажа сохраняются; новый состав и компоновку
сначала обсуждаем. На устройствах пока прежний HUB-50: этот проход только
фиксирует решение, новая глобальная история ещё не реализована.
[Актуальная концепция и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB51_PLAYER_JOURNEY.md).

## 2026-10-16 — Игровой дневник Overview и горизонтальная Timeline (HUB-50)

Установлен на Odin/Flip универсальный Overview: коллаж из трёх наклонённых рамок,
общее записанное время, полный счётчик сессий и последний запуск; снизу —
последние события. Timeline идёт слева направо, с ранними событиями слева и
новыми справа, отдельными отметками на линии и компактными карточками.
Новые игры получают тематическое пустое состояние без выдуманной истории.
Исходная история ограничивает кэш последними 50 событиями; общий счётчик
считает все сессии текущего Trainer. Полная галерея Screens и live RA-снимки
остаются отдельными задачами. Широкая единая рамка заменена по замечанию
владельца; пока реальный снимок один, две задние рамки декоративные.
Native/ARM, history, 23 experience-проверки и QML smoke прошли; просмотрены
реальные кадры обеих тем и заполненная лента, проверены переходы/возврат.
Базы целостны, новых игровых сессий нет, QML-ошибок нет. Приёмка владельцем
остаётся отдельно; #202–204 не закрыты. Далее обсуждение Screens.
[Согласованная композиция, границы и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HUB50_OVERVIEW.md).

## 2026-10-16 — Менее заметные подсказки внизу экрана

Нижняя полоса управления стала спокойнее: яркие объёмные подложки заменены
тонкими контурами с лёгкой заливкой, подписи приглушены. Сохранены читаемый
размер, прежние места и зоны касания. Форма ушек и основная композиция прежние.
Подпись закрытого Y сокращена до Recent / ★ с тёмной звездой и тем же размером
шрифта, что у Quick Apps. В открытой панели название Favorites сохранено.
Аватар слева сверху увеличен примерно на 22%, имя сохраняет адаптивный размер.
Native/ARM сборки прошли; установлено на Odin/Flip, обе темы просмотрены.
Целостность базы, отсутствие новых игровых сессий и QML-ошибок проверены.
Следующее уточнение: аватар и имя сдвинуты вправо на 4 единицы интерфейса.
Уточнение также собрано, установлено на Odin/Flip и проверено по снимкам.
[Детали](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK48_FOOTER_HINTS.md).

## 2026-10-16 — Звёздочки избранного в Games (GAMES-47)

По уточнению владельца вместо пункта Select добавлены прямые звёздочки:
в углу карточки Wheel/List и на обложках Shelves/Grid. Касание отмечает
конкретную игру, L3 переключает выбранную. Золотая звезда обозначает избранное.
Используется прежнее поле favorite библиотеки, общее с панелью Y и коллекциями;
повторное действие снимает отметку. Выбор игры и история не меняются.
Фоновая атомарная запись сохраняет прочие метаданные, ошибки не выдают
несохранённое состояние за успешное. Форма панелей сохранена.
Установлено на Odin/Flip. Native/ARM, 27 + 19 тестов и UI smoke прошли;
проверены реальные касания, заполненный Favorites и сохранение после перезапуска.
Звезда в Wheel/List находится слева от крайнего правого значка платформы.
Тестовые отметки сняты, сессии и игровые данные сохранены. Физический L3 и
приёмка владельцем отдельно. [Доказательства и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES47_FAVORITE_STARS.md).

## 2026-10-16 — Название ушка Recent / Favorites

Владелец визуально принял панель из `cd1fb9c`. Закрытое ушко Y переименовано
в Recent / Favorites, чтобы обозначать оба списка. Длинная подпись помещается
за счёт подстройки шрифта; форма, размеры и анимация панели сохранены.
ARM-сборка прошла, обновление установлено на Odin/Flip и проверено по реальным
кадрам обеих тем. Ошибок QML нет, игровые данные и сессии сохранены.
[Проверка и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES45_DRAWER_FAVORITES.md#уточнение-владельца--название-ушка-16-октября-2026).

## 2026-10-16 — Избранное внутри прежней панели Y

В Recent games добавлен второй источник — Favorites. Переключение находится
внутри панели: касание названия или L2/R2. Сохранены форма корпуса, скаты,
высота и анимация; карточки по четыре в ряд. Пустое избранное оформлено лёгкой
подписью со звездой. У каждого списка сохраняются выбор и прокрутка.

Используются существующие favorite-метаданные всей библиотеки; новый редактор
отметок не добавлялся. Выбор игры меняет Home без запуска и не трогает историю.
Удаление отметки не подставляет другую игру под A; недоступный файл отмечается
на карточке. Исправлен возврат к сохранённой игре при обновлении старого состояния.

Native/ARM сборки, 26 тестов и целевые Games/Home UI smoke прошли. Одинаковая
сборка установлена на Odin/Flip: проверены реальные кадры, переключение и возврат,
целостность данных и хеши процессов. Реальное избранное на устройствах пустое;
заполненный список и 100+ записей проверены фикстурами, не выдаются за ручную
приёмку. Физический ввод и визуальная приёмка владельцем остаются отдельно.
Продолжение Games после `06e7648`; автоматические коллекции и настройки отложены.
[Реализация и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES45_DRAWER_FAVORITES.md).

## 2026-10-16 — Games: добавление в коллекцию из Select

Реализована компактная всплывашка Add to collection: выбор ручной коллекции
или создание новой с выбранной игрой. Видны число игр и галочка принадлежности;
повторное добавление не удаляет игру и не создаёт дубль. Создание сохраняется
после имени и подтверждения; отмена оставляет коллекции без изменений.
Длинный список прокручивается, нижние действия всегда доступны. Меню Select
теперь тоже прокручивается касанием. Автоматический редактор остаётся отложенным
до специального раздела настроек; это реализация сценария из `8cc04e5`.

Native/ARM сборки, 23 теста и UI smoke прошли. Установлено на Odin/Flip:
проверены реальные кадры, прокрутка/нажатия удалённым указателем, открытие формы
и отмена; хеши процессов совпадают, ошибок QML нет, игровые сессии не изменились.
Сохранение и повторное чтение проверены автоматическими тестами; пользовательские
коллекции на устройствах при проверке не создавались. Визуальная приёмка владельцем
и физические органы управления остаются отдельно.
[Сценарий, проверки и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES44_COLLECTION_PICKER.md).

## 2026-10-16 — Коллекции: простой сценарий добавления, автоматические позже

Согласовано: Select на игре → «Добавить в коллекцию» → всплывающее окно,
в котором можно выбрать ручную коллекцию или создать новую с выбранной игрой.
Это заменяет предложенный отдельный полноэкранный редактор в текущем блоке.
Автоматические коллекции будут создаваться и редактироваться в специальном
разделе настроек; правила и связанные требования #199 отложены до этого блока.
Существующие коллекции сохраняются. Изменена только документация: новый сценарий
не объявляется реализованным или установленным, проверки устройств не проводились.
[Зафиксированный сценарий и границы](docs/SERIES_COLLECTIONS.md).

## 2026-10-16 — Games: Grid со скриншотами

Добавлен четвёртый вид библиотеки — Grid: 5–6 карточек в ряд, вертикальная
прокрутка, рамки по настоящим пропорциям скриншотов и подписи снизу. Выбранная
игра подсвечена; при отсутствии скриншота используются фон и название/логотип.
Растянутые плашки с пустыми полями отменены по уточнению владельца.
R3 переключает Wheel → List → Shelves → Grid; сохраняются выбранная игра,
фильтры, прямой запуск и контекстные действия.

Native/ARM сборки, 20 тестов модели и UI smoke прошли. Установлено на Odin/Flip:
просмотрены настоящие скриншоты и заглушки, подтверждены хеши работающих сборок,
целостность баз и неизменность игровых сессий. Ошибок QML нет. Приёмка владельцем
остаётся отдельно. Будущие настройки отображения — скриншоты/красивые названия,
подписи и состав элементов — записаны и отложены до очереди системных настроек.
[План, реализация и проверка](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES43_GRID.md).

## 2026-10-16 — Games: соседние платформы и коллекции

В выборе игр рядом с текущей платформой или коллекцией теперь видны предыдущая
и следующая. Текущий вариант выделен, соседние приглушены и нажимаются пальцем;
стрелки L2/R2 сохранены. Это заменяет одиночное название со счётчиком при большом
числе вариантов. Длинные названия ограничены шириной строки.

Native/ARM сборки и UI smoke прошли. Установлено на Odin/Flip, просмотрены реальные
кадры и переходы коллекций/платформ. Хеши работающих процессов подтверждены,
ошибок QML нет, базы и игровые сессии сохранены. Приёмка владельцем отдельно.
[Реализация и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES42_CONTEXT_HINTS.md).

## 2026-10-16 — Games: крупные обложки для небольших подборок

Полки подстраиваются под количество игр: до пяти — один ряд с увеличенными
обложками, от шести — два ряда по пять с вертикальной прокруткой. Одиночная
обложка расположена по центру; пропорции изображений сохранены. Даже при пустом
фильтре сама полка остаётся видимой. Это заменяет прежнее правило двух рядов
для любой подборки. Добавлен запас для подсветки увеличенной обложки сверху.

Собраны Native/ARM, UI smoke прошёл. Обновление установлено на Odin и Flip:
просмотрены реальные кадры одиночной обложки на обоих, пустого фильтра и его
сброса на Odin. Хеш работающей сборки подтверждён; база и игровые сессии
сохранены, ошибок QML нет. Визуальная приёмка владельцем остаётся отдельно.
[Реализация и проверка](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES40_SHELVES.md#уточнение-владельца--небольшие-подборки).

## 2026-10-16 — Games: обложки на полках и жанровые заглушки

Добавлен Shelves: пять обложек в ряду, два ряда на экране, вертикальная
прокрутка. Полки объёмные, в цвет корпуса; пропорции обложек сохраняются,
выбранная слегка выступает вперёд и подсвечивается. Название подписано под
обложкой, длинное у выбранной игры прокручивается с паузой.

R3 теперь последовательно переключает Wheel → List → Shelves; доступен
сенсорный переключатель и выбор через Select. Выбранная игра, контекст,
фильтры и Home сохраняются. List принят владельцем перед этой работой.

Подготовлены 18 цветных заглушек с крупными мотивами под маленький размер:
фэнтези, гонки, спорт, космос, головоломки, экшен и нейтральная группа.
Жанр берётся из метаданных, вариант закреплён за ID игры. Настоящая обложка
имеет приоритет. От подробных сцен и слишком пустых градиентов отказались
по уточнениям владельца; игровые адаптеры не изменялись.

Проверки: Native/ARM сборки, 19 тестов, UI smoke на трёх размерах, большая
библиотека, свайп без запуска и восстановление выбранной игры. Установлено
на Odin/Flip, просмотрены реальные кадры; игровые сессии сохранены, ошибок
QML/Canvas нет. В старой библиотеке часть поля image содержит скриншоты —
эти пользовательские метаданные не переписывались. Приёмка владельцем Shelves
остаётся; Grid — следующее отдельное согласование, #198 целиком не закрыт.
[Контракт, проверка и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES40_SHELVES.md).

## 2026-10-16 — Games: постраничный список и переключение R3

Добавлен List с общей принятой витриной Wheel справа. Слева — семь строк на
страницу, тонкие разделители и лёгкая светящаяся рамка выбора без заливки.
Платформа подписана справа в строке. Вверх/вниз выбирают игру, влево/вправо
крестовиной или левым стиком перелистывают страницу; доступны свайп и стрелки.
R3 переключает Wheel/List, нижняя подсказка нажимается пальцем. Верхний
переключатель и первоначальная кнопочная плашка отменены по уточнениям владельца.

Вид сохраняется отдельно для платформы/коллекции текущего Trainer. Переключение
сохраняет выбранный Adventure ID, Home, фильтры и прежний прямой запуск A.
Native/ARM сборки, 17 тестов и UI smoke прошли: большая библиотека, восстановление
состояния, защита от действий сквозь панели, R3 виртуального геймпада, сенсорная
подсказка, свайп без запуска, страницы и три размера экрана.
Установлено на Odin/Flip; реальные страницы, переходы влево/вправо, сохранение
игры при смене вида и оформленная Kirby проверены. Ошибок QML/Canvas нет,
игровые сессии сохранены. Физическая/визуальная приёмка владельцем остаётся;
Shelves/Grid — следующие согласования, #198 целиком не закрыт.
[Контракт, доставка и границы проверки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES39_LIST.md).

## 2026-10-16 — Games: колесо и оформленная витрина игры

Сохранены крупное колесо логотипов и золотой кристалл выбора. Убрана повторная
строка платформы/Search/Filter. Справа — увеличенные метаданные с тонкими
разделителями слева от скриншота, пропорциональная объёмная рамка справа.
Описание начинается под метаданными, обтекает изображение и продолжается
на всю ширину. Название занимает одну строку; длинное плавно прокручивается
после паузы. Прежняя пиктограмма платформы — в углу без подложки.

Установлено на Odin/Flip. Native/ARM сборки, 14 тестов библиотеки и UI smoke
в трёх размерах прошли. На реальных оформленных играх проверены композиция,
прокрутка длинного названия и ручная прокрутка содержимого; ошибок QML/Canvas
нет, игровые сессии сохранены. Визуальная и физическая приёмка владельцем,
реальное видеопревью и следующие виды браузера остаются отдельными этапами.
[Контракт, доказательства и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES38_WHEEL.md).

## 2026-10-16 — более широкие карточки платформ

Обложки платформ в Games переведены с 2:3 на 3:4, промежутки сужены.
На Odin и Flip при текущем масштабе помещаются шесть обложек; нижний отступ
и шесть круглых коллекций сохранены. Сборка установлена на обе портативки,
реальные кадры просмотрены. Native/ARM сборки и UI smoke в трёх размерах
прошли; ошибок QML/Canvas нет, игровая история сохранена.
[Изменение и доказательства](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES36_ROOT.md). Прежнее соотношение 2:3
заменено; окончательная визуальная приёмка — за владельцем.

## 2026-10-16 — Games: круглые коллекции и обложки платформ

Home временно принят владельцем. Корень Games объединяет шесть круглых
иллюстрированных коллекций с подписями и одну ленту вертикальных платформ 2:3.
Количество платформ адаптивное (на Odin/Flip сейчас шесть); тонкий разделитель,
компактный нижний отступ и стрелки только в доступных направлениях прокрутки.
Search на корне убран. Это заменяет промежуточные прямоугольные коллекции
и варианты сетки платформ; существующее колесо игр пока сохранено.

Вход в платформу/коллекцию прямой, Back возвращает выбранную карточку,
прокрутки независимы. Просмотр не меняет Home и историю запусков.
Native/ARM сборки, 13 тестов библиотеки и UI smoke в трёх размерах прошли.
Установлено на Odin/Flip; реальные кадры, стрелки и вход/возврат проверены,
игровые сессии сохранены. Окончательная визуальная приёмка — за владельцем.
[План, проверки и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/GAMES36_ROOT.md). Четыре вида браузера,
новый редактор коллекций и остальные экраны остаются следующими этапами.

## 2026-10-16 — ровные отступы профиля на корпусе

Аватар с именем получил больше воздуха: равные отступы от верхней/левой
кромки и нижнего края панели; по уточнению владельца кружок увеличен с
промежуточных 32 до 36. Короткий ник крупнее, длинный подстраивается по
ширине, имя из двух слов располагается в две строки. Блок имени центрирован
по аватару, геометрия общей рамки сохранена. [Уточнение QUICK-34](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK34_PROFILE_HOME.md).
Native/ARM сборки и Home UI smoke прошли. Установлено на Odin/Flip;
реальные кадры и открытие профиля проверены. Игровые сессии сохранены,
ошибок QML нет. Окончательная визуальная приёмка — за владельцем.

## 2026-10-16 — профиль на корпусе и объёмная карточка Home

[QUICK-34](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK34_PROFILE_HOME.md): аватар и имя Fluxer вместо логотипа,
карточка собственного профиля по касанию, ключ редактирования имени/аватара/
описания, доступность и текстовый статус через провайдера. Home получил
слегка уменьшенную карточку с объёмной кромкой/тенью и пять новых пейзажей
по палитрам корпуса. Значок X правее; нижние подсказки X/Y скрыты, управление
и ушки сохранены. Заголовок Activity убран, друзья и уведомления подняты.
Native/ARM сборки, 138 тестов Social и Home UI smoke прошли. Профиль
повторно использует существующий редактор; ошибки и устаревшие ответы
провайдера проверены на управляемом транспорте. Установлено на Odin/Flip;
реальные кадры Home и профиля просмотрены, редактор/клавиатура/отмена
проверены удалённо, игровые сессии сохранены. Реальная запись профиля и
физическая/визуальная приёмка владельцем остаются отдельно.

## 2026-10-16 — лёгкие подсказки подразделов и четыре Recent games

[Реализация `eb3f77f`](https://github.com/EriArk/TrainerOS/commit/eb3f77f).

[QUICK-32](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK32_NAVIGATION_RECENTS.md): убрана общая подсказка L1/R1;
отдельные L2/R2 со стрелками без подложек обрамляют ряд подразделов. На Home
подсказок нет, само переключение блоков сохранено; освободившийся верхний
отступ отдан содержимому Home. Recent games вмещает четыре
уменьшенные карточки, высота панели сокращена с 188 до 162.
Native/ARM сборки и Home UI smoke прошли, QML-ошибок нет. Установлено на
Odin и Flip; реальные кадры просмотрены, X/Y и меню проверены удалённо,
касания новых L2/R2 проверены на Odin. Игровые сессии сохранены. Физическая
и окончательная визуальная приёмка владельцем остаются отдельно.

## 2026-10-16 — единый корпус панелей X/Y и вертикальное раскрытие

[Реализация `f798f24`](https://github.com/EriArk/TrainerOS/commit/f798f24).

[QUICK-31](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK31_VERTICAL_PANELS.md): нижние углы экрана при раскрытии
прямые; Recent games получил тот же скос и корпус, что Quick Apps, без верхней
полосы, с прежними карточками. Ушки сначала уходят вниз, затем панель
поднимается сразу полной ширины. Горизонтальное растягивание удалено.
Проверки исходника и покадровой последовательности прошли. Установлено на
Odin/Flip, реальные кадры обеих панелей и ушек просмотрены, переходы/выбор/
меню проверены удалённо. QML-ошибок нет; физическая и окончательная визуальная
приёмка владельцем остаются отдельно.

## 2026-10-16 — Quick Apps: группы и скос экранной рамки

[Реализация `6534a4d`](https://github.com/EriArk/TrainerOS/commit/6534a4d).
[Ушки, скрытие иконок и финальная доставка `0f7ccd4`](https://github.com/EriArk/TrainerOS/commit/0f7ccd4).

[QUICK-30](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK30_GROUPED_PANEL.md): панель продолжает нижний корпус во
всю ширину, с внутренним скосом вместо диагональных верхних срезов. Избранные
неподвижны и ограничены шириной; запущенные вне избранного отделены и
прокручиваются отдельно. Запущенные избранные не дублируются. Центрирование,
чистые иконки и сложенные ушки сохранены. Старые избранные сверх лимита
не удаляются. AppsTests и Home UI smoke прошли. Установлено на Odin/Flip:
просмотрены реальные иконки и стыки рамки, проверены выбор/меню/возврат;
QML-ошибок нет. Смешанные группы/прокрутка проверены на fixtures, физическая
и окончательная визуальная приёмка владельцем остаются отдельно.
Дополнительно исправлены фрагменты иконок на сложенном ушке; для этого
добавлена и пройдена UI-проверка. По уточнению владельца тени остаются только
у ушек, надписи центрированы, светлая линия по левому контуру X убрана.

## 2026-10-16 — Quick Apps: чистая раскрытая панель

[Реализация `17fe848`](https://github.com/EriArk/TrainerOS/commit/17fe848).

Уточнение [QUICK-29](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK28_SHARED_DRAWER.md): верхняя полоска и «X Quick Apps»
скрыты в раскрытом виде, иконки центрированы. Сложенное ушко и Y сохранены.
Высота уменьшена за счёт заголовка, прокрутка длинного ряда остаётся.
UI-прогон прошёл, установлено на Odin/Flip без QML-ошибок. Окончательная
визуальная приёмка владельцем отдельно.

## 2026-10-16 — Quick Apps возвращён к общей панели Recent games

[Реализация `9c57006`](https://github.com/EriArk/TrainerOS/commit/9c57006).

[QUICK-28](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK28_SHARED_DRAWER.md): отдельный центральный док отменён
владельцем. X использует ту же панель и раскрытие из ушка, что Y, с меньшей
высотой под один ряд иконок. Подложки, гнёзда и подписи убраны; выбор обозначен
тонким подчёркиванием. UI-прогон прошёл, установлено на Odin/Flip без QML-ошибок;
визуальная приёмка владельцем отдельно.

## 2026-10-16 — Quick Apps ещё ниже

[Реализация `a63ff95`](https://github.com/EriArk/TrainerOS/commit/a63ff95).

Уточнение [QUICK-27](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK26_COMPACT_PANEL.md): высота 68 вместо 96,
кнопки прежнего размера; названия приложений убраны, включая footer.
Убрана отдельная строка и сокращены отступы. UI-прогон прошёл, итоговая сборка
без подписей установлена на Odin/Flip; QML-ошибок нет, история игр сохранена.
Окончательная визуальная приёмка владельцем отдельно.

## 2026-10-16 — компактная панель Quick Apps

[Реализация `4a4f68c`](https://github.com/EriArk/TrainerOS/commit/4a4f68c).

[QUICK-26](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK26_COMPACT_PANEL.md) заменяет отклонённый владельцем
массивный QUICK-25: панель примерно на треть ниже, кнопки плотнее и в цвет
корпуса, посадочные места неглубокие, одна подпись выбранного приложения.
Скаты и кромка связывают её с нижней рамкой. Сборки/UI-прогон прошли,
версия установлена на Odin/Flip. Просмотрены панели с пятью/шестью избранными,
проверены выбор, меню/возврат и X/Y. QML-ошибок нет; история игр сохранена.
Окончательная визуальная приёмка владельцем отдельно.

## 2026-10-16 — Quick Apps: кнопки внутри панели корпуса

[Реализация QUICK-25 `6be0995`](https://github.com/EriArk/TrainerOS/commit/6be0995).

[QUICK-25](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK25_CHASSIS_PANEL.md): полка с отдельными иконками заменена
цельной панелью с утопленными объёмными кнопками. Она растёт высотой от нижней
рамки по центру; материал и цвет общие с корпусом. Размер по содержимому,
прокрутка и подписи сохранены. Ушки и исправленная Y остаются прежними.
Установлено на Odin и Flip, просмотрено с пятью и шестью настоящими избранными.
UI-прогон 960/1080p и удалённые проверки выбора/меню/возврата прошли без QML-ошибок.
Визуальная приёмка владельцем и физические кнопки остаются отдельно.

## 2026-10-16 — центральный док Quick Apps и перекрывающиеся ушки

[Реализация QUICK-24 `8ff382e`](https://github.com/EriArk/TrainerOS/commit/8ff382e).

[QUICK-24](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK24_OVERLAP.md): Quick Apps поверх жёлтого Recent games справа,
с увеличенным наложением и без лишних скатов. X раскрывает компактную полку
по центру снизу по концепции старого Mac OS: настоящие иконки, индикаторы
работы и ширина по содержимому. Док вырастает из корпуса, использует его материал
и цвет; стеклянная копия исключена. Y сдвинута внутрь, ушки чуть шире. Это заменяет не принятую геометрию QUICK-23
и промежуточный вариант с жёлтым поверх.
Установлено на Odin и Flip, проверено с пятью и шестью настоящими избранными.
UI-прогон 960/1080p и удалённая проверка управления прошли, QML-ошибок нет.
Просмотрены детали ушек: круглая Y помещается внутри; история игр сохранена.
Физические кнопки и окончательная визуальная приёмка владельцем — отдельно.

## 2026-10-16 — компактные объёмные ушки слева

[Реализация `aba0a56`](https://github.com/EriArk/TrainerOS/commit/aba0a56).

[QUICK-23](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK23_LEFT_HANDLES.md): Recent games и Quick Apps теперь рядом
слева на окантовке экрана, примерно на треть меньше. Добавлены округлые скосы,
круглые Y/X, блики и мягкие тени. Y жёлтое, X подстраивается под цвет корпуса.
Это заменяет размещение X справа из QUICK-22; размеры открытых панелей сохранены.
Установлено на Odin и Flip; Home smoke 960/1080p прошёл без QML-предупреждений.
Новые области касания и переходы X/Y проверены удалённым вводом на обоих
устройствах. История игр сохранена. Физические кнопки и визуальная приёмка
владельцем остаются отдельно. Объёмный стиль закреплён в визуальном контракте.

## 2026-10-16 — Quick Apps как зеркальная пара Adventures

[Реализация `7d5ab7a`](https://github.com/EriArk/TrainerOS/commit/7d5ab7a).

[QUICK-22](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/QUICK22_MIRRORED_DRAWER.md): X теперь открывает компактный
горизонтальный ряд приложений справа, на том же корпусе и анимации, что Y.
Оба закрытых ушка укорочены симметрично; Quick Apps ниже в раскрытом состоянии.
Вертикальный док и сужение экрана заменены. Сохраняются настоящие иконки,
запущенные приложения, контекстное меню и глобальные X/Y.
Установлено на Odin и Flip: один Release-бинарник, 22 проверки оболочки и
7 проверок приложений прошли; визуальный прогон 960/1080p — без предупреждений.
На обоих устройствах проверены X/Y, касания и закрытие удалённым вводом;
на Odin — меню приложения, на Flip — безопасная пустая панель. Ошибок QML нет,
история игр сохранена. Физическое управление и просмотр владельцем остаются
отдельной приёмкой; полный объём #226/#227 этим не закрывается.

## 2026-10-16 — Home: люди, лёгкие уведомления и L2/R2

[Реализация `6f63929`](https://github.com/EriArk/TrainerOS/commit/6f63929).

[HOME-21](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME21_PEOPLE_ACTIVITY.md): четыре недавних собеседника/партнёра
с никами вместо аватаров групп и каналов; уведомления стали лёгкими текстовыми
строками. L2/R2 переключают три блока Home, пропуская пустые. В универсальной
карточке больше описания, крупнее коллаж; отметки соединений перенесены к
платформе над названием без чипа. Цветные чипы метаданных сохранены. Адаптер
Emerald не переработан. История общения/совместной игры используется повторно,
без нового хранилища и без автоматических сообщений или запросов дружбы.

Установлен на Odin и Flip: один Release-бинарник, 22 проверки поведения и Home
smoke 960/1080p прошли. Живые экраны и три последовательных перехода блоков
проверены удалённым вводом на обоих устройствах. Ошибок QML нет, история игр
сохранена. Физические кнопки и финальный просмотр владельцем — отдельная приёмка.

## 2026-10-16 — универсальная карточка Home

[HOME-20](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME20_GENERIC_CARD.md): достижения выбранной игры перенесены
вниз карточки, коллаж Screens — вправо вверх, описание стало уже. Добавлены
чипы с числом игроков, годом, жанром и пиктограммами доступных режимов
мультиплеера. Число игроков берётся из каталога; сеть — из допуска установленного
runtime. Неизвестные сведения не подменяются догадками.
После просмотра владельцем добавлены пять наград в ряд с подписями, увеличенная
круглая Start без буквы A, коллаж с равными отступами, разноцветные чипы и
оригинальные пиктограммы видов мультиплеера.

Изменение относится только к играм без адаптера. Адаптеры сохраняют свою
композицию; Pokemon Emerald пока без переделки. Поддержаны компактная высота,
точный фокус и возврат из Screens/RA. Прежняя общая лента достижений заменена
на выбранную игру только в универсальной карточке.

Прошли 21 Experience-тест и Home smoke 960/1080p с `qmlWarnings=0`.
Release установлен на Odin и Flip; удалённо проверены реальный Home,
Screens/возврат и сохранность истории. Визуальная приёмка владельцем и
физический контроллер/TV отдельно. Полная галерея и новый multiplayer сюда
не входят; следующий экран ждёт просмотра Home.
[Реализация `20958d5`](https://github.com/EriArk/TrainerOS/commit/20958d5).


## 2026-10-16 — текущий Home установлен на Flip

- После возвращения Flip онлайн обновлена Armada и подтверждена перезагрузка.
- Перенесён тот же проверенный бинарник HOME-19, что на Odin, без пересборки.
- Сохранены настройки и история; перед заменой сделаны резервные копии.
- На Flip проверены Home, переход по коллажу в Screens и возврат фокуса;
  визуальная приёмка владельцем остаётся отдельной.
- [Поставка и границы проверки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME19_THEME_BACKDROPS.md),
  [исходная реализация](https://github.com/EriArk/TrainerOS/commit/22a5c0c).


## 2026-10-16 — фон под тему и коллаж на Home

- Фон игровой карточки согласован с каждой из пяти цветовых тем и меняется на лету.
- Полупрозрачный скриншот в фоне временно отключён; захват и сохранённые кадры остаются.
- Карточка занимает около двух третей Home; аватары слева прокручиваются без уменьшения.
- Добавлен коллаж наклонённых рамок с сохранённым кадром или оформленным пустым состоянием.
  Касание и контроллер открывают Screens; возврат сохраняет фокус коллажа.
- Start/Resume/Return перенесено внутрь круглой A. Полная галерея остаётся отдельным этапом.
- Установлено и удалённо проверено на Odin: переход/возврат, темы, целостность
  истории. 19 Experience-тестов и Home smoke прошли; приёмка владельцем остаётся.
- [Реализация, проверенная сборка и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME19_THEME_BACKDROPS.md).


## 2026-10-16 — единый масштаб и фон игровой карточки

- Добавлены Display profile, размер 75–150% и сброс в Settings → Appearance.
  Размер текста, рамки и элементов меняется совместно, без перезапуска оболочки.
- Настройки сохраняются; выбранная строка остаётся доступной при увеличении.
- Фон игры ограничен всей игровой карточкой. Снаружи восстановлена бумага
  TrainerOS; круглая A, медальоны и оформление первого запуска сохранены.
- Исправлено наложение команды адаптера на прогресс.
- Установлено и удалённо проверено на Odin; сохранение процента, кнопки/стрелки,
  сброс и Home подтверждены. Flip отложен, настоящая TV-приёмка остаётся.
- [Реализация, проверенная сборка и границы](docs/DISPLAY_SCALING.md).


## 2026-10-16 — визуальная коррекция Home

- После отклонения первых снимков возвращены круглая объёмная A и красочный
  фон, оформлены начальные состояния без друзей и достижений.
- Скриншот игры снова полупрозрачно покрывает всю игровую карточку.
- Текстовые плитки RA заменены значками в круглых оправах; подключена необязательная
  provider-картинка, старый account-scoped кэш совместим.
- Установлено на Odin после обновления Armada; проверены настоящий Home и
  открытие/закрытие Recent games. Физическая и визуальная приёмка владельцем открыты.
- Работа теперь поэкранная с установкой и просмотром владельцем; Games ждёт,
  отделение адаптера отложено. [Evidence и состояние поставки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME17_VISUAL_DELIVERY.md).


## 2026-10-16 — каркас Home

- Home разделён на активность/чаты, недавние RA и витрину игры с одной общей
  кнопкой запуска. Generic-игры получают свою витрину без чужого адаптера.
- A открывает выбранный объект; B возвращает Home. Обновление списка не меняет
  назначение выбранной цели. Правый stick прокручивает активность без прочтения.
- Подтверждённый запуск сохраняет последнюю игру в Home при возврате на прежний
  экран. Ошибка запуска и гостевой checkpoint без локальной истории этого не делают.
- Исправлено ложное состояние запущенной игры после просмотра недавних.
- [Проверки и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/HOME16_FRAMEWORK_EVIDENCE.md): поставка на ПК,
  без объявления новой версии, готовности всех issues или установки на ARM.

## 2026-10-16 — общий каркас

- Пять основных разделов; GameHub объединяет общую информацию, RA, игровой
  адаптер и Lobby. Старые маршруты мигрируют без переписывания библиотеки/сейвов.
- Адаптер теперь добавляет одну именованную optional-вкладку со своими экранами.
  Pokémon получил меню из девяти экранов, независимое от переключения L2/R2.
- X открывает общий Apps-док, Y сохраняет Recent games; меню приложений доступно
  из любого раздела. Предпросмотр звонка больше не означает согласие ответить.
- Основная геометрия следует размеру окна; Apps-док растёт из нижнего правого
  угла рамки. Каталог Apps сохранён; Files/Browser/Crates пока только маршруты.
- [Evidence](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/CORE16_FRAMEWORK_EVIDENCE.md): проверено на ПК, устройство и
  физическая приёмка отдельно. Новые виды мультиплеера не добавлялись.

Изменения для подготовки постов, новостей и обновления сайта. Текущее состояние
всего проекта: [PROJECT_STATUS.md](PROJECT_STATUS.md).

Даты ниже — даты работы в репозитории, **не номера или даты публичных релизов**.
Публичная alpha ещё не выпущена. История до создания этого файла восстановлена
по коммитам `main` и документам функций; мелкие технические правки сгруппированы
по результату. Ссылки на коммиты — опорные изменения, а не полный список каждого
патча. Историческая функция могла быть позже заменена: такие переходы отмечены.

## 2026-10-16
## 2026-10-24 — разделение каталога TrainerOS и AbyssME (отдельная ветка)

- Later owner decision replaces the shared single-room quota: retain 32 TrainerOS
  listings and one independent AbyssME room per account. Read-only inspection of
  the deployed service exposed newer v1 meeting metadata missing from the initial
  PR; preserve it, including listing/session aliases and provider avatars. Pass
  22 local tests. PR #260 remains source-only; no service/device deployment.
- Добавлен приватный ответ бота на команды AbyssME: принятие объявления,
  конфликт с другой комнатой аккаунта и снятие публикации теперь различимы
  клиентом. Ответ привязан к аккаунту, комнате и конкретному запросу; это
  не подтверждение входа в комнату или видимости объявления. 19 локальных
  тестов пройдены; изменения остаются в PR #260, без обновления сервера.
- Подготовлен формат объявлений AbyssME v2 в существующем боте; прежний v1
  TrainerOS не изменён. Старый клиент не показывает v2-комнаты.
- Сохранена одна публичная комната на аккаунт для обоих приложений. Приложение
  закреплено за UUID комнаты, включая скрытые и закрытые записи; миграция базы
  сохраняет прежние записи и их владельцев.
- Пройдены 15 локальных тестов. [Контракт, проверки и откат](services/lobby-directory/ABYSSME_V2.md).
  Сервер и клиентские устройства не обновлялись; живой обмен остаётся проверкой
  перед внедрением, а не доказанным результатом этой ветки.

## 2026-10-19 — документация и согласованная архитектура (без новой функции в сборке)

- Уточнён ближайший объём реализации: основной каркас и затем каркас остальных
  разделов по принятому порядку; доводка всех видов мультиплеера сейчас не требуется.

- Согласованы 47 новых и 69 изменённых прежних issues: [реестр](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/ISSUE_RECONCILIATION_20261016.md),
  [единая карта экранов, управления и lifecycle](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/UX_CONTRACT_20261016_RU.md).
  В планах теперь пять основных разделов, GameHub с optional Adapter и Lobby,
  Social v3, Apps/Crates, новый Start и шесть Settings. Прежние противоречащие
  планы отмечены историческими; доказательства уже выполненной работы сохранены.
- Утверждён порядок: каркас → Home/Games/GameHub → Social/Lobby → Apps/системный
  блок. Записаны обязательное перечитывание плана/issues перед каждым этапом,
  вопросы владельцу при существенных развилках и соблюдение общего визуального
  стиля/логики. [Рабочая очередь](docs/ROADMAP.md#current-execution-queue).
- Документационный проход: без новой сборки, обновления устройств, закрытия issues
  или объявления beta. Installer поверх Armada остаётся первым форматом выпуска;
  AP01 overlay, shared-host Remote Play и фактическая приёмка остаются открытыми.

## 2026-10-15

- По отдельному поручению начата очистка обеих портативок: первоначальные
  архивы лишних игр удалены окончательно (603 файла на Flip, 36 на Odin).
  На Odin также убраны старые сборки, тестовые ROM-копии и дампы падений:
  освобождено около 16,2 ГиБ, каталог и оболочка проверены. На Flip подтверждено
  освобождение 62,4 ГиБ на SD, удаление старого ROM-архива и контейнера сборки;
  итог следующего этапа очистки не подтверждён из-за потери связи.
  Сейвы, история, BIOS, рабочие компоненты и последняя резервная сборка
  исключены из удаления; финальная сверка Flip остаётся открытой.
  Это заменяет описанное ниже хранение лишних игр в обратимом архиве.
  Отдельная коллекция ПК-игр на Odin пока не удалялась.

- Подготовлена [общая библиотека Flip/Odin](docs/MULTIPLAYER_TEST_LIBRARY_RU.md):
  77 игр на 27 платформах, обычно по 2–4 игры с упором на многопользовательские
  режимы. Образы, треки и необходимые сопутствующие файлы совпадают по SHA256;
  обе оболочки видят все 77 общих игр. На Odin сохранены ещё две установленные
  одиночные игры Vita. На Flip неофициальные Pokémon и лишние игры выведены
  из активного каталога в архив. Сейвы и история не перенесены между устройствами
  и не удалены; базы и списки игр зарезервированы. Геймплейные проверки не проводились.

## 2026-10-14

- После перезагрузки Flip установлена та же Apps-сборка и два вспомогательных
  компонента, что на Odin. Совпадение SHA256 и запуск подтверждены; расширенные
  проверки и дальнейшая работа отложены по просьбе владельца.

- Начат [AP01 блока Apps](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/APPS_EXECUTION_PLAN_RU.md): каталог установленных
  приложений, избранное, скрытие/восстановление по Trainer и управление обычными
  окнами через существующую сессию Gamescope. На Odin отдельно проверены KWrite
  и Dolphin: сворачивание сохраняет процесс, закрытие уважает несохранённые данные,
  перезапуск службы восстанавливает доступ к окну. Оболочка установлена на Odin.
  Отклонённый первый макет заменён сеткой из пяти настоящих иконок с подписями
  и коротким доком во внешней рамке. Квадратные объёмные кнопки без подписей
  сохранены, поля уменьшены, наружные углы и соединения со стенкой скруглены.
  **AP01 остаётся открытым:** отображение управления поверх приложения требует
  исправления. [Доказательства и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/APPS_AP01_EVIDENCE.md).
  Файлы/браузер не объявляются реализованными.

- [Apps](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/APPS_WORKSPACE_RU.md): добавлено требование скрывать ненужные
- [Apps](docs/APPS_WORKSPACE_RU.md): добавлено требование скрывать ненужные
  приложения; скрытие не удаляет установленное ПО. По предложению владельца
  обсуждается полноэкранный запуск с закрытием/сворачиванием вместо прежних
  больших окон с рамкой. Тяжёлый оконный механизм не выбран; реализации пока нет.

- [План Apps](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/APPS_WORKSPACE_RU.md) дополнен встроенным браузером в выборе
- [План Apps](docs/APPS_WORKSPACE_RU.md) дополнен встроенным браузером в выборе
  L2/R2. Загрузки должны продолжаться при переходах и отображаться в общих
  Downloads. Требуются легковесное полноценное ядро без Google-сервисов,
  минимальный UI с вкладками/закладками/историей; многопоточная загрузка желательна.
  Это требования: выбор движка и реализация ещё не начаты.

- В план добавлена [основная вкладка Apps](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/APPS_WORKSPACE_RU.md): меню
- В план добавлена [основная вкладка Apps](docs/APPS_WORKSPACE_RU.md): меню
  приложений, раскрывающаяся справа панель избранных и запущенных с анимацией,
  файловый менеджер по L2/R2 на готовой легковесной основе и почти полноэкранные
  всплывающие окна с рамкой TrainerOS. Зафиксированы требования; реализация,
  выбор файлового менеджера и оконного механизма ещё не начаты.

- Уточнён формат первой ранней беты: [установщик поверх Armada](docs/EARLY_BETA_INSTALLER_RU.md)
  вместо собственного образа ОС. Нужны запуск ярлыком, автоматическая подготовка,
  установка и настройка, определение ОС на microSD или во внутренней памяти,
  отзывчивый интерфейс и понятные инструкции. Целевой охват — любые Armada-портативки;
  образ и SteamOS/Bazzite больше не являются условиями первого выпуска.
  Это изменение плана: реализация не начата, ожидаются следующие пункты владельца.

- Подготовлен [кандидат Remote Play для нескольких гостей](docs/REMOTE_PLAY_GROUPS.md)
  с одним кодировщиком и независимыми P2/P3/P4. Рабочая ветка без установки:
  парная приёмка не пройдена из-за ограничения Iris Flip; системная поставка
  исправления нужна перед завершением шага. ARM 8/8, транспорт 10 проверок,
  media 4/4; локальный первый клиент — 285/285 кадров. Первый IDR сохраняется
  до подключения получателя; обычные I-кадры не считаются точкой входа в поток.
  Исправлена перестановка снимков перед командами в очереди Fluxer, добавлена
  регрессия. Odin требует восстановления после нестабильной работы SSH.
  Установленные сборки прежние; несколько гостей не объявлены готовыми.

- [Возврат гостя в Remote Play](docs/REMOTE_PLAY_LOBBY.md#повторный-вход-без-перезапуска-хозяина--14-октября-2026)
  подключён к существующим Lobby options / Join game now. После выхода или
  потери соединения гость может занять P2 заново; игра хозяина не перезапускается.
  Сохраняется подготовка текущей игры гостя. Устаревшие сообщения не получают
  новый допуск и не отзывают его. На Flip/Odin через живой Fluxer проверены два
  возврата, включая остановку гостевого транспорта, и запрет новых подключений.
  PID/start-time хозяина и запуск комнаты сохранились. ARM 7/7; обычная сборка
  установлена на обеих. Проверка использовала настоящие службы через проверочный
  клиент; физический ввод, WAN и исправление известной полосы Iris остаются открыты.

- Уточнена граница публичной ранней беты: Remote Play использует прямой P2P,
  зрительская трансляция — Fluxer. Собственный TURN/VPS и тяжёлый медиатрафик на
  сервере владельца не требуются. Сложные NAT/двойные и тройные роутеры отложены
  и не блокируют бету. Подготовленная ветка выдачи TURN-доступа отменена до
  установки; бот каталога не изменён. Публичная бета ещё не выпущена.

- [Прямой Remote Play](docs/REMOTE_PLAY_LOBBY.md): публичный STUN обнаруживает
  внешний адрес, Fluxer передаёт данные соединения, игровой поток идёт P2P.
  Добавлен готовый Trickle ICE: молчащий STUN больше не задерживает доступную
  локальную связь. Оболочка и helper установлены на Flip/Odin; девять транспортных
  проверок, ARM 7/7 и парный цикл через живой Fluxer пройдены. Разные внешние сети
  и физическая приёмка этим не подтверждены; известная полоса Iris сохраняется.

- [Remote Play через лобби](docs/REMOTE_PLAY_LOBBY.md): добавлены выбор способа
  игры, частное согласование соединения через Fluxer и общий организатор запуска.
  Игра остаётся только у хозяина; клиент гостя не требует ROM и не записывает
  чужую игру как локальный прогресс. Подготовка переиспользует защиту текущего
  сохранения. Выход гостя освобождает P2, сохраняя игру хозяина и комнату.
  Парный цикл проверен на Flip/Odin через живые службы; обычная оболочка и
  минимальный комплект установлены на обеих портативках. ARM CTest — 7/7,
  экраны лобби после установки просмотрены. Это первый маршрут на двух
  участников, не закрытие L07; WAN/TURN, reconnect, системный Iris и физическая
  приёмка сохранены в плане. Прежний статус «signaling только в стенде» заменён.

- [Автоматическое соединение Remote Play](docs/REMOTE_PLAY_TRANSPORT.md#автоматическое-соединение-и-шифрованный-путь--14-октября-2026):
  добавлен отдельный адаптер готовой libdatachannel для существующих пакетов
  Moonlight. Адреса согласуются автоматически, свежие ключи передаются внутри
  шифрованного канала; произвольные назначения и подмена соединения запрещены.
  Семь проверок границ прошли на ARM. Парный стенд Flip/Odin проверил видео,
  звук, обратный ввод и штатное закрытие. Это кандидат сетевого пути, доставленный
  отдельно от обычной оболочки; кнопка лобби, TURN/WAN и полная L07 остаются открытыми.

- [Допуск лобби и устойчивый P2](docs/REMOTE_PLAY_TRANSPORT.md#допуск-лобби-и-устойчивый-p2--14-октября-2026):
  разрешение привязано к месту/роли/поколению и отзывается при уходе гостя. Добавлена
  временная настройка портов RetroArch через общий защищённый запуск; чужой pad
  не сдвигает P2. Общие hotkeys гостя не закрывают игру.
- Исправлена прежняя неполная защита оболочки: настоящий удалённый pad SDL называл
  Xbox One S Controller. Теперь shell, bridge и клиент проверяют также имя ядра.
  Обычная сборка и bridge доставлены на Flip/Odin. Windows 2/2, ARM 3/3, IPC 7/7;
  P2, Home/отзыв и удаление гостя проверены на паре. Полный Remote Play не завершён.
- При завершении потока обнаружен сбой освобождения буферов Gamescope. Он отдельно
  ограничивает прежнее утверждение «уход гостя сохраняет игру»: до исправления
  возможна более поздняя гибель графической сессии. [Исправление](docs/GAMESCOPE_CAPTURE_LIFECYCLE.md)
  переиспользует готовую коррекцию указателей и сохраняет `assert`. Companion и
  неблокирующий захват установлены на обоих устройствах; Meson 78/78, четыре пути
  завершения/повторного захвата на каждом сохраняют игру и композитор. Системный
  RPM не заменён; после обновления основы требуется новый проверенный build.

- После перезапуска восстановлены Flip/Odin; подтверждены штатные видеодрайверы
  и сохранность установки Flip. Защита оболочки от гостевого геймпада и выбор
  звука Flatpak доставлены также на Odin.
- [Парный L07](docs/REMOTE_PLAY_TRANSPORT.md#восстановление-и-парная-игровая-проверка--14-октября-2026):
  отдельный P2 с Odin двигается в игре на Flip; реальный звук Sonic декодируется
  на госте. Показ оболочки хозяина отзывает ввод, возврат восстанавливает его
  после нейтрали; выход гостя сохраняет игру. Прежние неподтверждённые P2/звук
  теперь имеют отдельные доказательства. Физические кнопки/прослушивание открыты.
- Исправлена остановка дочернего видеозахвата при завершении сеанса. Финальный
  ARM CTest — 3/3; обе обычные службы работают, тестовые процессы и ключи убраны.
  Привязка к лобби, автоматические порты, постоянное исправление Iris и разные
  внешние сети ещё впереди; L07 не объявлен завершённым.

- В [стенд L07](docs/REMOTE_PLAY_TRANSPORT.md#игровой-ввод-и-аудио--14-октября-2026)
  добавлены отдельный Inputtino-геймпад, разрешение ввода только для активной
  игры, отпускание кнопок по таймауту и защита Home от гостевого контроллера.
  Сетевые состояния дошли до kernel input на Flip; выход гостя сохранил игру.
- Добавлены захват выбранных аудиопотоков игры и гостевой PulseAudio-вывод.
  Исправлена общая привязка аудио Flatpak через точное пространство PID.
  Выбор потока проверен, ненулевой звук игры ещё не подтверждён.
- Оболочка с защитой ввода и audio selector установлены на Flip. Windows
  core/diagnostics — 2/2; допуск геймпада — 23 проверки, audio identity — 3.
  Финальная проверка P2/звука/живого отзыва и пересборка fixture остановлены
  зависанием Flip на дисковом I/O; тестовая игра штатно закрыта. Odin недоступен
  после предыдущего сбоя. Восстановление, проверка установок после reboot и
  полный цикл лобби остаются открытыми; L07 не объявлен завершённым.

- Исправлены [полный кадр Flip и аппаратный запрос IDR](docs/ARMADA_IRIS_ENCODER.md):
  использован готовый upstream-патч Linux и небольшая правка видимых размеров.
  Временные модули проверены на Flip/Odin; после потери целого кадра поток
  восстановился без перезапуска. Игра на экране Odin показана без нижней полосы.
- Добавлены воспроизводимая сборка закреплённого видеомодуля, проверка геометрии/
  реального IDR и сценарий потери целого кадра в сетевом стенде. ARM CTest — 2/2.
  Постоянное обновление образа не выполнено: возврат модуля прошёл на Flip,
  на Odin выгрузка зависла в ожидании IRQ и потребовала восстановления через
  перезагрузку. Это ограничение системной доставки остаётся открытым.

- Добавлен [парный стенд игрового стриминга L07](docs/REMOTE_PLAY_TRANSPORT.md#парный-стенд--14-октября-2026)
  из готовых Moonlight/Wolf-компонентов без установки полных приложений. Видео
  NES Pong с Flip показано на Odin без второй копии игры; отдельные проверки
  прошли для H.264/Opus, обратного тестового ввода и FEC при потере 44 пакетов.
- Исправлены потеря начального ключевого кадра из-за нумерации, владение буферами
  и продолжение обработки после ошибки расшифровки в используемом helper.
  Проверены 19 случаев конфигурации, 5 криптографических проверок и полный отказ
  медиа при неверном ключе на двух устройствах. Boost.Log исключён из стенда.
- Зафиксированы нерешённые аппаратные дефекты Flip: нижняя полоса/масштаб и
  отсутствие восстановления IDR. Игровые геймпады, звук игры, полный допуск,
  разные сети и интеграция лобби ещё впереди; этот результат не объявлен
  установленным Remote Play. Прежние L05/L06 остаются действующей поставкой.

- Уточнён [план L07 Remote Play](docs/REMOTE_PLAY_TRANSPORT.md): снята обязательная
  передача игрового видео через Fluxer Go Live. Вместо полных Moonlight/Sunshine
  изучены отдельная клиентская библиотека и готовые части игрового хоста.
  Добавлен воспроизводимый codec-probe: аппаратный H.264 encode/decode 720p60
  прошёл на Flip/Odin по 180 кадров. Это исследование и локальные измерения,
  не готовая сетевая функция; установленные приложения сохранены.

- Добавлен [L06: вход в работающую игру](docs/LOBBY_LIVE_JOIN.md): хозяин заранее
  разрешает вход в Lobby options, зритель с совместимой игрой нажимает Join game now.
  Подготовка гостя сохраняет обычное подтверждение сохранения/закрытия его игры;
  занятые места, прежние допуски и отключённое разрешение не запускают новый вход.
- Через живой Fluxer и штатный RetroArch relay проверен первый P2 после одиночного
  NES Pong, отдельное управление гостя, его выход и повторный вход. Процесс хозяина
  и положение P1 сохранились. Это одна внешняя сеть и удалённо поданный ввод;
  физическая приёмка и другие платформы остаются отдельно.
- Исправлены истечение готовой одиночной NetPlay-сессии через 75 секунд и отсутствие
  старых двухместных профилей в лобби. Проверки: 106 C++ на Windows/ARM и 50 UI,
  без предупреждений QML. Обычная сборка установлена и запущена на Flip/Odin.

## 2026-10-13

- На Flip/Odin установлен [L05: трансляция игры и зрители](docs/LOBBY_MEDIA.md) через существующий
  Fluxer/LiveKit: выбор потока без ROM/Ready, отдельный игровой звук, индикация
  говорящего по аккаунту, запрос «Хочу играть». Просмотр не выдаёт управление;
  остановка трансляции или игры сохраняет звонок. Публичное открытие лобби явно
  предупреждает об аудитории разговора, звонка и потоков.
- Исправлены сброс просмотра при открытии меню, пустое видео с программным Qt renderer
  и определение игрового звука Flatpak. Бот каталога поддерживает признак живого потока.
- Через живой Fluxer проверены синтетические видео/звук на двух портативках,
  реальные кадры RetroArch/FCEUmm, повторное открытие просмотра и закрытие эмулятора.
  Человеческая речь, гарнитуры, разные сети, тяжёлые сцены и полный публичный путь
  остаются в приёмке; новая реализация не закрывает весь мультиплеер.

- Добавлен [справочник возможностей Fluxer](docs/FLUXER_CAPABILITIES_RU.md)
  с проверенными источниками, состоянием интеграции TrainerOS и ограничениями.
  Для L05 закреплено использование готовых голоса/индикации/Go Live провайдера.
  Это документация и уточнение реализации, не доставка трансляций.

- На Flip/Odin доставлено восстановление лобби: та же комната и разговор после
  перезапуска, новое подтверждение членства, сброс Ready и старого разрешения
  запуска. Исключение/закрытие сохраняются; выход из лобби не завершает уже
  запущенную игру или звонок. Временные контакты ждут подтверждения восстановления.
- Приглашение повторяется до подтверждения доставки в исходные пять минут;
  отклонённое предложение не появляется снова. Порядок публикаций каталога
  переживает перезапуск хозяина. Через живой Fluxer проверены восстановление,
  исключение/закрытие и доставка после пропущенного первого сообщения.
- Установлены также подготовленные ранее привязки L01/L02, HUD/мини-чат L03,
  клавиатура и «Недавно вместе». Прежние записи ниже о недоставленной версии
  описывают ранние этапы этого дня и заменены этой поставкой. Полный игровой
  цикл, физический ввод/capture, разные сети и новая временная дружба через API
  ещё не приняты. Проверки L04: 217 C++ на каждой из Windows/ARM Linux,
  33 проверки лобби и 25 HUD без предупреждений QML.
  [Реализация, хеш сборки и границы](docs/LOBBY_RECOVERY.md).
- Перед проверками обе портативки обновлены штатным механизмом Armada до
  `20261012.fd0ed0f`; базы и загрузка проверены, Odin оставлен без звука.
  [Обновление ОС](docs/ARMADA_UPDATE_20261013.md).
- Тестовые Fluxer-аккаунты получили имена **Mika (Flip)** и **Ren (Odin)**,
  чтобы участников было проще различать на скриншотах.

- В исходниках появились кругляши игроков P1–Pn поверх игры: Fluxer-аватары,
  инициалы и существующие непрочитанные. Положение меняется перетаскиванием
  или через Home, сохраняется для Trainer и ограничивается экраном/TV safe area.
- Нажатие игрока открывает мини-DM с прежней историей, черновиком и общей
  клавиатурой. После отправки/Back управление возвращается игре. Смена процесса,
  аккаунта, адресата или потеря ввода не отправляют текст другому человеку.
- Пассивные значки используют одну поверхность с отдельными областями касаний;
  мини-чат использует общий игровой input lease и watchdog. На общей клавиатуре
  добавлена явная touch-кнопка Back с сохранением социального черновика.
- Приложение собрано; прошли 247 C++, 2 модели указателя и 58 проверки
  интерфейса без предупреждений QML. Компактный чат, клавиатура, круглая картинка
  и инициалы просмотрены на скриншотах.
- Это реализация ПК; установка на Flip/Odin, физический ввод, чистый кадр
  Gamescope и живая парная проверка ещё впереди. Речь и трансляции относятся
  к следующим этапам. [Механизм и проверки](docs/PLAYER_OVERLAY.md).

- Подготовка и Ready в лобби подключены к существующим игровым службам:
  без второго приглашения и отдельного Start. Места распределяются автоматически,
  выбранные порты сохраняются; для текущих служб организатор занимает P1.
- Online-входы из игры/карточек, DM, профиля, группы и новых объявлений активности
  сведены к лобби. Приглашение можно свернуть; оно остаётся после выхода из игры
  и отзывается при закрытии комнаты. Nearby и прежние партии сохранены.
- Замена запущенной игры проходит через подтверждение сохранения и её штатное
  завершение. Ошибка сохранения блокирует подготовку. Сбой Nearby discovery и
  переподключение чата больше не отменяют независимую запущенную онлайн-сессию.
- Проверки ПК: 18 Lobby, 29 GameParty, 43 RuntimeMultiplayer, 129 Social и
  42 Interaction — без ошибок; два последовательных запуска в одной комнате
  проверены управляемыми дочерними процессами. QML/SDL: 33 успешные проверки,
  без предупреждений; композиция просмотрена в обычном и квадратном окне.
  Установка на портативки и живая парная
  приёмка остаются впереди. Следовавший за этим HUD описан отдельной записью выше.
  [Механизм и проверки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY.md#связка-лобби-и-игровых-служб--13-октября-2026).

- После повторного чтения #132/#135/#172/#179–187 добавлены единый план выполнения,
  карта входов/возвратов и критерии окончания каждого этапа. Зафиксированы разрывы
  между новым лобби, старыми игровыми приглашениями и отсутствующим HUD.
  Владелец разрешил подключать готовый мультиплеер и делать кругляши, не ожидая
  устройств для независимой реализации. Это изменение плана, не новая поставка.
  [Очередь и контрольная карта](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY_EXECUTION_PLAN_RU.md).

- В исходниках добавлено автоматическое создание и принятие временной дружбы
  между хозяином и вступившими участниками лобби. Чат продолжает подключение
  после появления нужных контактов; ручное принятие служебной заявки не нужно.
- «Недавно вместе» и профиль получили «Оставить в друзьях». Решение сохраняется
  до подтверждения; выход из игры не удаляет контакт, пока лобби сохраняется.
- Очистка после выхода согласуется участниками и проверяет принадлежность
  временной связи. Добавлены журнал восстановления, защита прежних друзей и
  блокировок, задержанных ответов, повторов и активного Online Link.
  Неопределённые результаты сохраняются для ручного просмотра, без слепого
  удаления. Доставка на устройства и живая парная приёмка остаются впереди.
  Проверки ПК: 15 TemporaryContacts, 126 Social, 42 Interaction и 32 QML/SDL
  без предупреждений. Чат подключает готовых участников, не ожидая всех сразу.
  [Механизм и границы](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY.md#автоматические-временные-контакты--13-октября-2026).

- В исходниках добавлена пятая вкладка Social «Недавно вместе» после «Лобби»:
  переключение L2/R2, прямой выбор касанием, локальная история участников общих
  лобби с профилем и добавлением в друзья. Выход из комнаты не стирает историю;
  удаление строки не затрагивает дружбу и переписку. Список разделён по аккаунтам.
  Проверки ПК: 121 Social, 42 Interaction и 28 QML/SDL без предупреждений.
  На портативки новая сборка пока не доставлена.
- Согласовано продолжение с автоматической временной дружбой, очисткой только
  собственных временных связей и действием «Оставить в друзьях». Автоматизация
  на этапе `96bde33` ещё не была включена; реализация описана выше. [Реализация и следующий этап](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/LOBBY.md#недавно-вместе-и-временная-дружба--уточнение-13-октября-2026).

- В исходниках лобби получило встроенную переписку и управление звонком через
  общий компонент Messages. Разговор, черновик и звонок сохраняются при смене
  игры и закрытии игровой партии. Группа Fluxer создаётся один раз; сбой ответа
  не вызывает автоматического создания дубля.
- Добавлены вход Lobby из библиотеки и контекст текущей игры из Home. Уже
  выбранная игра в комнате меняется только отдельным действием хозяина.
- Общий интерфейс игровых служб связывает подготовку, Ready, единственное
  намерение запуска и возврат; состояние «Играют» требует подтверждений всех
  игроков. Устаревшие результаты и тайм-ауты не обходят подготовку. Это общий
  механизм, а не новая поддержка эмуляторов. Установка и парная приёмка новых
  клиентов остаются впереди. [Реализация и границы](docs/LOBBY.md).

- Согласован новый порядок: общая основа лобби, интерфейс Social и клавиатура
  перед дальнейшим подключением мультиплеера. Лобби существует без выбранной
  игры и сохраняет компанию между матчами; запуск — после явной готовности всех
  текущих игроков, без дополнительной кнопки Start.
- Уточнён каталог: отдельная вкладка «Лобби» через L2/R2 и touch; тематические
  каналы Fluxer содержат объявления комнат. Бот первоначально размещается на
  сервере владельца и обслуживает объявления.
- Созданы комьюнити TrainerOS и отдельный бот под основным аккаунтом владельца.
  Серверная служба публикует, переносит, скрывает и удаляет объявления. Проверены
  реальные API/Gateway-события, перезапуск и повторная публикация того же UUID;
  7 unit-тестов каталога прошли. [Код и проверка](services/lobby-directory/README.md).
- Реализованы общая модель лобби, обмен через Fluxer и отдельная вкладка Social:
  каталог/фильтры, своё лобби, приглашения в общем inbox, вход из Home/разговора,
  выбор игры и отдельных P1–Pn. Ready выдаёт одно намерение запуска только после
  подготовки; игровые службы будут подключены следующим этапом.
- Общая клавиатура получила настоящие QWERTY/ЙЦУКЕН с Ё, L2/R2 и touch-переключение
  языка с сохранением для каждого Trainer. Поддержаны физический ввод, Backspace
  и Enter; сохранены графемы Unicode, парольные поля, emoji, Send/Apply.
- Сборка на ПК и проверки: 13 Lobby, 113 Social, 42 Interaction,
  37 RuntimeMultiplayer; 16 проверок
  настоящего QML/SDL без предупреждений. Клиент на портативки ещё не установлен:
  они выключены до вечера. Общий этап остаётся открытым, прежние игровые проверки
  не пересчитываются как новые. [Точные границы](docs/LOBBY.md).
- Получены 32 опубликованных коммита классификации платформ; сохранены локальные
  изменения. Документальная классификация не добавляет работающих игровых режимов.

## 2026-10-12

- Уточнена задача PS2: сначала штатный онлайн самих игр через ARMSX2/DEV9
  и общие приглашения TrainerOS. Под Hotseat подразумевалась совместная игра
  на одной виртуальной консоли с отдельными геймпадами со своих портативок,
  а не передача одного контроллера. Для этого режима «Игра на одной консоли»
  отдельно рассмотрим готовые решения; архитектура пока не выбрана.
  Эксперимент LRPS2/RetroArch остановлен. Работающая PS2-интеграция ещё не
  заявляется; прежний план доводки кандидата ниже заменён этим решением.

- Подготовлена общая привязка PS2 к приглашениям, запуску, двум контроллерам и
  передаче одного контроллера через существующий сетевой механизм RetroArch.
  Обычный ARMSX2 и личные карты памяти сохраняются. Отдельная экспериментальная
  сборка снизила расход памяти хоста примерно с 5,7 до 1,2 ГБ, но скорость и сбой
  гостя при закрытии пока не позволяют включить PS2-мультиплеер. Это исходники и
  результат ограниченной проверки, а не готовая функция на устройствах.
  [Подробности](docs/emulators/lrps2.md#universal-integration-preparation--12-october-2026).

- Уточнён порядок мультиплеера: приоритет — общие подключения платформ и PS2
  с отдельными геймпадами и передачей одного. Закрытые партии PSP, полный каталог
  Hotseat и тонкая совместимость отдельных игр отложены. Работающий обычный PSP
  считается достаточным для текущего этапа; новая возможность этим не заявляется.

- К установленному N64 Nearby добавлено автоматическое приглашение «Друг в сети».
  Штатный протокол RMG работает внутри закрытой сети принятой компании; адреса,
  VPN и настройки роутера игроку не нужны. Mario Kart 64 прошла короткую парную
  гонку через публичный релей. Отдельно на Flip/Odin прошли обычное приглашение,
  согласие, выход из одиночной игры, Home/сворачивание и завершение обеих копий.
  Все 363/229 файлов в проверяемых личных наборах остались неизменными. Проверка
  четырёх сетевых клиентов подтверждает протокол, но не игру на четырёх устройствах;
  разные внешние сети, другие игры и готовность сервиса ещё требуют приёмки.
  [Подробности](docs/emulators/RMG.md#private-online-delivery--12-october-2026).

- На обеих портативках установлена Vita LAN через обычные приглашения TrainerOS.
  vitaQuake находит игру штатным поиском без IP, входит в общий уровень и принимает
  независимое управление. Работают Home, сворачивание, возврат и отложенное
  приглашение после самостоятельного закрытия игры. Исправлены LAN-поиск в
  тестовой homebrew, завершение обеих копий и обнаружение потери связи в меню.
  Сохранение гостя не изменилось; обычный учёт времени Vita обновился штатно.
  Коммерческий AdHoc/PSN, другие игры и разные внешние сети остаются отдельными
  проверками. [Подробности](docs/emulators/vita3k.md).

- Уточнён статус Wii U: ARM64-пакет Cemu на Odin проверен по опубликованному
  хешу сборки. Для настоящего онлайна на обеих портативках нет собственных
  OTP/SEEPROM и сертификатов; вход в игровой сервис и сетевой профиль TrainerOS
  не доставлены. Существующие данные Cemu не изменены. [Аудит](docs/emulators/cemu.md).

- На Flip и Odin установлен Azahar 2126.2 с обычным приглашением 3DS, согласием,
  закрытием одиночной игры, Home/сворачиванием и выходом пары. Minicraft3DS прошла
  общий мир напрямую и через публичный интернет-релей; хозяин сохранил мир
  в обычные личные данные. У каждого своя виртуальная консоль без обмена сейвами.
  Исправлены сбой закрытия после ошибки USB и переполнение очереди при дальнем
  релейном соединении. Другие игры, retail updates/DLC, большие группы, разные
  сети и физическая приёмка не подтверждены. [Свидетельства](docs/emulators/azahar.md).

- На Flip и Odin установлен Wii NetPlay: обычное приглашение, отдельные Wii Remote,
  согласие гостя, предложение сохранить и закрыть одиночную игру, Home/сворачивание
  и выход с закрытием пары. NSMB Wii дошла до уровня 1-1, где в отдельной проверке
  подтверждён раздельный ввод; обычная партия запускалась через Dolphin traversal.
  Образы распознаёт штатный читатель Dolphin, включая проверенный RVZ; точные
  образ и сборка остаются обязательными. Приглашение сообщает о свежем временном
  прогрессе. Для Dolphin/RMG устранён отказ из-за разного каталогового лимита
  игроков, сохранив реальный предел портов и строгий режим Hotseat.
  Личные игровые сохранения и раскладки сохранены; служебные изменения обычного
  одиночного запуска Wii отдельно записаны. Четыре игрока, физические устройства,
  другие игры и разные интернет-сети остаются открытыми.
  [Свидетельства и ограничения](docs/emulators/dolphin.md#wii-remote-delivery--12-october-2026).

- На Flip и Odin установлен GameCube Hotseat через обычные приглашения и Home.
  Штатный Dolphin Golf Mode расширен до одного исключительного P1: игра получает
  ввод только от текущего владельца. В отдельной Mario Golf проверены шесть
  передач и удары обоих участников; в обычном Online friend — согласие,
  вопрос о сохранении, запуск, три передачи, ввод и выход с закрытием пары.
  Отдельные геймпады сохранены. Прогресс временный, личные карты и раскладки
  не изменились; служебные изменения SRAM/статистики после одиночного запуска
  отдельно отражены в сверке. Разные сети, физическая приёмка и полный каталог открыты.
  [Свидетельства и ограничения](docs/emulators/dolphin.md#ordinary-gamecube-hotseat-delivery--12-october-2026).

- На Flip и Odin установлен Hotseat PS1: выбор отдельных геймпадов или общего
  контроллера в приглашении, текущий владелец и передача другу в Home.
  Штатный RetroArch подтверждает освобождение и получение P1; устаревшая кнопка
  не передаёт новый ход. Исправлены порядок сетевых подтверждений и фокус меню.
  Hot Shots Golf 2 прошла ходы обоих игроков, по три передачи напрямую и через
  публичное реле, выход гостя и хозяина с закрытием обеих копий. Прогресс временный;
  проверенные личные сейвы и обычные настройки не изменились. Разные интернет-сети,
  физические проверки, GameCube/PS2 и полный каталог Hotseat остаются открытыми.
  [Проверка и ограничения](docs/emulators/pcsx-rearmed.md#ordinary-hotseat-delivery--12-october-2026).

- PS2: подготовлены воспроизводимая сборка кандидата LRPS2 и исправление
  восстановления состояния на ARM64. На Flip прошли три восстановления с
  программным рендерером. Парный тест выявил неприемлемые скорость и расход
  памяти, а также сбой гостя при выходе; сетевой профиль не включён.
  Обычный ARMSX2, настройки и проверенный набор личных сейвов сохранены.
  [Результаты и ограничения](docs/emulators/lrps2.md).

- Dreamcast: на Flip и Odin установлен отдельный Flycast Dojo. Soul Calibur прошла
  парный бой с раздельным вводом как напрямую, так и через публичный релей Dojo.
  Обычное приглашение «Друг в сети» запускает обе копии без ввода адресов и кодов;
  проверены согласие, Home, сворачивание, повторное приглашение и выход с закрытием
  обеих копий. Прогресс временный, предупреждение видно до согласия; прежние сейвы
  сохранены. Это два устройства в одной домашней сети с выходом на удалённый релей,
  а не проверка разных интернет-подключений. Физические кнопки, звук, длительная
  игра и более широкий список игр остаются в приёмке.
  [Подробности](docs/emulators/flycast.md#handheld-runtime-continuation---12-october-2026).
- Проверка совместимости теперь переносит запущенную игру вперёд очереди
  и прекращает устаревший обход после обновления библиотеки. Это сокращает
  ожидание доступности приглашений при больших дисках.

- N64: на Flip и Odin установлен штатный сетевой RMG. Mario Kart 64 прошла общую
  гонку с раздельным управлением; отдельно проверены обычное приглашение «Рядом»,
  согласие, запуск, Home, сворачивание и выход с закрытием обеих копий. Временный
  прогресс обозначен заранее, прежние сейвы сохранены. Интернет-маршруту N64 ещё
  нужен сервер оператора; в библиотеке поэтому показано «Nearby play».
  [Подробности и границы проверки](docs/emulators/RMG.md#handheld-runtime-continuation---12-october-2026).

- DS подключена к обычным приглашениям на Flip и Odin. «Рядом» и «Друг в сети»
  прошли запуск и штатный выход через TrainerOS; проверены существующий/новый
  и два разных сейва. Каждый получает только свой прогресс. Старые сохранения
  сохранены; для первого сейва гостя создана защищённая копия результата.
- Пояснение об обмене сейвами больше не обрезается в Social. Присоединение из
  Together, карточки друга и группы привязано к показанной игре и партии;
  изменение предложения требует открыть его заново. Исправлен общий запуск
  модулей, выбирающих исполняемый файл во время подготовки, и добавлена поддержка
  стандартной папки сейвов melonDS без переноса файлов.
  Проверены сборки и профильные тесты Windows/ARM64; обе портативки обновлены.
  Это два игрока в одной домашней сети, а не закрытие всех требований DS.
  [Подробности](docs/emulators/melonds.md#ordinary-handheld-delivery--12-october-2026).

- DS: добавлен канал «Рядом» без интернет-релея, с проверкой сертификата и ключа
  принятого приглашения. Flip/Odin прошли подключение и возврат своих временных
  сохранений; неверные ключи отклонены. Подготовлена общая защита возврата прогресса:
  резервные копии до замены, проверка владельца и изменений исходного файла,
  соблюдение режима «только чтение». В коде подключены профиль DS, обычные приглашения,
  запуск и проверка результата; сборки Windows/ARM64 и профильные проверки проходят.
  Пакеты подготовлены на обеих портативках, включение маршрута и проверка полного
  пути из интерфейса продолжаются. [Подробности](docs/emulators/melonds.md#nearby-transport-and-protected-return-integration--12-october-2026).

- DS: защищённое соединение между двумя портативками, автоматический выбор задержки
  ввода, сверка состояния и согласованный выход. Flip/Odin прошли 60 017 кадров
  Mario Kart DS с 2004 совпавшими проверками на каждом устройстве; каждому вернулась
  только его временная копия прогресса. Добавлен обмен начальными копиями по тому же
  каналу; раздельные сохранения и новый/существующий прогресс проверены отдельно.
  Несовпадение настроек и потеря связи прекращают сессию без записи оригиналов.
  Обычные приглашения и возврат личного прогресса ещё подключаются; общий DS-маршрут
  не объявлен готовым. [Подробности](docs/emulators/melonds.md#paired-network-session--12-october-2026).

- DS: добавлены отдельные начальные сохранения виртуальных консолей и возврат
  прогресса только локального владельца при обычном выходе. На Flip/Odin проверены
  две и четыре виртуальные DS, отказ при ошибке/отмене и выход из интерфейса с
  сохранением временной копии. Это проверено на искусственных данных; подключение
  личных сейвов и автоматического возврата через GameParty ещё в работе.
  [Проверки и границы](docs/emulators/melonds.md#prepared-cartridge-ownership--12-october-2026).

## 2026-10-11

- Nintendo DS: добавлен локальный интерфейс с обоими экранами, сенсорным вводом
  и независимым управлением виртуальными DS. На Flip и Odin Mario Kart DS дошла
  до беспроводной группы и общей гонки Mario/Luigi внутри каждого устройства;
  на Flip связь сохранилась более десяти минут гонки.
  Добавлены запись ввода и воспроизведение сеанса; исправлена инициализация
  состояния прошивки, сетевых пакетов и GPU в ядре. На обеих портативках совпали
  повторы по 23 500 кадров и 784 полных проверки состояния, включая вход в группу
  и начало гонки. Проверены сборки Windows/ARM64. DS-приглашения по интернету и работа с личным прогрессом ещё в работе.
  [Фактическая проверка и ограничения](docs/emulators/melonds.md).

- По просьбе владельца перед DS проверены более ранние сетевые маршруты на
  обновлённой Armada. Текущий клиент установлен на Flip/Odin; PS1 CTR дошла до
  парной гонки, Melee — до парного боя с раздельным управлением; PSP Lumines —
  до совместного раунда со второй попытки. Обычные игровые сейвы сохранились;
  отдельно отмечена запись служебного SRAM обычным Dolphin. Общий профиль
  GameCube распознал настоящий диск Auto Modellista без привязки к Melee.
  Полные ARM64-сборки RMG и Flycast Dojo завершены; N64-сервер прошёл отдельные
  проверки комнат на четыре клиента по Nearby и TLS. Это не подтверждает
  игровой сеанс N64/Dreamcast: установка, зависимости и сервисы ещё не готовы.
  Исправлены сборка glslang под GCC 16, CMake 4 и Linux-права тестового бинарника;
  из рецепта Dojo убрана загрузка внешних общих сейвов/NVRAM и учебных пакетов.
  [Результаты PSP, хеши, выход и границы проверки](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/MULTIPLAYER_DEVICE_RECHECK_20261011.md).

- Подготовлены нативные потоки нескольких виртуальных DS поверх существующего
  DetMP: отдельный ввод, ограниченные очереди, контроль состояния по кадрам и
  остановка с освобождением временных консолей. После обновления Armada на
  Flip/Odin проверен короткий старт Mario Kart DS с двумя и четырьмя экземплярами:
  повторные прогоны совпали по 240/480 контрольным точкам. Обычные сейвы не
  использовались; проверочный запуск работает с временным прогрессом в памяти.
  ARM64- и Windows-сборки прошли. Пользовательский сетевой frontend, синхронизация
  собственных сейвов, приглашения и реальный беспроводной матч ещё не готовы.
  [Результаты и замеры](docs/emulators/melonds.md#native-workers-and-updated-handhelds--11-october-2026).

- Перед продолжением тестов обновлена системная часть ArmadaOS на Flip 2 и
  Odin 2 до **20261010.94f52f8**, с сохранением выбранного канала. Обе портативки
  перезагрузились, TrainerOS запустился автоматически; его бинарник не изменился,
  службы ввода работают, предыдущие версии ОС сохранены для отката. Громкость
  Odin осталась 0%. Это обслуживание устройств, а не выпуск образа/OTA TrainerOS.
  [Проверки после обновления](docs/ARMADA_UPDATE_20261011.md).

- Начата нативная интеграция сетевого DS: готовый DetMP из WatermelonDS перенесён
  на зафиксированный desktop melonDS. Добавлены отмена ожидания при завершении
  сеанса и ограничения очередей/ответов. Полное статическое ядро с JIT собрано
  на Windows; локальные проверки порядка пакетов, остановки и границ прошли.
  Сохранены исходные лицензии, патч и рецепт повторной сборки. Android-передача
  BIOS, прошивки и полного сейва не перенесена: безопасная синхронизация состояния,
  зеркальные консоли и общие приглашения ещё требуют реализации. DS-мультиплеер
  в интерфейсе пока не включён, портативки не проверялись.
  [Технический результат и оставшиеся этапы](docs/emulators/melonds.md).

- Расширена подготовка PSP-приглашений: общий маршрут PPSSPP Ad Hoc теперь
  принимает raw ISO игровых UMD, а не только один точный Lumines. Друзья должны
  иметь одинаковые диски и проверенную версию эмулятора; название файла не важно.
  Настройки сеанса отдельные, обычные сохранения и идентичность PSP сохраняются.
  Настройка часов Lumines осталась только его профилю. В самой игре нужно выбрать
  Ad Hoc; совместимость новых игр, закрытые игровые комнаты и установка на
  портативки ещё не подтверждены. Windows-сборка и три затронутых набора тестов
  прошли; новые проверки ISO, часов и отмены приглашения выполнены отдельно с
  журналом результата. [Реализация и границы](docs/emulators/ppsspp.md).
  Разобраны ограничения готовых механизмов PS2 и Hotseat: DEV9 не заменяет второй
  геймпад, а Dolphin Golf Mode не передаёт исключительный P1. Эти задачи остаются
  открыты. [Источники и следующий шаг](docs/HOTSEAT_RUNTIME_RESEARCH.md).

- Подготовлен сетевой Dreamcast через существующие Flycast Dojo GGPO и relay:
  приглашение само передаёт параметры соединения, оба игрока получают свои
  контроллеры общей виртуальной консоли. Первый профиль рассчитан на CHD и двух
  игроков. VMU и копии прошивки временные; обычный прогресс не меняется.
  Windows-сборка оболочки и три затронутых набора тестов прошли. Локально проверены
  изоляция, отмена и настоящий relay-клиент с тестовым сервером.
  Полная Linux/ARM64-сборка Dojo, операторский сервер и игровые проверки на
  портативках остаются впереди. [Реализация и границы](docs/emulators/flycast.md).

- Подготовлена интеграция сетевого Nintendo 64 через готовые RMG/Mupen64Plus:
  автоматическая закрытая комната, ожидание принявших приглашение участников,
  выбор назначенного сервером контроллера и запуск через общую защиту выхода.
  Сетевой профиль временный, обычные настройки и сохранения не переносятся.
  Четыре клиента лобби проверены локально, в том числе через TLS; Windows-сборка
  оболочки и три затронутых набора тестов прошли. Полная сборка
  RMG для Linux/ARM64, установка, публичный сервер и сами игровые проверки ещё
  впереди. [Что реализовано и что осталось](docs/emulators/RMG.md).

- Подготовлена PS1 shared-console-сессия через существующие PCSX ReARMed и
  RetroArch: два цифровых контроллера, проверка диска/BIOS и временные карты
  памяти. Общий Dolphin-мост расширен на raw GameCube ISO/GCM с 2–4 портами.
  Windows-сборка и три затронутых набора тестов прошли; ARM, установка и новые
  игровые проверки остаются впереди. Это пока не Hotseat.
- Составлен первый проверенный массив каталога передачи контроллера: 66 записей
  по режимам 43 сочетаний игры/платформы, 48 с подтверждённым общим устройством.
  Добавлены источники, ограничения и реестр 411 руководств/изданий. Полный каталог
  и сама передача управления остаются открытыми.
- Зафиксирован принятый дальнейший охват: до Wii U и Vita, без PS3/Switch;
  для PS1/PS2/GameCube нужны и отдельные контроллеры, и передача одного.
- Созданы полная сводка `PROJECT_STATUS.md` и этот накопительный changelog;
  их обновление включено в правила работы. Навигационные ссылки и устаревшее
  описание текущих разделов в README приведены к установленному UX-02.

Основание: [PS1/GameCube](https://github.com/EriArk/TrainerOS/commit/7df44fa),
[каталог](https://github.com/EriArk/TrainerOS/commit/a9b439a),
[проверки и ограничения](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/MULTIPLAYER_PREPARATION.md).

## 2026-10-10

- Приглашение в совместную игру получило сворачиваемый значок в углу.
  Получатель может сохранить свою игру, закрыть её самостоятельно и затем
  открыть оставшееся приглашение. «Saved — join» проводит защищённый выход
  до приёма приглашения. Поведение доставлено на Flip/Odin.
- Исправлены таймер ответа, отмена/ошибки сетевого запуска и завершение сессии.
  Red прошёл приглашение, реальный Cable Club trade, возврат раздельных сейвов
  и чтение результата обычным Gambatte на обоих устройствах.
- Добавлен общий GB/GBC link через DoubleCherryGB для поддержанных картриджей
  без постоянной памяти; Into the Blue проверен с независимым управлением
  и экранами на двух портативках.
- Добавлены battery-пары GB/GBC через существующий связанный режим SameBoy:
  автоматическая подготовка собственных SRAM и защищённый возврат. From Below
  Pocket прошёл матч и readback обычным эмулятором на двух устройствах.
- GBA link расширен через mGBA Splitscreen: сначала парное Kirby-прохождение,
  затем автоматическая подготовка 2–4 участников и проверка четырёх связанных
  машин с rollback. Приложение/core доставлены на Flip/Odin; четыре настоящих
  клиента TrainerOS этим не проверены.
- Подключены ограниченные gpSP Wireless Adapter-профили Mario Golf/Mega Man.
  Mario Golf прошёл парный RFU-сценарий через relay с возвратом собственных
  профилей. Исправлено зависание подтверждения выхода у гостя при уходе хоста.
- Закреплено повторное использование готовых сетевых решений для всех
  эмуляторных семейств. Общая приёмка MP-02, отдельных сетей, живого управления
  и более широких групп остаётся открытой.

Основание: [Red и запуск](https://github.com/EriArk/TrainerOS/commit/589cc4b),
[GB/GBC battery](https://github.com/EriArk/TrainerOS/commit/467872f),
[GBA 2–4](https://github.com/EriArk/TrainerOS/commit/384f500),
[RFU](https://github.com/EriArk/TrainerOS/commit/37bbbc4),
[приглашения](https://github.com/EriArk/TrainerOS/commit/51b5685),
[доказательства MP-02](docs/HANDHELD_MULTIPLAYER.md).

## 2026-10-09

- Добавлены персональные коллекции и общие недавние игры. Home больше не
  переключает коллекции через L2/R2; Y выбирает недавнюю игру без запуска.
- Доставлен UX-02: адаптивный Home и два игровых раздела, универсальный профиль,
  общие Options, контекстный Select, Game Options, Minimize/Return, приглашения
  Together из контекста и общая входящая активность.
- Свернутая игра сохраняет тот же процесс. Управление передаётся между оболочкой
  и действующей игрой с проверкой фокуса и защитой от зависшего помощника ввода.
- Pokémon и общий игровой fallback выделены в самостоятельные модули. Добавлены
  манифесты альтернативной совместимости и профили art/sprite-наборов адаптера.
  Независимые тестовые модули проверяют настоящий host и UI; новые коммерческие
  игровые интеграции этим не объявлены.
- Проверены установка исправленного QML-модуля на обе портативки и прямой запуск
  TrainerOS после перезагрузки Odin. Полный TV-интерфейс, физическая приёмка,
  внешние пакеты и расследование GPU-зависаний остаются отдельными задачами.

Основание: [коллекции](https://github.com/EriArk/TrainerOS/commit/4a82b52),
[UX-02](https://github.com/EriArk/TrainerOS/commit/eaa553e),
[модули](https://github.com/EriArk/TrainerOS/commit/219f7b7),
[подробная запись](docs/UX_FRAMEWORK.md).

## 2026-10-08

- Social собран в Messages / Communities / Discover; личные и групповые разговоры
  объединены. Together и партия используют общие Home/Social-поверхности.
- После визуальной коррекции доставлены компактная переписка, небольшие меню,
  реальные Fluxer-профили, тёплые пастельные акценты и параллельные touch/controller
  действия для отправки, картинок, голосовых сообщений, звонков и контекста.
- ScreenScraper подключён к нативным Settings и библиотеке. Есть проверка аккаунта,
  выбор систем и медиа, неоднозначных изданий, повтор ошибок, отдельные настройки
  отображения обложек/логотипов/фонов и получение сведений без изменения сейвов.
- Доставлен общий Downloads с порядком задач, паузой/продолжением/отменой,
  миниатюрами и значками платформ. Исправлено блокирование обычной навигации и
  очереди неоднозначными совпадениями. Подключён только ScreenScraper; очередь
  пока не переживает перезапуск приложения.
- Подготовлены скриншоты загрузок и настроек. Сведено полное видение продукта,
  гостевые сеансы, OddCrate, отдельные обновления и TV; это планы, а не поставка
  перечисленных систем.
- Принята новая граница alpha: принятый мультиплеер/гостевые зависимости перед
  образом Armada и установщиком SteamOS/Bazzite; полный Pack Studio и опциональные
  ROM-ресурсы остаются после alpha. Обновлён проект пользовательского соглашения
  и целевая политика отзывов «2 часа или подтверждённое завершение» со звёздами;
  реализация старых отзывов от этого не изменилась.

Основание: [компактный Social](https://github.com/EriArk/TrainerOS/commit/4c32cc9),
[ScreenScraper/Downloads](https://github.com/EriArk/TrainerOS/commit/9deec20),
[отзывчивая очередь](https://github.com/EriArk/TrainerOS/commit/2024377),
[видение](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/PRODUCT_VISION_RU.md), [alpha](docs/ROADMAP.md).

## 2026-10-07

- Карточки игровых серий заменены независимыми окружениями без узнаваемых
  персонажей, логотипов и характерных предметов франшиз. Общая проверка прав
  на остальные публичные ресурсы остаётся открытой.
- Создана интерактивная веб-демонстрация с оригинальными компаньонами, вымышленным
  содержимым и готовыми сценами. Её можно размещать отдельно или встраивать на
  сайт; эмуляторы и аккаунты она не подключает.
- Сохранение часов Gen II добавлено в поддержанный handheld-link-путь.

Основание: [окружения](https://github.com/EriArk/TrainerOS/commit/cd871a5),
[демо](https://github.com/EriArk/TrainerOS/commit/4b527f9),
[часы](https://github.com/EriArk/TrainerOS/commit/45ed94b).

## 2026-10-06

- Подготовлены публичные документы разработчика, contribution/security-разделы
  и перечень ограничений распространения. Удалены устаревшие GitHub Actions;
  проверки выполняются установленными локальными/ARM/устройственными средствами.
- Оригинальный код получил GPL-3.0-or-later с сохранением сторонних лицензий.
- В публичных материалах скрыты отдельные игровые имена и изображения.
  Лицензирование всего образа и художественных ресурсов не объявлено завершённым.

Основание: [публичная подготовка](https://github.com/EriArk/TrainerOS/commit/1e36edc),
[лицензия](https://github.com/EriArk/TrainerOS/commit/4c05d43),
[материалы](https://github.com/EriArk/TrainerOS/commit/20584fc).

## 2026-10-04

- RetroArch netplay расширен с отдельных игр на проверенные профили core/платформ,
  с точным содержимым/firmware и изолированными настройками сеанса.
- Добавлены счётчики игроков и исключение явно одиночных игр из приглашений;
  отдельные NES/SNES/PCE/FBNeo-профили получили подготовку до четырёх мест.
  Проверены четыре эмуляторных клиента и Battle Circuit, но не четыре реальных
  пользователя TrainerOS на разных сетях.
- Поддержанные сетевые маршруты открыты в обычной установке без общего
  developer opt-in. Проверены независимые комнаты и сохранение группового
  звонка при игре, кратковременной потере связи, выходе и повторном входе.
- Начата интеграция независимых handheld netpacket-сеансов с собственными
  защищёнными сейвами. MP-02 остаётся отдельным семейством от общих геймпадов.
- Доставлены коллекции серий, независимый выбор игр и иллюстрированные карточки.
  Тогда Home переключал серии через L2/R2; этот сценарий заменён 9 октября.
- Обновлены сайт-скриншоты и README. Предпочтение Vulkan на Odin закреплено
  после ограниченной проверки восстановления; причина GPU-зависаний не закрыта.

Основание: [общие профили](https://github.com/EriArk/TrainerOS/commit/6ca06ca),
[обычная доступность](https://github.com/EriArk/TrainerOS/commit/0b6e08f),
[handheld](https://github.com/EriArk/TrainerOS/commit/d013f79),
[коллекции](https://github.com/EriArk/TrainerOS/commit/492bff0).

## 2026-10-03

- Интегрированы действующие emulator-приглашения и автоматическая авторизация
  RetroArch relay. Исправлены Linux-ввод и разрешение relay до перезапуска игры;
  появились проверенные SNES/Mega Drive и NES-маршруты.
- Добавлены игровые партии, запрос присоединения к другу, доступ выбранным
  участникам и независимые игровые партии внутри постоянной группы.
- PSP Lumines подключён через изолированный PPSSPP: сохранена консольная
  идентичность, согласованы часы; записаны LAN/relay-игра и восстановление
  после кратковременной потери связи.
- Подключён закреплённый native Dolphin NetPlay-мост для Melee. Выравнен
  начальный ARM64-набор RetroArch core-файлов и основных пакетов двух устройств.
- Проверена доставка изображения из обычного веб-клиента на Flip; голосовые
  проверки отделены от отложенного прослушивания и физических гарнитур.
- Закреплены internet-first, отсутствие ручного сетевого администрирования
  для игрока, повторное использование эмуляторов и порядок от старых семейств
  к новым. Публичный relay на общем роутере не признан доказательством разных сетей.

Основание: [relay](https://github.com/EriArk/TrainerOS/commit/def5ec0),
[партии](https://github.com/EriArk/TrainerOS/commit/782e184),
[PSP](docs/PSP_MULTIPLAYER.md),
[Dolphin](https://github.com/EriArk/TrainerOS/commit/39156a4),
[общий набор](docs/EMULATOR_STANDARD.md).

## 2026-10-02

- Упрощены составление и отправка сообщений, история разговора, повтор
  неудачной отправки и открытие уведомлённого разговора. Доставлен парный
  повседневный сценарий общения.
- Добавлены картинки, записанные голосовые сообщения, голосовые вызовы,
  входящие/пропущенные звонки и фоновая жизнь вызова. В Settings появились
  профиль связи, выбор аудиоустройств, громкость и правила уведомлений.
- Реализована первая ограниченная версия Adventure Reviews: текстовые отзывы
  в свойствах игры, чтение независимо от завершения, Emerald Champion-допуск
  для записи и действия автора/читателя. Новое правило от 8 октября ещё впереди.
- Улучшены физический Home во время игры, скорость захвата и сохранность
  последних игровых изображений. Добавлены доступные шейдеры/крупные рамки,
  подбор установленного bezel-оформления и галерея скриншотов.
- Сбои/восстановление Fluxer и Odin записаны отдельно от успешных сценариев;
  разговор людей в гарнитурах и разные сети остались открытыми.

Основание: [медиа/отзывы](https://github.com/EriArk/TrainerOS/commit/a8f410d),
[переписка](https://github.com/EriArk/TrainerOS/commit/d3b5d78),
[настройки связи](https://github.com/EriArk/TrainerOS/commit/05c251c),
[галерея](https://github.com/EriArk/TrainerOS/commit/32dd52f).

## 2026-10-01

- Добавлен нативный Fluxer: пользовательские сессии, личные сообщения,
  автоматическое открытие выбранного разговора, история, черновики, группы,
  сообщества, обнаружение людей и учёт непрочитанного.
- Добавлены согласованные онлайн-приглашения к ограниченным Emerald Link
  обменам/подаркам/продажам и проверки восстановления после прерывания.
  Это не онлайн-бой и не эмуляторный link cable.
- Nearby переведён на Bluetooth RFCOMM с независимой LAN-альтернативой.
  На Flip/Odin выполнены реальный обмен Emerald и бой полными командами,
  с проверкой полученных персонажей обычной игрой и защищённым расчётом ставок.
- Установлена пятираздельная навигация с отдельным Social, компактный Home-меню
  и явный Exit game. Эти меню впоследствии расширены общими Options 9 октября.

Основание: [Social](https://github.com/EriArk/TrainerOS/commit/67853e3),
[онлайн-Link](https://github.com/EriArk/TrainerOS/commit/74d33e4),
[Bluetooth-проверка](https://github.com/EriArk/TrainerOS/commit/4bed487),
[Home/Exit](https://github.com/EriArk/TrainerOS/commit/8873c1e).

## 2026-09-30

- Убрана скрытая работа каталога при переключении страниц; подтверждённое
  представление сейва сохраняется во время обновления данных.
- Разделены сроки ожидания Nearby-подключения и ответа на приглашение,
  улучшено восстановление неудачных приглашений.
- Зафиксированы обновление Armada, восстановление Odin после перезагрузки,
  проверки сна и диагностика Wi-Fi Direct. Обнаруженная нестабильность не
  названа исправленной; предпочтительный Bluetooth-маршрут доставлен позднее.

Основание: [быстродействие](https://github.com/EriArk/TrainerOS/commit/04d004d),
[соединения](https://github.com/EriArk/TrainerOS/commit/d6a6199),
[сон](docs/ARMADA_SLEEP_20260930.md), [обновление](docs/ARMADA_UPDATE_20260930.md).

## 2026-09-29

- README обновлён под Link, поддержку Odin и состояние установленной оболочки.
  Это обновление публичного описания, без отдельного выпуска продукта.

Основание: [коммит](https://github.com/EriArk/TrainerOS/commit/e6ff200).

## 2026-09-28

- Расширены ARM64-маршруты запуска, добавлены поддержка сессии Odin 2,
  standalone PSP и нативный PS2-маршрут. Подготовлена парная доставка на Flip/Odin.
- Появились настройки Wi-Fi/Bluetooth, быстрые переключатели связи, дата/время
  и возобновляемый первый запуск с выбором библиотеки, Trainer и PIN.
- Добавлены обнаружение установленных эмуляторов, безопасное обновление их
  готовности, контекстная проверка запуска и исправление привязки. Сохранён
  прямой запуск A без обязательного промежуточного экрана настройки.
- Исправлены повторный импорт Worlds и обнаружение папок выбранного хранилища;
  Settings преобразованы в overlay. Для melonDS/Dolphin добавлен защищённый Home-exit.
- Аккаунт RetroAchievements активного Trainer передаётся обычному RetroArch
  запуску, не меняя глобальный аккаунт и не включая Hardcore.
- Emerald Link получил локальные обмены, подарки/продажи, trade evolution,
  бои полными командами, сумку, подтверждённые ставки и последовательный показ
  ходов. Добавлен Nearby-путь с небольшими приглашениями; последующая доставка
  Bluetooth и его приёмка отмечены 1 октября.

Основание: [Odin/PSP](https://github.com/EriArk/TrainerOS/commit/a58b34b),
[сеть/PS2](https://github.com/EriArk/TrainerOS/commit/5def61c),
[первый запуск](https://github.com/EriArk/TrainerOS/commit/0197919),
[RA](https://github.com/EriArk/TrainerOS/commit/5eab9db),
[Link](https://github.com/EriArk/TrainerOS/commit/93191dd).

## 2026-09-27

- Emerald-магазины расширены обменами, обучением приёмам и Heart Scale;
  покупки объединены в атомарную корзину.
- Добавлены защищённое перемещение Party/Boxes, обмен занятых слотов, выпуск
  с восстановлением, управление held items и названиями Boxes.
- Доставлены общий read-only-запрет записи, ограниченное FireRed-лечение,
  Journey, неизменяемые снимки команды Чемпиона и учёт форм Pokédex.
- Введены подписанная локальная история изменений сейва и наблюдения игровых
  сеансов, без объявления неизвестной предыстории достоверной.
- Доставлена ограниченная практика Emerald с реальными данными команды и
  существующим офлайн-движком Gen III. Результаты практики не записываются в сейв.
- Добавлены обновление достижений после возврата, сохранность медиа при ошибке
  сканирования, постоянная база знаний/копии адаптеров. Внешние пакеты и ROM-ресурсы
  остаются отдельными планами.

Основание: [корзины](https://github.com/EriArk/TrainerOS/commit/4eabb0d),
[Party/Boxes](https://github.com/EriArk/TrainerOS/commit/babc20d),
[Journey](https://github.com/EriArk/TrainerOS/commit/af185a7),
[история](https://github.com/EriArk/TrainerOS/commit/222c175),
[практика](https://github.com/EriArk/TrainerOS/commit/7a977d4).

## 2026-09-26

- README переписан вокруг пользовательского опыта TrainerOS.
- Пересобраны принятые требования и очередь модулей; будущие возможности
  сохранены отдельно от доставленного.
- Добавлены защищённые обмены валют Emerald и немедленный предпросмотр товаров.

Основание: [обмены](https://github.com/EriArk/TrainerOS/commit/06fc502),
[сверка плана](https://github.com/EriArk/TrainerOS/commit/b2712f5).

## 2026-09-24

- Pokédex объединён в список с подробностями; подсказки перенесены вниз,
  улучшены колёса игр, заголовки и движение компаньонов.
- Добавлены контекстное редактирование библиотеки, корзина/восстановление,
  отдельное окончательное удаление и безопасные перемещения папок.
- Подготовлены карточки окружений, порядок изданий и очистка дублей коллекции,
  локальные видеопревью и первая подготовка ScreenScraper. Нативная загрузка
  ScreenScraper доставлена 8 октября, не в этой записи.
- Emerald получил чтение реальных Party/Boxes и Seen/Caught выбранного сейва.
  Ручной Dex-журнал заменён текущим игровым прогрессом; появились Playroom,
  свободное движение команды и реакции портретов.
- Добавлены защищённое лечение и настоящие покупки Emerald за игровые средства,
  затем отделы магазинов и декорации. Подготовлены публичные скриншоты/README.

Основание: [библиотека](https://github.com/EriArk/TrainerOS/commit/d019bea),
[Party](https://github.com/EriArk/TrainerOS/commit/7eeb877),
[Playroom](https://github.com/EriArk/TrainerOS/commit/d576d12),
[лечение](https://github.com/EriArk/TrainerOS/commit/7b6f9ce),
[магазины](https://github.com/EriArk/TrainerOS/commit/e979a8e).

## 2026-09-23

- Добавлены анимированные Pokédex-компаньоны, просмотр портретов, крупный
  предпросмотр иллюстраций и справочные сведения.
- Личные данные получили устойчивого владельца Trainer; заработали создание,
  защищённое переключение, PIN/семейное восстановление и удаление профиля.
- Разделены обычные mGBA/GBA-сейвы пользователей, их наблюдения и резервные копии
  с сохранением прежнего расположения данных исходного профиля.
- Multiverse подключён к реальной библиотеке, Home и истории запуска.
  Добавлены SNES, Mega Drive, 32X, NGPC, PC Engine, затем Mega-CD/Neo Geo CD
  с проверкой прошивок и дисков.
- Добавлено обнаружение Batocera-папок и gamelist-медиа; служебные зависимости
  исключены из библиотеки. Общее колесо и обновление каталога стали отзывчивее.

Основание: [профили](https://github.com/EriArk/TrainerOS/commit/b9b83ae),
[сейвы](https://github.com/EriArk/TrainerOS/commit/6b5dcbb),
[картриджи](https://github.com/EriArk/TrainerOS/commit/fff174c),
[диски](https://github.com/EriArk/TrainerOS/commit/4c11c06),
[Batocera](https://github.com/EriArk/TrainerOS/commit/b50d4cf).

## 2026-09-20

- Закончены основные экраны/контроллерные потоки текущего UI: Multiverse,
  Party/Storage, Journey, Activities, настройки Trainer/системы/медиа.
  Часть экранов на этом этапе была интерфейсом и read-only-представлением;
  настоящие игровые записи добавлялись позже.
- Доставлены Start quick controls, безопасное меню питания, аппаратная громкость,
  двухпанельные Settings и централизованная Switch-раскладка кнопок оболочки.
- На Flip установлен частный bootstrap иллюстраций с выбором вариантов
  геймпадом. Исправлены длинные заголовки, подсказки и фокус.

Основание: [Start](https://github.com/EriArk/TrainerOS/commit/9f914f7),
[Settings](https://github.com/EriArk/TrainerOS/commit/d50a191),
[иллюстрации](https://github.com/EriArk/TrainerOS/commit/131bcf9),
[UI-приёмка](https://github.com/EriArk/TrainerOS/blob/c6aaac25ba4f55262f3f6418e8d29cac7cdc9aec/docs/P1_UI_AUDIT.md).

## 2026-09-19

- Добавлен защищённый выход: свежий захват игры, подтверждение для ручного/
  неизвестного сохранения, отмена обратно в работающий процесс и честный
  результат остановки. Последний чистый кадр сохраняется для Home/выбора игры.
- Обычный сейв отделён от старых Resume Points; state-resume выведен из
  производственного сценария продолжения. Добавлен общий выбранный Adventure
  и независимое состояние связанных экранов.
- Уточнены физические A/B и централизованный перевод кнопок оболочки;
  сохранены игровые раскладки эмуляторов.
- Добавлены игровые наборы значков, частный импорт и проверка иллюстраций,
  выбор источников и скачивание отсутствующих ресурсов. Полный Pack Studio
  и итоговые права на публичное оформление оставлены отдельными задачами.

Основание: [выход](https://github.com/EriArk/TrainerOS/commit/ec3a8fc),
[обычные сейвы](https://github.com/EriArk/TrainerOS/commit/ea937cd),
[общий Adventure](https://github.com/EriArk/TrainerOS/commit/120367f),
[иллюстрации](https://github.com/EriArk/TrainerOS/commit/69bfa9a).

## 2026-09-14

- Доработаны соединения корпуса, геометрия Continue, золотой фокус,
  подписи выбранных игр, тени и поведение курсора при касании.

Основание: [визуальная доработка](https://github.com/EriArk/TrainerOS/commit/b42337d).

## 2026-09-13

- Доставлены личные Hall-воспоминания, офлайн-Pokédex, первоначальный ручной
  журнал, профиль и любимый вид. Ручной журнал позднее заменён данными сейва.
- Добавлены резервирование/восстановление проверенных GBA-сейвов, резолвер
  DS-сохранения и защита работающей игры при операциях с ним.
- TrainerOS стал восстанавливаемой Armada-сессией; появились аппаратные
  элементы управления, батарея, сохранение настроек после перезагрузки,
  явные DS/Dolphin-профили запуска и исправление возврата ввода Gamescope.
- Подключены подтверждённые RetroAchievements и первые реальные показатели
  Home из точных English Emerald/FireRed-сейвов.
- Реализована ранняя система проверенных GBA Resume Points; она историческая
  и заменена обычным сейвом/защищённым выходом начиная с 19 сентября.
- Сформированы общие визуальные поверхности, корпус, вкладки и контроллерный
  ввод текста с символами, регистром и скрытым полем.

Основание: [Hall](https://github.com/EriArk/TrainerOS/commit/3324460),
[копии](https://github.com/EriArk/TrainerOS/commit/c818b69),
[сессия](https://github.com/EriArk/TrainerOS/commit/e26d388),
[прогресс](https://github.com/EriArk/TrainerOS/commit/f5fc914).

## 2026-09-12

- Зафиксирована и скорректирована проблема политики простоя/сна устройства.
- После восстановления устройства проверена повторная установка TrainerOS
  с сохранением постоянного состояния; результат относится к подготовленной
  среде разработки, не к публичному установщику.

Основание: [сон](https://github.com/EriArk/TrainerOS/commit/e3ca379),
[повторная установка](https://github.com/EriArk/TrainerOS/commit/17f16a5).

## 2026-09-11

- Установлен нативный launcher и зафиксирована первая Flip 2-база.
- Заработали запуск настроенного RetroArch Adventure и возврат в оболочку,
  пользовательский NES/FCEUmm-маршрут и прямое A-действие Home.
- Добавлены Worlds-каталог, привязка файлов геймпадом, поиск/фильтры,
  выбор Home без автоматического запуска и запись настоящих игровых сеансов.
- Отдельно проверены запуск Steam и сохранение на съёмном носителе.
  Это не готовая универсальная импортирующая интеграция библиотеки Steam.

Основание: [запуск](https://github.com/EriArk/TrainerOS/commit/f9de1db),
[библиотека](https://github.com/EriArk/TrainerOS/commit/23b4122),
[история](https://github.com/EriArk/TrainerOS/commit/578c8c8),
[Steam/носитель](https://github.com/EriArk/TrainerOS/commit/8a4c416).

## 2026-09-06

- Принято направление нативной Linux/ArmadaOS-оболочки на Qt/QML вместо
  первоначального Android frontend; обновлены архитектура, модель и навигация.
- Созданы нативный каркас, контроллерная оболочка, постоянная библиотека и
  диагностика. Сохранены ранние визуальные исследования и первый Linux build.

Основание: [переход платформы](https://github.com/EriArk/TrainerOS/commit/57b63f8),
[первый каркас](https://github.com/EriArk/TrainerOS/commit/b006868).

## 2026-09-05

- Создан репозиторий; записаны первоначальное видение TrainerOS, спецификация,
  модель данных, управление и дорожная карта. Первоначальный Android-план
  заменён решением от 6 сентября; это историческое начало, не текущая платформа.

Основание: [начало](https://github.com/EriArk/TrainerOS/commit/6cc9577),
[видение](https://github.com/EriArk/TrainerOS/commit/ec595fc).

## Правило обновления

Добавлять значимые пользовательские и сопровождающие изменения в начало файла
под их фактической датой, в рамках того же коммита. Писать результат простыми
словами, указывать доставленные платформы и существенные ограничения проверки.
Изменение плана помечать как план; прошедшую сборку не называть установкой,
а установку — полной приёмкой. Прежнюю историю сохранять и явно отмечать замену
старого поведения. Номера выпусков появятся только вместе с настоящими релизами.

### Ship Home flight instruments and Egregore rendering · 2 December 2026

The pilot bridge now has two round instruments, two physical multifunction displays and a suspended locator. Contacts, drive, fire control and power open directly on the bridge. The field uses continuous direction-space currents, a regional shell and spatial fibres. Flight display settings include brightness, local fibres, effect intensity and bindings. Fixed selection of numeric catalogue contacts on the bridge. [Flight evidence](docs/evidence/2026-12-02-flight-deck-field/README.md)
