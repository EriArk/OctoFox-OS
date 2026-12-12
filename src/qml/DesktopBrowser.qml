import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var surface
    readonly property var flow: surface.flow
    readonly property var page: surface.page
    readonly property string url: page && page.url.toString() !== "about:blank" ? page.url.toString() : ""
    readonly property string selectedTab: flow.selected
    readonly property bool interactive: surface.takesFocus && !surface.siteDialog && !surface.popup
    readonly property int barHeight: surface.topInset
    readonly property int columns: tiles.columns
    onPageChanged: if (address) address.text = url
    readonly property bool editing: address.activeFocus || search.activeFocus
    readonly property var paletteTiles: ["#c0dacc", "#eac5bd", "#c3d9e7", "#ebd99d"]
    readonly property int buttonWidth: width < 850 ? 31 : 37

    function more() {
        surface.openPopup("more", [
            {title:"Add bookmark", command:"add"},
            {title:"Copy address", command:"copy"},
            {title:"Full screen     F11", command:"fullscreen"}].filter(row => url || row.command !== "copy"))
    }
    function focusAddress() {
        if (surface.expanded) surface.command("fullscreen")
        address.text = url
        address.forceActiveFocus()
        address.selectAll()
    }
    function cancelEdit() {
        address.text = url
        search.clear()
        root.forceActiveFocus()
    }
    function submit(input) {
        if (!input.trim()) return
        cancelEdit()
        surface.navigate(input)
        if (page) page.forceActiveFocus()
    }
    function addBookmark() {
        surface.openPopup("add")
        bookmarkUrl.text = url
        bookmarkTitle.text = page && url ? page.title : ""
        invalid.visible = false
        bookmarkUrl.forceActiveFocus()
        bookmarkUrl.selectAll()
    }
    function saveBookmark() {
        if (flow.addBookmark(bookmarkUrl.text, bookmarkTitle.text)) surface.dismiss()
        else invalid.visible = true
    }
    function choose(index) {
        if (index === surface.shortcuts.length) addBookmark()
        else surface.navigate(surface.shortcuts[index].url)
    }
    function reveal(index) { tiles.positionViewAtIndex(index, GridView.Contain) }
    function switchTab(delta) {
        const tabs = flow.tabs
        if (!tabs.length) return
        const current = tabs.findIndex(tab => tab.id === flow.selected)
        flow.select(tabs[(current + delta + tabs.length) % tabs.length].id)
    }
    Component.onCompleted: address.text = url
    onUrlChanged: if (!address.activeFocus) address.text = url
    onSelectedTabChanged: {
        // The existing engine swaps its live view during this same notification.
        if (address) {
            cancelEdit()
            surface.error = ""
            surface.dashboardFocus = -1
        }
    }
    Connections {
        target: root.flow
        function onProfileChanging() { root.cancelEdit() }
    }
    Shortcut { sequence: "Ctrl+L"; enabled: root.interactive; onActivated: root.focusAddress() }
    Shortcut { sequence: "Ctrl+T"; enabled: root.interactive; onActivated: { root.flow.newTab(); root.focusAddress() } }
    Shortcut { sequence: "Ctrl+W"; enabled: root.interactive; onActivated: root.flow.closeTab(root.flow.selected) }
    Shortcut { sequence: "Ctrl+Tab"; enabled: root.interactive; onActivated: root.switchTab(1) }
    Shortcut { sequence: "Ctrl+Shift+Tab"; enabled: root.interactive; onActivated: root.switchTab(-1) }
    Shortcut { sequence: "Alt+Left"; enabled: root.interactive; onActivated: root.surface.command("back") }
    Shortcut { sequence: "Alt+Right"; enabled: root.interactive; onActivated: root.surface.command("forward") }
    Shortcut { sequences: ["F5","Ctrl+R"]; enabled: root.interactive; onActivated: root.surface.command("reload") }
    Shortcut { sequence: "F11"; enabled: root.interactive; onActivated: root.surface.command("fullscreen") }

    component Tool: Basic.AbstractButton {
        property real angle: 0
        property string glyph: ""
        property string mark: ""
        property int tool: -10
        width: root.buttonWidth
        height: 32
        opacity: enabled ? 1 : 0.36
        hoverEnabled: true
        Accessible.name: text
        Basic.ToolTip.text: text
        Basic.ToolTip.visible: hovered && text.length > 0
        Basic.ToolTip.delay: 550
        background: Rectangle {
            radius: 7
            color: parent.down ? Qt.alpha(Theme.accent,.23) : parent.hovered || parent.visualFocus ? Qt.alpha(Theme.accent,.13) : "transparent"
            border.color: root.surface.toolsFocused && root.surface.toolIndex === parent.tool ? Theme.focusGlow : "transparent"
            border.width: 2
        }
        contentItem: Item {
            MenuGlyph {
                visible: glyph.length > 0
                anchors.centerIn: parent
                width: 19; height: 19; ink: Theme.ink
                glyph: parent.parent.glyph
                rotation: parent.parent.angle
            }
            Text {
                anchors.centerIn: parent
                text: parent.parent.mark
                color: text === "★" ? "#c89932" : Theme.ink
                font.pixelSize: text.length > 2 ? 14 : 21
            }
        }
    }
    component Field: Basic.TextField {
        selectByMouse: true
        color: Theme.ink
        selectionColor: Theme.chassis
        selectedTextColor: Theme.accentInk
        placeholderTextColor: Theme.muted
        font.pixelSize: 15
        leftPadding: 13
        height: 36
        background: Rectangle {
            radius: 9
            color: Theme.paper
            border.color: parent.activeFocus ? Theme.accent : Qt.alpha(Theme.accent,.32)
            border.width: parent.activeFocus ? 2 : 1
        }
    }

    Rectangle {
        id: bar
        visible: height > 0
        width: parent.width; height: root.barHeight; radius: 10
        color: Theme.surfaceColor("#e7eee6")
        border.color: Qt.alpha(Theme.accent,.2)
        ListView {
            id: strip
            x: 8; y: 6; height: 34
            width: Math.min(count * 211, parent.width - allTabs.width - plus.width - 30)
            orientation: ListView.Horizontal
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            model: root.flow.tabs
            currentIndex: root.flow.tabs.findIndex(tab => tab.id === root.flow.selected)
            onCurrentIndexChanged: Qt.callLater(positionViewAtIndex, currentIndex, ListView.Contain)
            onWidthChanged: Qt.callLater(positionViewAtIndex, currentIndex, ListView.Contain)
            delegate: Item {
                id: tab
                required property var modelData
                readonly property bool current: modelData.id === root.flow.selected
                height: strip.height
                width: Math.max(152, Math.min(211, strip.width / Math.max(1, strip.count)))
                Rectangle {
                    anchors.fill: parent; anchors.rightMargin: 5
                    radius: 8
                    color: tab.current ? Theme.paper : Qt.alpha(Theme.accent, tabMouse.containsMouse ? .17 : .08)
                    border.color: Qt.alpha(Theme.accent,tab.current ? .38 : .1)
                    Rectangle {
                        x: 8; anchors.verticalCenter: parent.verticalCenter
                        width: 21; height: 21; radius: 6; color: Qt.alpha(Theme.accent,.14)
                        Image {
                            id: favicon
                            anchors.centerIn: parent; width: 16; height: 16
                            source: (tab.modelData.icon || "").startsWith("image://favicon/") ? tab.modelData.icon : ""
                        }
                        Text {
                            visible: favicon.status !== Image.Ready
                            anchors.centerIn: parent
                            text: tab.modelData.url === "about:blank" ? "+" : tab.modelData.title.slice(0,1).toUpperCase()
                            color: Theme.ink; font.pixelSize: 13
                        }
                    }
                    Text {
                        x: 37; width: parent.width - 71; anchors.verticalCenter: parent.verticalCenter
                        color: Theme.ink; font.pixelSize: 14; font.bold: tab.current
                        text: tab.modelData.url === "about:blank" ? "New tab" : tab.modelData.title; textFormat: Text.PlainText; elide: Text.ElideRight
                    }
                    MouseArea {
                        id: tabMouse
                        anchors.fill: parent; hoverEnabled: true
                        acceptedButtons: Qt.LeftButton | Qt.MiddleButton
                        onClicked: mouse => mouse.button === Qt.MiddleButton ? root.flow.closeTab(tab.modelData.id) : root.flow.select(tab.modelData.id)
                    }
                    Tool {
                        anchors.right: parent.right; width: 30; anchors.verticalCenter: parent.verticalCenter
                        text: "Close tab"; mark: "×"; onClicked: root.flow.closeTab(tab.modelData.id)
                    }
                }
            }
        }
        Tool {
            id: plus; x: strip.x + strip.width; y: 7
            text: "New tab"; mark: "+"; onClicked: { root.flow.newTab(); root.focusAddress() }
        }
        Tool {
            id: allTabs; anchors.right: parent.right; anchors.rightMargin: 8; y: 7
            text: "All tabs"; mark: "All tabs  ▾"; width: 87; tool: -1
            onClicked: root.surface.openPopup("tabs")
        }
        Row {
            id: nav; x: 6; y: 46
            Tool { text: "Back"; tool: 0; glyph: "arrow-up"; angle: -90; enabled: !!root.page && root.page.canGoBack; onClicked: root.surface.command("back") }
            Tool { text: "Forward"; tool: 1; glyph: "arrow-up"; angle: 90; enabled: !!root.page && root.page.canGoForward; onClicked: root.surface.command("forward") }
            Tool { text: root.page && root.page.loading ? "Stop" : "Reload"; tool: 2; glyph: root.page && root.page.loading ? "close" : "reload"; enabled: !root.surface.startPage; onClicked: root.surface.command("reload") }
            Tool { text: "Home"; glyph: "browser-home"; onClicked: root.surface.navigate("about:blank") }
        }
        Field {
            id: address; objectName: "desktop-browser-address"
            x: nav.x + nav.width + 7; y: 44; width: actions.x - x - 7
            rightPadding: 40; placeholderText: "Search or enter an address"
            onActiveFocusChanged: if (!activeFocus) text = root.url
            onAccepted: root.submit(text)
            Rectangle {
                anchors.fill: parent; radius: 9; color: "transparent"
                border.color: root.surface.toolsFocused && root.surface.toolIndex === -2 ? Theme.focusGlow : "transparent"
            }
            Tool {
                anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter
                mark: root.surface.currentBookmarked ? "★" : "☆"
                text: root.surface.currentBookmarked ? "Remove bookmark" : "Bookmark page"
                onClicked: root.url ? root.flow.toggleBookmark(root.url,root.page.title) : root.addBookmark()
            }
        }
        Row {
            id: actions; anchors.right: parent.right; anchors.rightMargin: 7; y: 46
            Tool { text: "Bookmarks"; tool: 3; glyph: "bookmark"; onClicked: root.surface.command("bookmarks") }
            Tool { text: "History"; tool: 4; glyph: "clock"; onClicked: root.surface.command("history") }
            Tool { text: "Downloads"; glyph: "download"; onClicked: shellController.downloads.begin() }
            Tool {
                text: "More"; tool: 5; glyph: "more"
                onClicked: root.more()
            }
        }
        Rectangle {
            visible: !!root.page && root.page.loading
            y: parent.height - 2; x: 7; height: 2; color: Theme.accent
            width: (parent.width - 14) * (root.page ? root.page.loadProgress : 0) / 100
        }
    }
    Tool {
        visible: root.surface.expanded
        anchors.right: parent.right; anchors.rightMargin: 12; y: 9
        text: "Exit full screen (Esc)"; glyph: "collapse"; z: 1
        background: Rectangle { radius: 8; color: Theme.paper; border.color: Theme.divider }
        onClicked: root.surface.command("fullscreen")
    }
    Item {
        visible: root.surface.startPage && root.flow.available
        id: startArea
        readonly property bool compact: height < 355
        anchors.fill: parent; anchors.topMargin: root.barHeight
        anchors.bottomMargin: 0
        Column {
            anchors.centerIn: parent
            width: Math.min(parent.width - 40, 650)
            spacing: startArea.compact ? 8 : 19
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Your corner of the web"
                font.family: Theme.displayFamily; font.pixelSize: startArea.compact ? 24 : 33; color: Theme.ink
            }
            Field {
                id: search; width: parent.width; height: startArea.compact ? 37 : 49; leftPadding: 48
                placeholderText: "Search or enter an address"
                onAccepted: root.submit(text)
                MenuGlyph { x: 16; anchors.verticalCenter: parent.verticalCenter; width: 21; height: 21; glyph: "search"; ink: Theme.accent }
            }
            Text {
                x: 8; color: Theme.ink; font.bold: true; font.pixelSize: 16
                text: root.flow.bookmarks.length ? "Bookmarks" : "Shortcuts"
            }
            GridView {
                id: tiles
                readonly property int columns: Math.min(5,Math.max(1,Math.floor(width / 116)),count || 1)
                width: parent.width
                height: Math.min(Math.ceil(count/columns), startArea.height >= 418 ? 2 : 1) * cellHeight
                cellWidth: width / columns; cellHeight: startArea.compact ? 86 : 113
                snapMode: GridView.SnapToRow
                model: root.surface.shortcuts.concat([{title:"Add bookmark"}])
                clip: true; boundsBehavior: Flickable.StopAtBounds
                delegate: Item {
                    required property int index
                    required property var modelData
                    width: tiles.cellWidth; height: tiles.cellHeight
                    Rectangle {
                        width: startArea.compact ? 52 : 75; height: width; radius: width * .28; y: 2
                        anchors.horizontalCenter: parent.horizontalCenter
                        color: Theme.surfaceColor(modelData.url ? root.paletteTiles[index%4] : "#e4ecdf")
                        border.width: 2
                        border.color: root.surface.dashboardFocus === index ? Theme.accent : hover.containsMouse ? Theme.rim : "transparent"
                        Text {
                            anchors.centerIn: parent; font.pixelSize: 30; color: Theme.dark ? Theme.ink : "#295452"
                            text: modelData.url ? modelData.symbol || modelData.title.slice(0,1).toUpperCase() : "+"
                        }
                    }
                    Text {
                        y: startArea.compact ? 59 : 85; x: 4; width: parent.width - 8; text: modelData.title; textFormat: Text.PlainText
                        horizontalAlignment: Text.AlignHCenter; elide: Text.ElideRight; font.pixelSize: 14; color: Theme.ink
                    }
                    MouseArea { id: hover; anchors.fill: parent; hoverEnabled: true; onClicked: root.choose(index) }
                }
            }
        }
    }
    Rectangle {
        visible: root.surface.popup === "add"; anchors.fill: parent; color: "#52102b27"
        MouseArea { anchors.fill: parent; onClicked: root.surface.dismiss() }
        Rectangle {
            width: Math.min(440,parent.width-24); height: 244; anchors.centerIn: parent
            color: Theme.paper; radius: 16; border.color: Theme.divider
            MouseArea { anchors.fill: parent }
            Column {
                x: 20; y: 18; width: parent.width-40; spacing: 10
                Text { text: "Add bookmark"; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 23 }
                Field { id: bookmarkUrl; placeholderText: "Website address"; width: parent.width; onAccepted: root.saveBookmark() }
                Field { id: bookmarkTitle; placeholderText: "Name (optional)"; width: parent.width; onAccepted: root.saveBookmark() }
                Text { id: invalid; visible: false; text: "Enter a valid website address"; color: Theme.ink; font.pixelSize: 13 }
            }
            Row {
                x: parent.width - width - 20; y: parent.height - 55; spacing: 10
                CapButton { width: 100; height: 36; textSize: 15; label: "Cancel"; tint: Theme.paper; onActivated: root.surface.dismiss() }
                CapButton { width: 100; height: 36; textSize: 15; label: "Save"; tint: Theme.green; onActivated: root.saveBookmark() }
            }
        }
    }
}
