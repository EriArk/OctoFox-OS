import QtQuick
Item {
    id: root
    required property var flow
    readonly property bool protectedDialog: Object.keys(flow.dialog).length > 0
    visible: protectedDialog || flow.view.menuOpen
    property point origin: Qt.point(-1,-1)
    property string target: ""
    property var selection: []
    function anchor(point) {
        target=flow.view.menuUrl || ""
        selection=flow.rows.filter(r=>r.selected).map(r=>r.url).sort()
        origin=mapFromItem(null,point.x,point.y)
    }
    readonly property bool compact: visible && Theme.desktopLayout && origin.x>=0 && !protectedDialog
    readonly property var entry: compact && target ? flow.rows.find(r=>r.url===target) : null
    onVisibleChanged: if (!visible) origin=Qt.point(-1,-1)
    onProtectedDialogChanged: if (protectedDialog) origin=Qt.point(-1,-1)
    function valid() {
        if (!compact || !flow.view.menuOpen || (target && target!==":sort" && !entry) || target!==(flow.view.menuUrl || "")) return false
        const current=flow.rows.filter(r=>r.selected).map(r=>r.url).sort()
        return current.length===selection.length && current.every((url,i)=>url===selection[i])
    }
    Connections {
        target: root.flow
        function onRowsChanged() {
            if (root.compact && !root.valid()) root.flow.command("dismiss")
        }
    }
    PointerCard {
        visible: root.compact
        origin: root.origin; tint: Theme.yellow
        title: root.target===":sort" ? "Sort by" : root.selection.length>1 && root.entry ? root.selection.length+" selected" : root.entry?.name || root.flow.view.path || "Files"
        subtitle: root.entry ? root.flow.view.path.split("/").filter(Boolean).pop() || "/" : "Folder actions"
        glyph: root.entry && !root.entry.directory ? "file" : "folder"
        current: root.flow.view.menuIndex
        actions: !visible ? [] : root.flow.menu.map(row=>({
            id:row.id, label:row.label, danger:["delete","trash"].includes(row.id),
            glyph:({open:"folder",copy:"files-copy",cut:"files-cut",rename:"pencil",trash:"files-trash",delete:"files-trash",
                properties:"info",refresh:"reload",dual:"files-dual",bookmark:"bookmark",select:"files-grid"})[row.id] || "chevron"
        }))
        onDismissed: root.flow.command("dismiss")
        onChosen: action => {
            if (!root.valid() || !root.flow.menu.some(row=>row.id===action.id)) { root.flow.command("dismiss"); return }
            root.flow.command(action.id)
            if (action.id==="sort" && root.flow.view.menuOpen) root.target=root.flow.view.menuUrl
        }
    }
    Rectangle { visible: !root.compact; anchors.fill: parent; color: Theme.surfaceColor("#65162723"); MouseArea { anchors.fill: parent; onClicked: if(!root.protectedDialog)root.flow.command("dismiss") } }
    Rectangle {
        visible: !root.compact; anchors.centerIn: parent; width: Math.min(370,parent.width-44); height: Math.min(parent.height-24, body.implicitHeight+28)
        radius: 16; color: Theme.paper; border.width: 2; border.color: Theme.rim
        Column { id: body; x: 14; y: 14; width: parent.width-28; spacing: 6
            Text { visible: root.protectedDialog; width: parent.width; text: root.flow.dialog.title || ""; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 20; wrapMode: Text.Wrap; textFormat: Text.PlainText }
            Text { visible: root.protectedDialog; width: parent.width; text: root.flow.dialog.text || ""; color: Theme.muted; font.pixelSize: 12; wrapMode: Text.WrapAnywhere; maximumLineCount: 4; elide: Text.ElideRight; textFormat: Text.PlainText }
            Repeater { model: root.protectedDialog ? root.flow.dialog.actions || [] : root.flow.menu
                Rectangle { required property var modelData; required property int index; width: body.width; height: Theme.desktopProfile && !root.protectedDialog ? Math.min(29,Math.floor((root.height-52)/Math.max(1,root.flow.menu.length))-6) : 29; radius: 6
                    color: (root.protectedDialog ? root.flow.view.dialogIndex : root.flow.view.menuIndex) === index ? Theme.yellow : "transparent"
                    Text { x: 10; anchors.verticalCenter: parent.verticalCenter; text: modelData.label; font.pixelSize: 13; color: modelData.id === "delete" ? Theme.textColor("#984b51") : Theme.ink }
                    MouseArea { anchors.fill: parent; onClicked: root.protectedDialog ? root.flow.answer(index) : root.flow.command(modelData.id) }
                }
            }
        }
    }
}
