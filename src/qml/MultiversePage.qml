import QtQuick

Item {
    id: root
    required property var shell
    readonly property var model: shell.multiverse
    // Keep the visited route's one active layout across primary-tab switches.
    // Hiding a page must not empty its model and destroy all visible delegates.
    property bool visited: false
    Component.onCompleted: if (visible) visited = true
    onVisibleChanged: if (visible) visited = true
    readonly property bool takesFocus: visible && !(root.pc && shell.pcAddFocused) && shell.pairedNavigationAvailable && !shell.collectionManager.open && !shell.serviceOpen && !shell.libraryTools.open && !shell.scraper.open && !shell.menuOpen && !shell.keyboard.open && !shell.notice.length
    readonly property bool pc: model.route === "games" && model.collection === "multiverse" && model.systemId === "pc"
    readonly property bool emptyPc: pc && !model.hasFilters && model.games.length === 0
    CapButton { anchors.right: parent.right; anchors.rightMargin: 12; y: 0; z: 2; visible: root.pc && root.model.games.length > 0
        width: 134; height: 34; label: "+ Add game"; tint: Theme.green; selected: shell.pcAddFocused
        onActivated: shell.pcGames.begin() }
    CapButton {
        id: viewButton
        objectName: "desktop-library-view"
        visible: Theme.desktopProfile && root.model.route === "games" && root.model.games.length > 0
        anchors.right: parent.right
        anchors.rightMargin: root.pc ? 154 : 12
        y: 0; width: 144; height: 34
        label: "View · " + root.model.viewStyle
        onActivated: root.shell.pressButton("R3")
    }
    PageHeader {
        id: header; visible: root.model.route !== "games"; height: visible ? implicitHeight : 0; width: parent.width - (root.model.route === "games" ? 240 : 0)
        title: root.model.collection !== "multiverse" ? root.model.collectionName : root.model.route === "systems" ? "All games" : root.model.systemName
        compact: root.model.route === "systems"
        subtitle: root.model.route === "systems" ? "" : root.model.sample ? "Development preview · fictional titles · no launch" : root.model.collection !== "multiverse" ? "Across your library" : "Your library across systems"
    }
    Item {
        y: root.pc || viewButton.visible ? 42 : header.height; width: parent.width; height: parent.height - y
        Column {
            anchors.centerIn: parent; spacing: 14; visible: root.emptyPc
            Text { anchors.horizontalCenter: parent.horizontalCenter; text: "Your PC games"; font.family: Theme.displayFamily; font.pixelSize: 29; color: Theme.ink }
            Text { anchors.horizontalCenter: parent.horizontalCenter; text: "Bring a game folder into your library."; font.pixelSize: 17; color: Theme.muted }
            CapButton { anchors.horizontalCenter: parent.horizontalCenter; width: 194; height: 44; label: "+ Add game"; tint: Theme.green
                selected: root.takesFocus || root.shell.pcAddFocused; onActivated: root.shell.activateEmptyLibrary() }
        }
        Text {
            anchors.centerIn: parent
            visible: root.model.route === "systems" && root.model.systems.length === 0
            text: "No Adventures yet"
            color: Theme.muted; font.pixelSize: 26
        }
        GridView {
            id: systemsGrid
            x: 16; y: 12; width: parent.width - 32; height: parent.height - 24
            readonly property int columns: Theme.desktopLayout ? Math.max(3,Math.floor(width/170)) : 3
            Binding { target: root.model; property:"systemColumns"; value:systemsGrid.columns }
            cellWidth: width / columns; cellHeight: Theme.desktopLayout ? Math.min(240,height/2) : height/2; clip: true
            interactive: Theme.desktopLayout; keyNavigationEnabled: false
            visible: root.model.route === "systems"
            model: root.visited && root.model.route === "systems" ? root.model.systems : []; currentIndex: root.model.focusIndex
            function reveal() {
                if (!visible || !root.takesFocus || !currentItem) return
                positionViewAtIndex(currentIndex, GridView.Contain)
                currentItem.control.forceActiveFocus(Qt.OtherFocusReason)
            }
            onCurrentIndexChanged: Qt.callLater(reveal)
            onCurrentItemChanged: Qt.callLater(reveal)
            onVisibleChanged: Qt.callLater(reveal)
            Connections { target: root; function onTakesFocusChanged() { Qt.callLater(systemsGrid.reveal) } }
            delegate: Item {
                required property int index
                required property var modelData
                width: systemsGrid.cellWidth; height: systemsGrid.cellHeight
                property alias control: systemCard
                PlatformCard {
                    id: systemCard
                    objectName: "multiverse-system-" + index
                    x: 8; y: 8; width: parent.width - 16; height: parent.height-16
                    entry: modelData
                    selected: root.takesFocus && parent.visible && root.model.focusIndex === index
                    onActivated: root.shell.activate(index)
                }
            }
        }
        Connections {
            target: root.model
            function onScrollRequested(direction) { if (root.takesFocus && browser.visible) browser.scrollDescription(direction) }
        }
        LibraryGrid {
            onContextRequested: gameId => root.shell.pointerGameContext(gameId)
            emptyTitle: browser.emptyTitle; emptyDetail: browser.emptyDetail
            anchors.fill: parent
            readonly property bool selectedLayout: root.model.route === "games" && !root.emptyPc && root.model.viewStyle === "grid"
            visible: selectedLayout
            entries: root.visited && selectedLayout ? root.model.games : []; selectionIndex: root.model.focusIndex
            takesFocus: root.takesFocus && visible
            onColumnsChanged: if (visible) root.model.gridColumns = columns
            onVisibleChanged: if (visible) root.model.gridColumns = columns
            onFocusRequested: index => root.shell.focusLibraryGame(index)
            onActivated: index => root.shell.activate(index)
            onFavoriteRequested: gameId => root.shell.toggleLibraryFavorite(gameId)
            onEmptyActivated: browser.emptyActivated()
        }
        LibraryShelves {
            onContextRequested: gameId => root.shell.pointerGameContext(gameId)
            emptyTitle: browser.emptyTitle; emptyDetail: browser.emptyDetail
            anchors.fill: parent
            readonly property bool selectedLayout: root.model.route === "games" && !root.emptyPc && root.model.viewStyle === "shelves"
            visible: selectedLayout
            entries: root.visited && selectedLayout ? root.model.games : []; selectionIndex: root.model.focusIndex
            columns: Theme.desktopLayout ? Theme.fittedColumns(width-28, 177) : 5
            onColumnsChanged: if (visible) root.model.shelfColumns = columns
            onVisibleChanged: if (visible) root.model.shelfColumns = columns
            takesFocus: root.takesFocus && visible
            onFocusRequested: index => root.shell.focusLibraryGame(index)
            onActivated: index => root.shell.activate(index)
            onFavoriteRequested: gameId => root.shell.toggleLibraryFavorite(gameId)
            onEmptyActivated: browser.emptyActivated()
        }
        LibraryWheel {
            onContextRequested: gameId => root.shell.pointerGameContext(gameId)
            id: browser
            favoritesAvailable: true
            viewStyle: root.model.viewStyle; listPageSize: root.model.listPageSize
            onFocusRequested: index => root.shell.focusLibraryGame(index)
            readonly property bool selectedLayout: root.model.route === "games" && !root.emptyPc && (root.model.viewStyle === "wheel" || root.model.viewStyle === "list")
            anchors.fill: parent; visible: selectedLayout
            entries: root.visited && selectedLayout ? root.model.games : []; entry: root.model.detail; selectionIndex: root.model.focusIndex
            takesFocus: root.takesFocus && visible
            previewsEnabled: root.shell.settings.videoPreviews && !root.shell.serviceOpen && !adventureLaunch.active && !sessionState.blocked
            previewSound: root.shell.settings.previewSound
            previewDelay: root.shell.settings.previewDelay
            filterText: root.model.filterLabel + (root.model.query ? " · " + root.model.query : "")
            actionVisible: entry.linked === true
            emptyTitle: root.model.hasFilters ? "No matching games" : root.model.collection === "multiverse" ? "No games on this platform yet" : "This collection is empty"
            emptyDetail: root.model.hasFilters ? "Reset search and filters" : root.model.collection === "multiverse" ? "Import a ROM" : root.model.collection.startsWith("user:") ? "Edit collection" : "Back to collections"
            onActivated: index => root.shell.activate(index)
            onFavoriteRequested: gameId => root.shell.toggleLibraryFavorite(gameId)
            onEmptyActivated: root.shell.activateEmptyLibrary()
        }
    }
}
