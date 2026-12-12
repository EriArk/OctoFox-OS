import QtQuick

Item {
    id: root
    required property var shell
    readonly property var model: shell.multiverse
    required property var rail
    readonly property var prefs: shell.dashboard.libraryPreferences
    readonly property int density: prefs.density ?? 1
    readonly property string order: prefs.order || ""
    property int toolIndex: -1
    readonly property bool inRail: !!rail && rail.cursor>=0
    readonly property bool navigating: toolIndex>=0 || inRail
    readonly property var tools: toolIndex<0 ? [] : Array.from(viewModes.children)
        .filter(c=>c.visible && c!==viewRepeater).concat(addGame.visible ? [addGame] : [])
    readonly property var currentTool: toolIndex<0 ? null : tools[Math.min(toolIndex,tools.length-1)]
    readonly property bool canNavigate: Theme.desktopProfile && takesFocus && !!rail && model.route==="games"
    function leaveTools() {
        toolIndex=-1
        if(rail)rail.cursor=-1
    }
    onCanNavigateChanged: if(!canNavigate)leaveTools()
    function saveOrder(value,size) {
        if(!shell.dashboard.saveLibraryPreferences(value,size)) preferenceError.restart()
    }
    Timer {id:preferenceError; interval:3000}
    Binding {target:root.model; property:"desktopToolsFocused"; value:root.canNavigate && root.navigating}
    Binding {
        target:root.model; property:"desktopAtTop"
        value:root.canNavigate && root.model.focusIndex < (root.model.viewStyle==="grid" ? root.model.gridColumns :
            root.model.viewStyle==="shelves" ? root.model.shelfColumns : 1)
    }
    Connections {
        target:root.model
        function onDesktopToolInput(key) {
            if(!root.canNavigate)return
            if(!root.navigating) {root.toolIndex=0;return}
            if(key==="back") {root.leaveTools();return}
            if(root.inRail) {
                if(key==="right"){root.leaveTools();root.toolIndex=0}
                else if(key==="open") {
                    const link=root.rail.focusedLink
                    if(root.rail.cursor!==0)root.leaveTools()
                    if(link)link.run()
                } else if(key==="up" || key==="down")root.rail.step(key==="up"?-1:1)
                return
            }
            if(key==="down") root.leaveTools()
            else if(key==="left" && root.toolIndex===0){root.toolIndex=-1;root.rail.step(1)}
            else if(key==="left" || key==="right")root.toolIndex=Math.max(0,Math.min(root.tools.length-1,root.toolIndex+(key==="left"?-1:1)))
            else if(key==="open" && root.currentTool)root.currentTool.run()
        }
    }
    Rectangle {
        objectName:"desktop-game-tool-focus"
        visible:!!root.currentTool && root.canNavigate
        parent:root.currentTool || root
        anchors.fill:parent; anchors.margins:-2; z:6
        color:"transparent"; radius:10; border.width:2; border.color:Theme.focusGlow
    }
    Binding { target: root.model; property: "desktopOrder"; value: Theme.desktopProfile ? root.order : "" }
    // Keep the visited route's one active layout across primary-tab switches.
    // Hiding a page must not empty its model and destroy all visible delegates.
    property bool visited: false
    Component.onCompleted: if (visible) visited = true
    onVisibleChanged: if (visible) visited = true
    readonly property bool takesFocus: visible && !(root.pc && shell.pcAddFocused) && shell.pairedNavigationAvailable && !shell.collectionManager.open && !shell.serviceOpen && !shell.libraryTools.open && !shell.scraper.open && !shell.menuOpen && !shell.keyboard.open && !shell.notice.length
    readonly property bool pc: model.route === "games" && model.collection === "multiverse" && model.systemId === "pc"
    readonly property bool emptyPc: pc && !model.hasFilters && model.games.length === 0
    CapButton {
        id:addGame
        function run() {shell.pcGames.begin()}
        anchors.right: parent.right; anchors.rightMargin: 12; y: 0; z: 2; visible: root.pc && root.model.games.length > 0
        width: 134; height: 34; label: "+ Add game"; tint: Theme.green; selected: shell.pcAddFocused
        onActivated: shell.pcGames.begin() }
    Item {
        id: desktopHeader
        visible: Theme.desktopProfile && root.model.route==="games"
        x:14; width:parent.width-x-14; height:64
        Text {
            width: Math.max(0, viewModes.x-12); elide: Text.ElideRight
            text: root.model.collection==="multiverse" ? root.model.systemName : root.model.collectionName
            color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:30
        }
        Text { y:39; text: preferenceError.running ? "Could not save view" : root.model.games.length+" games"; color:Theme.muted; font.pixelSize:14 }
        Row {
            id:viewModes; anchors.right:parent.right; anchors.rightMargin:root.pc?150:0; y:7; spacing:4
            readonly property real available: desktopHeader.width-(root.pc?150:0)
            DesktopSortButton {
                objectName:"desktop-library-sort"
                readonly property var keys: ["title","reverse","platform","recent"]
                readonly property int index: keys.indexOf(root.order || (root.model.collection==="auto:recent" ? "recent" : "title"))
                label: ["A–Z","Z–A","Platform","Recent"][index]
                visible: viewModes.available>570
                function run() {root.saveOrder(keys[(index+1)%keys.length],root.density)}
                onCycle: run()
            }
            Rectangle {
                function run() {root.saveOrder(root.order,(root.density+1)%3)}
                id:sizeButton; objectName:"desktop-grid-size"; visible: Theme.desktopLayout && root.model.viewStyle==="grid" && viewModes.available>635
                width:55; height:33; radius:8; color:sizeHover.hovered ? Theme.selection : Theme.surface; border.color:Theme.divider
                MenuGlyph {x:9; y:9; width:15; height:15; glyph:"files-grid"}
                Text {x:32; anchors.verticalCenter:parent.verticalCenter; text:["S","M","L"][root.density]; font.pixelSize:14; color:Theme.ink}
                HoverHandler {id:sizeHover; cursorShape:Qt.PointingHandCursor}
                Accessible.role:Accessible.Button; Accessible.name:"Grid size"
                Accessible.onPressAction:sizeButton.run()
                TapHandler {onTapped:sizeButton.run()}
            }
            Rectangle {
                function run() {root.shell.libraryAction("search")}
                visible: viewModes.available>785; width: visible ? 130 : 0; height:33; radius:8
                color:Theme.paper; border.color:Theme.divider
                MenuGlyph {x:9; y:8; width:16; height:16; glyph:"search"}
                Text {x:31; width:parent.width-x-8; anchors.verticalCenter:parent.verticalCenter; elide:Text.ElideRight; text:root.model.query || "Find a game"; color:Theme.muted; font.pixelSize:13}
                TapHandler {onTapped:root.shell.libraryAction("search")}
            }
            Rectangle {
                function run() {root.shell.libraryAction("filter")}
                visible:viewModes.available>925; width:visible ? 110 : 0; height:33; radius:8
                color:Theme.surface; border.color:Theme.divider
                Text { anchors.centerIn:parent; text:root.model.filterLabel+"  ⌄"; color:Theme.ink; font.pixelSize:13 }
                TapHandler {onTapped:root.shell.libraryAction("filter")}
            }
            Repeater { id:viewRepeater; model:["wheel","list","shelves","grid"]
                Rectangle {
                    function run() {root.shell.libraryAction("view:"+modelData)}
                    required property string modelData; objectName:"desktop-library-view-"+modelData; width: modeLabel.implicitWidth+22; height:33; radius:8
                    color:root.model.viewStyle===modelData?Theme.selection:Theme.surface
                    border.color:root.model.viewStyle===modelData?Theme.accent:Theme.divider
                    Text { id:modeLabel; anchors.centerIn:parent; text:modelData[0].toUpperCase()+modelData.slice(1); font.pixelSize:14; color:Theme.ink }
                    TapHandler { onTapped: root.shell.libraryAction("view:"+modelData) }
                }
            }
        }
    }
    PageHeader {
        id: header; visible: root.model.route !== "games"; height: visible ? implicitHeight : 0; width: parent.width - (root.model.route === "games" ? 240 : 0)
        title: root.model.collection !== "multiverse" ? root.model.collectionName : root.model.route === "systems" ? "All games" : root.model.systemName
        compact: root.model.route === "systems"
        subtitle: root.model.route === "systems" ? "" : root.model.sample ? "Development preview · fictional titles · no launch" : root.model.collection !== "multiverse" ? "Across your library" : "Your library across systems"
    }
    Item {
        y: desktopHeader.visible ? desktopHeader.height+6 : root.pc ? 42 : header.height; width: parent.width; height: parent.height - y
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
            density: root.density
            collectionManager: Theme.desktopProfile && root.takesFocus ? root.shell.collectionManager : null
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
            collectionManager: Theme.desktopProfile && root.takesFocus ? root.shell.collectionManager : null
            onContextRequested: gameId => root.shell.pointerGameContext(gameId)
            emptyTitle: browser.emptyTitle; emptyDetail: browser.emptyDetail
            anchors.fill: parent
            readonly property bool selectedLayout: root.model.route === "games" && !root.emptyPc && root.model.viewStyle === "shelves"
            visible: selectedLayout
            entries: root.visited && selectedLayout ? root.model.games : []; selectionIndex: root.model.focusIndex
            projectCatalogue: Theme.desktopProfile ? root.shell.crates : null
            columns: Theme.desktopLayout ? Theme.fittedColumns(width-28, 172) : 5
            onColumnsChanged: if (visible) root.model.shelfColumns = columns
            onVisibleChanged: if (visible) root.model.shelfColumns = columns
            takesFocus: root.takesFocus && visible
            onFocusRequested: index => root.shell.focusLibraryGame(index)
            onActivated: index => root.shell.activate(index)
            onFavoriteRequested: gameId => root.shell.toggleLibraryFavorite(gameId)
            onEmptyActivated: browser.emptyActivated()
        }
        LibraryWheel {
            collectionManager: Theme.desktopProfile && root.takesFocus ? root.shell.collectionManager : null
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
