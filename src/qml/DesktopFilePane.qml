import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: pane
    required property var surface
    required property int side
    readonly property var flow: surface.flow
    readonly property var state: side ? flow.rightView : flow.leftView
    readonly property var entries: side ? flow.rightRows : flow.leftRows
    readonly property bool current: surface.state.active === side
    readonly property bool editing: path.activeFocus
    readonly property bool grid: state.grid
    readonly property bool targetPane: surface.dropSide === side
    readonly property bool full: width >= 620
    readonly property int sizeX: width-(full ? 236 : 100)
    readonly property int typeX: sizeX-142
    readonly property int nameWidth: full ? typeX : sizeX
    readonly property int columns: grid ? Math.max(1,Math.floor(files.width/136)) : 1
    readonly property bool ready: current && visible
    function syncColumns() { if (ready) flow.setColumns(columns) }
    onColumnsChanged: syncColumns()
    onReadyChanged: syncColumns()
    Component.onCompleted: syncColumns()
    function activate() { surface.forceActiveFocus();flow.activatePane(side) }
    function edit() {
        activate()
        path.text=state.path
        path.visible=true
        path.forceActiveFocus()
        path.selectAll()
    }
    function rowAt(px,py) {
        const p=files.mapFromItem(surface,px,py)
        if (!files.contains(p)) return -1
        return files.indexAt(p.x+files.contentX,p.y+files.contentY)
    }
    function order(column) { activate();flow.sortBy(column) }
    function reveal() { if (files.count && files.currentIndex>=0) files.positionViewAtIndex(files.currentIndex,GridView.Contain) }
    Connections {
        target: pane.flow
        function onScrollRequested(direction) {
            if (pane.ready) files.contentY=Math.max(files.originY, Math.min(files.originY+files.contentHeight-files.height,files.contentY+direction*files.cellHeight))
        }
    }
    MouseArea { anchors.fill: parent; onPressed: pane.activate() }
    Rectangle {
        anchors.fill: parent
        radius: 9
        color: "transparent"
        border.width: pane.targetPane ? 2 : 1
        border.color: pane.targetPane ? Theme.focusGlow : pane.current && pane.surface.state.dual ? Theme.accent : Theme.divider
    }
    Rectangle {
        id: address
        x: 1; y: 1; width: parent.width-2; height: 38; radius: 8
        color: pane.current ? Theme.selection : Qt.alpha(Theme.divider,.5)
        Flickable {
            id: crumbs
            x: 8; width: editButton.x-12; height: parent.height
            clip: true; contentWidth: trail.width; contentHeight: height
            function follow() {
                const last=Math.max(0,contentWidth-width)
                const active=pane.current && pane.surface.state.area==="crumbs" ? parts.itemAt(pane.surface.state.controlIndex) : null
                contentX=active ? Math.max(0,Math.min(last,active.x+active.width-width)) : last
            }
            onContentWidthChanged: follow()
            onWidthChanged: follow()
            Connections { target: pane.flow; function onChanged() { if(pane.current && pane.surface.state.area==="crumbs") crumbs.follow() } }
            Row {
                id: trail
                Repeater {
                    id: parts
                    model: pane.state.crumbs
                    delegate: Text {
                        required property int index
                        required property var modelData
                        text: (index ? "›   " : "")+modelData.label
                        textFormat: Text.PlainText; font.pixelSize: 14; font.bold: true
                        verticalAlignment: Text.AlignVCenter; height: 38; leftPadding: 6; rightPadding: 4
                        width: Math.min(implicitWidth,crumbs.width*.85); elide: Text.ElideMiddle
                        color: crumb.containsMouse || (pane.current && pane.surface.state.area==="crumbs" && index===pane.surface.state.controlIndex) ? Theme.accent : Theme.ink
                        font.underline: crumb.containsMouse || (pane.current && pane.surface.state.area==="crumbs" && index===pane.surface.state.controlIndex)
                        Accessible.role: Accessible.Button; Accessible.name: modelData.label
                        MouseArea { id: crumb; anchors.fill: parent; hoverEnabled: true; onClicked: { pane.activate();pane.flow.navigate(modelData.url) } }
                    }
                }
            }
        }
        Basic.AbstractButton {
            id: editButton
            anchors.right: parent.right; width: pane.surface.state.dual ? 40 : 104; height: 38
            Accessible.name: "Edit path"; focusPolicy: Qt.NoFocus
            onClicked: pane.edit()
            Text { visible: !pane.surface.state.dual; text: "Edit path"; y: 10; font.pixelSize: 13; color: Theme.muted }
            MenuGlyph { x: parent.width-29; y: 11; width: 16; height: 16; glyph: "files-edit"; ink: Theme.muted }
        }
        Basic.TextField {
            id: path
            visible: false; anchors.fill: parent; anchors.margins: 3; selectByMouse: true
            Accessible.name: "Folder path"; font.pixelSize: 14; color: Theme.ink
            background: Rectangle { color: Theme.paper; border.color: Theme.accent; radius: 5 }
            onActiveFocusChanged: if (!activeFocus) visible=false
            function submit() { const url=text;pane.activate();if (url) pane.flow.navigate(url) }
            Keys.onReturnPressed: event => { event.accepted=true; Qt.callLater(path.submit) }
            Keys.onEnterPressed: event => { event.accepted=true; Qt.callLater(path.submit) }
            Keys.onEscapePressed: pane.activate()
        }
    }
    component Header: Text {
        required property string column
        required property string label
        height: 30; verticalAlignment: Text.AlignVCenter; color: Theme.muted; font.pixelSize: 12; font.bold: true
        text: label+(pane.state.sort===column ? (pane.state.descending ? "  ↓" : "  ↑") : "")
        Accessible.role: Accessible.Button; Accessible.name: label
        MouseArea { anchors.fill: parent; onClicked: pane.order(parent.column) }
    }
    Item {
        y: 40; width: parent.width; height: 30; visible: !pane.grid
        Header { x: 16; width: pane.nameWidth-16; column: "name"; label: "Name" }
        Header { visible: pane.full; x: pane.typeX; width: 142; column: "type"; label: "Type" }
        Header { x: pane.sizeX; width: 92; column: "size"; label: "Size" }
        Header { visible: pane.full; x: pane.sizeX+100; width: 125; column: "mtime"; label: "Modified" }
    }
    GridView {
        id: files
        x: 5; y: pane.grid ? 47 : 70; width: Math.max(1,parent.width-10); height: Math.max(1,parent.height-y-31)
        clip: true; boundsBehavior: Flickable.StopAtBounds
        model: pane.entries
        currentIndex: pane.state.index
        cellWidth: Math.floor(width/pane.columns); cellHeight: pane.grid ? 119 : 43
        keyNavigationEnabled: false
        onCurrentIndexChanged: Qt.callLater(pane.reveal)
        onCellWidthChanged: Qt.callLater(pane.reveal)
        onCellHeightChanged: Qt.callLater(pane.reveal)
        Basic.ScrollBar.vertical: Basic.ScrollBar { z: 4 }
        delegate: Item {
            id: entry; objectName: "desktop-file-"+pane.side+"-"+index
            required property var modelData
            required property int index
            readonly property bool cursor: pane.current && pane.surface.state.area==="files" && index===pane.state.index
            width: files.cellWidth; height: files.cellHeight
            Accessible.role: Accessible.ListItem; Accessible.name: modelData.name; Accessible.selected: modelData.selected
            Accessible.onPressAction: { pane.activate();pane.flow.select(index);pane.flow.itemCommand("open") }
            Rectangle {
                anchors.fill: parent; anchors.margins: pane.grid ? 4 : 1; radius: 7
                color: pane.targetPane && pane.surface.dropRow===index ? Theme.green : modelData.selected ? Qt.alpha(Theme.yellow,.3) : mouse.hovered===index ? Theme.selection : "transparent"
                border.color: entry.cursor ? Theme.focusGlow : modelData.selected ? Theme.yellow : "transparent"
            }
            FilesIcon {
                id: icon
                width: pane.grid ? 70 : 30; height: width
                x: pane.grid ? (parent.width-width)/2 : 10; y: pane.grid ? 8 : 6
                kind: modelData.directory ? "folder" : modelData.icon || "file"; preview: modelData.preview || ""
            }
            Text {
                x: pane.grid ? 9 : 49; y: pane.grid ? 80 : 0
                height: pane.grid ? 34 : parent.height; width: pane.grid ? parent.width-18 : pane.nameWidth-x-13
                text: modelData.name; textFormat: Text.PlainText; color: Theme.ink; font.pixelSize: 14
                elide: Text.ElideMiddle; wrapMode: pane.grid ? Text.WrapAnywhere : Text.NoWrap; maximumLineCount: pane.grid ? 2 : 1
                horizontalAlignment: pane.grid ? Text.AlignHCenter : Text.AlignLeft; verticalAlignment: pane.grid ? Text.AlignTop : Text.AlignVCenter
            }
            Text { visible: !pane.grid && pane.full; x: pane.typeX-5; width: 130; elide: Text.ElideRight; anchors.verticalCenter: parent.verticalCenter; text: modelData.type || ""; color: Theme.muted; font.pixelSize: 13 }
            Text { visible: !pane.grid; x: pane.sizeX-5; width: 91; elide: Text.ElideRight; anchors.verticalCenter: parent.verticalCenter; text: modelData.sizeLabel; color: Theme.muted; font.pixelSize: 13 }
            Text { visible: !pane.grid && pane.full; x: pane.sizeX+95; anchors.verticalCenter: parent.verticalCenter; text: modelData.modified; color: Theme.muted; font.pixelSize: 13 }
            Rectangle { visible: !pane.grid; width: parent.width-16; x: 8; height: 1; y: parent.height-1; color: Theme.divider }
        }
        MouseArea {
            id: mouse
            parent: files
            width: files.width-9; height: files.height; z: 2
            hoverEnabled: true; acceptedButtons: Qt.LeftButton | Qt.RightButton
            property int hovered: -1
            property int sourceRow: -1
            property point origin
            property bool dragging: false
            function hit(e) { return files.indexAt(e.x+files.contentX,e.y+files.contentY) }
            onExited: hovered=-1
            onPressed: e => {
                pane.activate()
                origin=Qt.point(e.x,e.y)
                sourceRow=hit(e)
                if (e.button===Qt.RightButton) {
                    if (sourceRow>=0 && !pane.entries[sourceRow].selected) pane.flow.pick(sourceRow,false,false)
                    pane.flow.context(sourceRow,true)
                    if (Theme.desktopLayout && pane.flow.view.menuOpen)
                        pane.surface.contextAt(mapToItem(null,e.x,e.y))
                }
            }
            onPositionChanged: e => {
                hovered=hit(e)
                if (!(pressedButtons & Qt.LeftButton) || sourceRow<0) return
                if (Math.hypot(e.x-origin.x,e.y-origin.y)>8) dragging=true
                if (dragging && pane.entries[sourceRow]) pane.surface.drag(mapToItem(pane.surface,e.x,e.y),pane.entries[sourceRow].name)
            }
            onCanceled: { dragging=false;pane.surface.drag(null,"") }
            onReleased: e => {
                if (e.button!==Qt.LeftButton) return
                if (dragging) {
                    const side=pane.surface.dropSide, folder=pane.surface.dropRow
                    dragging=false;pane.surface.drag(null,"")
                    if (side>=0) pane.flow.transfer(!!(e.modifiers & Qt.ShiftModifier),sourceRow,side,folder)
                } else if (sourceRow>=0) pane.flow.pick(sourceRow,!!(e.modifiers & Qt.ControlModifier),!!(e.modifiers & Qt.ShiftModifier))
                else pane.flow.command("clear-selection")
            }
            onDoubleClicked: e => {
                const i=hit(e)
                if (i>=0 && e.button===Qt.LeftButton) { pane.flow.select(i);pane.flow.itemCommand("open") }
            }
        }
    }
    Text {
        anchors.centerIn: files; visible: !pane.state.count && !pane.state.error
        text: pane.state.busy ? "Loading…" : pane.state.query ? "No matching files" : "Empty folder"
        color: Theme.muted; font.pixelSize: 15
    }
    Text {
        x: 13; y: parent.height-25; width: parent.width-26; elide: Text.ElideMiddle
        text: pane.state.error || (pane.state.busy ? "Loading…" : pane.state.count+(pane.state.count===1 ? " item" : " items")+(pane.state.selected ? "    ·    "+pane.state.selected+" selected" : ""))
        textFormat: Text.PlainText; color: pane.state.error ? Theme.textColor("#a04849") : Theme.muted; font.pixelSize: 12
    }
}
