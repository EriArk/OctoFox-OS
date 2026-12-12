import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    signal contextAt(point position)
    required property var flow
    required property bool takesFocus
    readonly property var state: flow.view
    readonly property var current: state.active ? right : left
    readonly property bool keys: takesFocus && !search.activeFocus && !current.editing
    readonly property bool compact: width < 960
    readonly property int unit: width < 760 ? 26 : compact ? 31 : 36
    readonly property bool hasItems: state.count > 0 && !state.busy
    readonly property bool canTransfer: hasSelection && !(state.active ? left : right).state.busy
    readonly property bool hasSelection: state.selected > 0 && hasItems
    property real split: state.ratio
    property real sidebar: state.sidebar
    property int dropSide: -1
    property int dropRow: -1
    function point(px,py) {
        const p = places.mapFromItem(root,px,py)
        if (py>=bar.y && py<bar.y+bar.height) {
            for (const group of [nav,viewModes]) for (const tool of group.children) {
                if (tool.control>=0 && tool.contains(tool.mapFromItem(root,px,py))) flow.focus("controls",tool.control)
            }
            if(search.contains(search.mapFromItem(root,px,py))) flow.focus("controls",3)
        } else if (places.contains(p)) {
            const i = places.indexAt(p.x,p.y+places.contentY)
            if (i>=0) flow.focus("places",i)
        } else {
            for (const pane of [left,right]) {
                if (!pane.visible) continue
                const row = pane.rowAt(px,py)
                if (row>=0) { flow.activatePane(pane.side); flow.select(row) }
            }
        }
    }
    function drag(point, label) {
        dropSide = -1
        dropRow = -1
        if (!label) { ghost.visible = false; return }
        ghost.visible = true
        ghost.x = Math.min(width-ghost.width,point.x+10)
        ghost.y = point.y+10
        ghost.text = label
        for (const pane of [left,right]) {
            if (!pane.visible || !pane.contains(pane.mapFromItem(root,point.x,point.y))) continue
            const row = pane.rowAt(point.x,point.y)
            dropRow = row>=0 && pane.entries[row].directory ? row : -1
            if (pane.side!==state.active || dropRow>=0) dropSide=pane.side
        }
    }
    function run(commandId) {
        root.forceActiveFocus()
        if (["copy","cut","trash","properties","rename"].includes(commandId)) flow.itemCommand(commandId)
        else flow.command(commandId)
    }
    function syncSearch() { search.text=state.query }
    property string query: state.query
    onQueryChanged: syncSearch()
    Component.onCompleted: syncSearch()
    onTakesFocusChanged: if (!takesFocus && visible && (search.activeFocus || current.editing)) root.forceActiveFocus()
    Shortcut { sequence: "Escape"; enabled: root.takesFocus && (search.activeFocus || root.current.editing); onActivated: { if (search.activeFocus) root.flow.setSearch(""); root.forceActiveFocus() } }
    Shortcut { sequence: "Ctrl+L"; enabled: root.takesFocus; onActivated: root.current.edit() }
    Shortcut { sequence: "Ctrl+F"; enabled: root.takesFocus; onActivated: { search.forceActiveFocus();search.selectAll() } }
    Shortcut { sequence: "Ctrl+C"; enabled: root.keys; onActivated: root.run("copy") }
    Shortcut { sequence: "Ctrl+X"; enabled: root.keys; onActivated: root.run("cut") }
    Shortcut { sequence: "Ctrl+V"; enabled: root.keys; onActivated: root.run("paste") }
    Shortcut { sequence: "Ctrl+A"; enabled: root.keys; onActivated: root.run("select-all") }
    Shortcut { sequence: "Ctrl+Shift+N"; enabled: root.keys; onActivated: root.run("new") }
    Shortcut { sequence: "Ctrl+H"; enabled: root.keys; onActivated: root.run("hidden") }
    Shortcut { sequence: "Ctrl+D"; enabled: root.keys; onActivated: root.run("bookmark") }
    Shortcut { sequence: "F2"; enabled: root.keys; onActivated: root.run("rename") }
    Shortcut { sequence: "F3"; enabled: root.keys; onActivated: root.run("dual") }
    Shortcut { sequence: "F5"; enabled: root.keys; onActivated: root.run("refresh") }
    Shortcut { sequence: "Delete"; enabled: root.keys; onActivated: root.run("trash") }
    Shortcut { sequence: "Alt+Return"; enabled: root.keys; onActivated: root.run("properties") }
    Shortcut { sequence: "Alt+Left"; enabled: root.keys && root.state.back; onActivated: root.run("back") }
    Shortcut { sequence: "Alt+Right"; enabled: root.keys; onActivated: root.run("forward") }
    Shortcut { sequence: "Alt+Up"; enabled: root.keys; onActivated: root.run("up") }
    Shortcut { sequence: "Tab"; enabled: root.keys && root.state.dual; onActivated: root.run("other") }
    Shortcut { sequences: ["Return","Enter"]; enabled: root.keys && root.state.area==="files"; onActivated: root.flow.itemCommand("open") }

    component Tool: Basic.AbstractButton {
        id: tool
        property string commandId
        property string glyphName
        property int control: -1
        property int angle: 0
        property bool chosen: false
        property string caption: ""
        width: root.unit
        height: 30
        opacity: enabled ? 1 : .36
        hoverEnabled: true
        focusPolicy: Qt.NoFocus
        Accessible.name: text
        Basic.ToolTip.text: text
        Basic.ToolTip.visible: hovered
        Basic.ToolTip.delay: 500
        onClicked: if (commandId) root.run(commandId)
        background: Rectangle {
            radius: 6
            color: tool.hovered || tool.down ? Qt.alpha(Theme.accent,.24) : tool.chosen ? Qt.alpha(Theme.accent,.15) : "transparent"
            border.color: root.state.area==="controls" && tool.control===root.state.controlIndex ? Theme.focusGlow : tool.chosen ? Qt.alpha(Theme.accent,.35) : "transparent"
        }
        contentItem: Item {
            MenuGlyph { anchors.centerIn: parent; width: 19; height: 19; glyph: tool.glyphName; rotation: tool.angle; visible: !!glyph; ink: Theme.ink }
            Text { anchors.centerIn: parent; text: tool.caption; font.pixelSize: tool.width < 144 && tool.caption.length>15 ? 11 : 13; color: Theme.ink }
        }
    }
    component Divider: MouseArea {
        width: 10
        cursorShape: Qt.SplitHCursor
        preventStealing: true
        Rectangle { anchors.centerIn: parent; width: 3; height: 36; radius: 1.5; color: parent.containsMouse || parent.pressed ? Theme.accent : Theme.divider }
        hoverEnabled: true
        onReleased: root.flow.setLayout(Math.round(root.sidebar),root.split)
    }
    Rectangle {
        id: bar; objectName: "desktop-files-toolbar"
        width: parent.width; height: 43; y: Theme.desktopLayout ? 16 : 9
        radius: 8; color: Theme.selection; border.color: Theme.divider
        Row {
            id: nav
            x: 6; y: 6; spacing: 1
            Tool { glyphName: "back"; text: "Back"; commandId: "back"; control: 0; enabled: root.state.back }
            Tool { glyphName: "chevron"; text: "Forward"; commandId: "forward"; control: 1; enabled: root.state.forward }
            Tool { glyphName: "chevron"; angle: -90; text: "Up"; commandId: "up"; control: 2 }
            Tool { glyphName: "reload"; text: "Refresh"; commandId: "refresh" }
            Item { width: 12; height: 30; Rectangle { anchors.centerIn: parent; width: 1; height: 22; color: Qt.alpha(Theme.accent,.28) } }
            Tool { width: root.compact ? root.unit : 111; text: "New folder"; caption: root.compact ? "+" : "+  New folder"; commandId: "new"; control: 5; chosen: true }
            Tool { glyphName: "files-copy"; text: "Copy"; commandId: "copy"; enabled: root.hasSelection }
            Tool { glyphName: "files-cut"; text: "Cut"; commandId: "cut"; enabled: root.hasSelection }
            Tool { glyphName: "files-paste"; text: "Paste"; commandId: "paste"; control: 6; enabled: root.state.paste }
            Tool { glyphName: "files-trash"; text: "Move to Trash"; commandId: "trash"; enabled: root.hasSelection && !root.state.url.startsWith("trash:") }
        }
        Basic.TextField {
            id: search
            anchors.right: viewModes.left; anchors.rightMargin: 9; y: 6
            width: Math.max(50,Math.min(258,viewModes.x-nav.width-28)); height: 30
            placeholderText: "Search in folder"; Accessible.name: placeholderText
            leftPadding: 29; rightPadding: 24; font.pixelSize: 13
            color: Theme.ink; placeholderTextColor: Theme.muted
            background: Rectangle { radius: 6; color: Theme.paper; border.color: search.activeFocus || (root.state.area==="controls" && root.state.controlIndex===3) ? Theme.accent : Theme.divider }
            MenuGlyph { x: 8; y: 7; width: 16; height: 16; glyph: "search"; ink: Theme.muted }
            Tool { anchors.right: parent.right; width: 24; glyphName: "close"; text: "Clear search"; visible: !!search.text; onClicked: root.flow.setSearch("") }
            onTextEdited: root.flow.setSearch(text)
            Keys.onReturnPressed: event => { event.accepted=true; Qt.callLater(() => root.forceActiveFocus()) }
            Keys.onEnterPressed: event => { event.accepted=true; Qt.callLater(() => root.forceActiveFocus()) }
            Keys.onEscapePressed: { root.flow.setSearch(""); root.forceActiveFocus() }
        }
        Row {
            id: viewModes
            anchors.right: parent.right; anchors.rightMargin: 6; y: 6; spacing: 3
            Tool { glyphName: "files-grid"; text: "Grid"; chosen: root.state.grid; control: chosen ? -1 : 4; commandId: chosen ? "" : "view" }
            Tool { glyphName: "files-list"; text: "List"; chosen: !root.state.grid; control: chosen ? -1 : 4; commandId: chosen ? "" : "view" }
            Tool { glyphName: "files-dual"; text: "Dual pane (F3)"; chosen: root.state.dual; commandId: "dual" }
            Tool { text: "Sort by"; caption: root.compact ? "⇅" : "Sort  ▾"; width: root.compact ? root.unit : 75; commandId: "sort" }
            Tool { glyphName: "more"; text: "More"; commandId: "more"; control: 7 }
        }
    }
    Rectangle {
        id: rail
        y: bar.y+bar.height+9; width: Math.min(root.sidebar,root.width*.26); height: parent.height-y-Theme.adventureTabHeight-6
        radius: 9; color: Qt.alpha(Theme.selection,.67); border.color: Theme.divider
        ListView {
            id: places
            anchors.fill: parent; anchors.margins: 7; anchors.bottomMargin: 44; clip: true
            model: root.flow.places
            currentIndex: root.state.placeIndex
            section.property: "section"
            section.delegate: Text {
                required property string section
                width: places.width; height: 32; leftPadding: 9; verticalAlignment: Text.AlignVCenter
                text: section.toUpperCase(); color: Theme.muted; font.pixelSize: 11; font.bold: true
            }
            delegate: Rectangle {
                required property int index
                required property var modelData
                width: places.width; height: 34; radius: 6
                color: root.state.url===modelData.url || placeMouse.containsMouse ? Qt.alpha(Theme.accent,.15) : "transparent"
                border.color: root.state.area==="places" && index===places.currentIndex ? Theme.focusGlow : "transparent"
                Accessible.role: Accessible.Button; Accessible.name: modelData.name
                FilesIcon { x: 9; y: 7; width: 20; height: 20; kind: modelData.icon }
                Text { x: 37; width: parent.width-x-4; anchors.verticalCenter: parent.verticalCenter; font.pixelSize: 14; color: Theme.ink; elide: Text.ElideRight; textFormat: Text.PlainText; text: modelData.name }
                MouseArea { id: placeMouse; anchors.fill: parent; hoverEnabled: true; onClicked: { root.forceActiveFocus();root.flow.navigate(modelData.url) } }
            }
            footer: Tool { width: places.width; text: "System"; caption: root.state.system ? "Hide system  ▴" : "System  ›"; commandId: "system" }
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
        }
        Tool { x: 7; y: parent.height-38; width: parent.width-14; text: "Bookmark folder"; caption: root.state.bookmarked ? "−  Remove bookmark" : "+  Add to places"; enabled: root.state.bookmarkable; commandId: "bookmark" }
    }
    Divider {
        x: rail.width; y: rail.y; height: rail.height
        onPositionChanged: mouse => { if (pressed) root.sidebar=Math.max(136,Math.min(root.width*.26,360,x+mouse.x)) }
    }
    Item {
        id: body
        x: rail.width+10; y: rail.y; width: parent.width-x; height: rail.height
        readonly property int paneHeight: height-(root.state.dual ? 42 : 0)
        readonly property real limit: Math.min(.49,250/width)
        DesktopFilePane { id: left; surface: root; side: 0; width: root.state.dual ? Math.round((body.width-10)*Math.max(body.limit,Math.min(1-body.limit,root.split))) : body.width; height: body.paneHeight }
        Divider {
            x: left.width; height: body.paneHeight; visible: root.state.dual
            onPositionChanged: mouse => { if (pressed) root.split=Math.max(body.limit,Math.min(1-body.limit,(x+mouse.x)/body.width)) }
        }
        DesktopFilePane { id: right; surface: root; side: 1; x: left.width+10; width: visible ? body.width-x : 0; height: body.paneHeight; visible: root.state.dual }
        Rectangle {
            visible: root.state.dual; width: body.width; y: body.paneHeight+6; height: 36
            radius: 7; color: Theme.selection
            Text {
                x: 12; width: actions.x-20; anchors.verticalCenter: parent.verticalCenter
                text: root.state.selected ? root.state.selected+" selected" : "Select files to transfer"
                color: Theme.muted; font.pixelSize: 13; elide: Text.ElideRight
            }
            Row {
                id: actions; anchors.right: parent.right; anchors.rightMargin: 5; y: 3; spacing: 6
                Tool { width: 130; chosen: true; text: "Copy to other pane"; caption: root.state.active ? "←  Copy to left" : "Copy to right  →"; commandId: "copy-other"; enabled: root.canTransfer }
                Tool { width: 130; chosen: true; text: "Move to other pane"; caption: root.state.active ? "←  Move to left" : "Move to right  →"; commandId: "move-other"; enabled: root.canTransfer }
            }
        }
    }
    Text {
        id: ghost
        visible: false; padding: 7; z: 4; color: Theme.ink; font.pixelSize: 13; textFormat: Text.PlainText
        width: Math.min(210,implicitWidth); elide: Text.ElideRight
        Rectangle { anchors.fill: parent; z: -1; radius: 6; color: Theme.yellow; border.color: Theme.accent }
    }
}
