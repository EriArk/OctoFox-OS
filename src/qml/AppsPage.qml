import QtQuick

Item {
    id: root
    required property var flow
    required property var dashboard
    property bool active: false
    readonly property bool desktop: Theme.desktopLayout
    readonly property var quickRows: desktop && active ? flow.rail : []
    readonly property var runningRows: quickRows.filter(row=>row.running || row.launching)
    readonly property var pinnedRows: quickRows.filter(row=>row.railPinned)
    readonly property string section: flow.hiddenView ? "Hidden applications" : flow.desktopScope==="running" ? "Running applications" : flow.desktopScope==="pinned" ? "Pinned applications" : (flow.desktopFolders.find(f=>f.id===flow.folderId)?.name || "All applications")
    Binding { target: root.flow; property:"desktopNavigation"; value:root.desktop && root.active }
    function clearDesktopScope() { if ((!active || !desktop) && flow.desktopScope) flow.desktopScope="" }
    onDesktopChanged: Qt.callLater(clearDesktopScope)
    onActiveChanged: Qt.callLater(clearDesktopScope)
    function browse(scope) {
        if (scope==="hidden") { if(!flow.hiddenView) flow.showHidden(); return }
        if (flow.hiddenView) flow.showHidden()
        flow.desktopScope=scope
    }
    property bool quickOpen: false
    Binding { target: root.flow; property: "desktopFolders"; value: root.active ? root.organizedFolders : [] }
    // Updating the rail emits shell.changed. Let the quickOpen binding settle first.
    Binding { target: root.flow; property: "quickFolders"; delayed: true; value: root.quickOpen ? root.organizedFolders : [] }
    readonly property var organizedFolders: {
        if (!Theme.desktopProfile || !(root.active || root.quickOpen)) return []
        const items = root.dashboard.desktopLayout
        return items.filter(item => item.id.startsWith("folder:")).map(folder => ({
            id: folder.id, name: folder.title, icon: "folder", folder: true,
            members: items.filter(item => item.folder === folder.id && item.id.startsWith("app:"))
                          .map(item => item.id.substring(4))
        })).filter(folder => folder.members.length > 0)
    }
    Rectangle {
        id:rail
        visible:root.desktop
        x:14; y:5; width:Math.min(252,root.width*.22); height:nav.height+28
        radius:13; color:Theme.surface; border.color:Theme.divider
        Column {
            id:nav; x:8; y:14; width:parent.width-16; spacing:5
            Text { x:9; height:42; text:"Applications"; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:24 }
            Repeater {
                model:[{name:"All applications",id:"",icon:"desktop"},{name:"Running",id:"running",icon:"game-controller"},
                       {name:"Pinned",id:"pinned",icon:"star"},{name:"Hidden applications",id:"hidden",icon:"folder"}]
                Rectangle {
                    id:navRow; required property var modelData; required property int index
                    width:nav.width; height:42; radius:8
                    readonly property bool chosen: root.flow.hiddenView ? modelData.id==="hidden" : root.flow.desktopScope===modelData.id
                    color:chosen ? Theme.selection : hover.hovered ? Qt.alpha(Theme.accent,.07) : "transparent"
                    border.width:root.flow.scopeFocus===index ? 2 : 0; border.color:Theme.focusGlow
                    MenuGlyph {x:10; anchors.verticalCenter:parent.verticalCenter; width:20; height:20; glyph:navRow.modelData.icon}
                    Text {x:40; anchors.verticalCenter:parent.verticalCenter; text:navRow.modelData.name; font.pixelSize:15; color:Theme.ink}
                    Text {anchors.right:parent.right; anchors.rightMargin:10; anchors.verticalCenter:parent.verticalCenter; text:navRow.modelData.id==="running" ? root.runningRows.length : navRow.modelData.id==="pinned" ? root.pinnedRows.length : ""; color:Theme.muted; font.pixelSize:13}
                    HoverHandler{id:hover}
                    TapHandler {onTapped:root.browse(navRow.modelData.id)}
                    Accessible.role:Accessible.Button; Accessible.name:modelData.name; Accessible.onPressAction:root.browse(modelData.id)
                }
            }
        }
    }
    Item {
        id:heading
        visible:root.desktop; x:rail.x+rail.width+24; y:5; width:root.width-x-22; height:66
        Text { text:root.section; font.family:Theme.displayFamily; font.pixelSize:30; color:Theme.ink }
        Text { y:40; text:root.flow.rows.length+(root.flow.rows.length===1 ? " application" : " applications"); font.pixelSize:14; color:Theme.muted}
    }
    Row {
        id:activity; x:heading.x; y:heading.y+heading.height+5; width:heading.width; height:72; spacing:9
        visible:root.desktop && !root.flow.desktopScope && !root.flow.hiddenView && root.runningRows.length>0
        readonly property var shown:visible ? root.runningRows.slice(0,Math.max(1,Math.floor(width/245))) : []
        Repeater {
            model:activity.shown
            Rectangle {
                required property var modelData
                width:Math.min(285,(activity.width-activity.spacing*(activity.shown.length-1))/Math.max(1,activity.shown.length)); height:64
                radius:10; color:Theme.selection; border.color:Theme.divider
                Image {x:12; y:10; width:44; height:44; source:"image://desktop-app/"+encodeURIComponent(modelData.icon || "application-x-executable"); fillMode:Image.PreserveAspectFit }
                Text {x:66; y:10; width:parent.width-x-16; text:modelData.name; elide:Text.ElideRight; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:17}
                Text {x:66; y:35; text:modelData.launching?"Opening…":modelData.minimized?"Minimized":"Open"; color:Theme.muted; font.pixelSize:13}
                TapHandler {onTapped:{const i=root.quickRows.findIndex(row=>row.id===modelData.id); if(i>=0)root.flow.open(i,true)} }
            }
        }
    }
    Text {
        id: notice
        x: root.desktop ? heading.x : 12; y: root.desktop ? (activity.visible ? activity.y+activity.height : heading.y+heading.height) : 0; width: parent.width - x - 12
        text: root.flow.status || (!root.desktop && root.flow.hiddenView ? "Hidden applications" : "")
        color: root.flow.status ? Theme.textColor("#96502d") : Theme.muted; font.pixelSize: 14
        elide: Text.ElideRight
    }
    GridView {
        id: grid; objectName: "apps-grid"
        anchors { fill: parent; leftMargin:root.desktop ? heading.x : 0; rightMargin:root.desktop ? 16 : 0; topMargin:root.desktop ? notice.y+(notice.text?29:4) : notice.text ? 32 : 10; bottomMargin: root.desktop ? Theme.adventureTabHeight : 8 }
        readonly property int columns: Theme.desktopLayout ? Theme.fittedColumns(width, 154) : 5
        Binding { target: root.flow; property: "gridColumns"; value: grid.columns }
        onColumnsChanged: Qt.callLater(() => { if (currentIndex >= 0) positionViewAtIndex(currentIndex, GridView.Contain) })
        clip: true; cellWidth: width / columns; cellHeight:root.desktop ? 150 : 132
        model: root.flow.rows; currentIndex: root.flow.railFocused || (root.desktop && root.flow.scopeFocus>=0) ? -1 : root.flow.focusIndex
        onCurrentIndexChanged: if (currentIndex >= 0) positionViewAtIndex(currentIndex, GridView.Contain)
        delegate: Item {
            required property var modelData
            required property int index
            objectName: "app-cell-"+index
            width: grid.cellWidth; height: grid.cellHeight
            Accessible.role: Accessible.Button
            Accessible.name: modelData.name + (modelData.launching ? ", Opening" : modelData.minimized ? ", Minimized" : modelData.running ? ", Open" : "")
            Accessible.onPressAction: root.flow.open(index)
            Rectangle {
                anchors.fill:parent; anchors.margins:4; radius:12; visible:root.desktop
                color:grid.currentIndex===index ? Theme.selection : mouse.containsMouse ? Qt.alpha(Theme.accent,.09) : Theme.surface
                border.color:grid.currentIndex===index ? Theme.focusGlow : Theme.divider; border.width:grid.currentIndex===index ? 2 : 1
            }
            Image {
                anchors.horizontalCenter: parent.horizontalCenter; y: root.desktop ? 12 : 7; width: root.desktop ? 76 : 58; height: width
                source: "image://desktop-app/" + encodeURIComponent(modelData.icon || "application-x-executable")
                sourceSize.width: 96; sourceSize.height: 96; fillMode: Image.PreserveAspectFit
            }
            Text {
                x: 10; y: root.desktop ? 93 : 77; width: parent.width - 20; height: 34; text: modelData.name
                horizontalAlignment: Text.AlignHCenter; color: Theme.ink; font.pixelSize: root.desktop ? 15 : 13
                maximumLineCount: 2; wrapMode: Text.Wrap; elide: Text.ElideRight
                font.bold: grid.currentIndex === index
            }
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter; y: 70; width: 30; height: 3; radius: 1.5
                color: Theme.focusGlow; visible: !root.desktop && grid.currentIndex === index
            }
            Text {
                x: 8; y: root.desktop ? 128 : 113; width: parent.width-16
                text: modelData.launching ? "Opening…" : modelData.minimized ? "Minimized" : modelData.running ? "Open" : ""
                color: Theme.muted; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter
            }
            MouseArea {
                id:mouse; hoverEnabled:root.desktop; anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: mouse => {
                    if (mouse.button === Qt.RightButton)
                        root.flow.pointerOptions(modelData.id, false, mapToItem(null, mouse.x, mouse.y))
                    else root.flow.open(index, false)
                }
                onPressAndHold: root.flow.options(index)
            }
        }
    }
    Text {
        anchors.centerIn: grid; visible: !root.flow.rows.length
        text: root.flow.hiddenView ? "No hidden apps" : (!root.flow.ready ? "Loading applications…" : root.flow.desktopScope==="running" ? "No applications are running" : root.flow.desktopScope==="pinned" ? "Pin an application from its context menu" : "No applications found")
        color: Theme.muted; font.pixelSize: 18
    }
}
