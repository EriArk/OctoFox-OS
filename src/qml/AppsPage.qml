import QtQuick
import QtQuick.Controls as C

Item {
    id: root
    required property var flow
    required property var dashboard
    property bool active: false
    readonly property bool desktop: Theme.desktopLayout
    readonly property var quickRows: desktop && active ? flow.rail : []
    readonly property var runningRows: quickRows.filter(row=>row.running || row.launching)
    readonly property var pinnedRows: quickRows.filter(row=>row.railPinned)
    readonly property var categories: desktop && active ? flow.categories : []
    readonly property string section: flow.hiddenView ? "Hidden applications" : flow.desktopScope==="running" ? "Running applications" : flow.desktopScope==="pinned" ? "Pinned applications" : (categories.find(c=>c.id===flow.desktopScope)?.name || (flow.folderId && flow.rows[0]?.folderTitle) || "All applications")
    Binding { target: root.flow; property:"desktopNavigation"; delayed: true; value:root.desktop && root.active }
    function clearDesktopScope() { if ((!active || !desktop) && flow.desktopScope) flow.desktopScope="" }
    onDesktopChanged: Qt.callLater(clearDesktopScope)
    onActiveChanged: Qt.callLater(clearDesktopScope)
    function browse(scope) {
        if (scope==="hidden") { if(!flow.hiddenView) flow.showHidden(); return }
        if (flow.hiddenView) flow.showHidden()
        flow.desktopScope=scope
    }
    property bool quickOpen: false
    Binding { target: root.flow; property: "desktopFolders"; delayed: true; value: root.active ? root.organizedFolders : [] }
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
        x:14; y:5; width:Math.min(252,root.width*.22); height:Math.max(40,Math.min(nav.height+28,root.height-Theme.adventureTabHeight-10))
        radius:13; color:Theme.surface; border.color:Theme.divider
        Flickable {
            id: navScroll; anchors.fill: parent; anchors.margins: 8; clip: true
            contentHeight: nav.height+12; boundsBehavior: Flickable.StopAtBounds
            C.ScrollBar.vertical: C.ScrollBar {}
            function reveal() {
                const index=root.flow.scopeFocus
                if (index===4 || index===5) return
                const item=links.itemAt(index>5 ? index-2 : index)
                if (!item) return
                const top=nav.y+item.y
                if (top<contentY) contentY=top
                else if (top+item.height>contentY+height) contentY=top+item.height-height
            }
            Connections { target: root.flow; function onChanged() { if (root.flow.scopeFocus>=0) navScroll.reveal() } }
        Column {
            id:nav; y:6; width:navScroll.width; spacing:5
            Text { x:9; height:42; text:"Applications"; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:24 }
            Repeater {
                id: links
                model:[{name:"All applications",id:"",icon:"desktop"},{name:"Running",id:"running",icon:"game-controller"},
                       {name:"Pinned",id:"pinned",icon:"star"},{name:"Hidden applications",id:"hidden",icon:"folder"}].concat(root.categories)
                Rectangle {
                    id:navRow; required property var modelData; required property int index
                    objectName:"app-scope-"+modelData.id
                    width:nav.width; height:index<4 ? 40 : 34; radius:8
                    readonly property bool chosen: root.flow.hiddenView ? modelData.id==="hidden" : root.flow.desktopScope===modelData.id
                    color:chosen ? Theme.selection : hover.hovered ? Qt.alpha(Theme.accent,.07) : "transparent"
                    border.width:root.flow.scopeFocus===(index<4 ? index : index+2) ? 2 : 0; border.color:Theme.focusGlow
                    MenuGlyph {x:10; anchors.verticalCenter:parent.verticalCenter; width:20; height:20; glyph:navRow.modelData.icon}
                    Text {x:40; anchors.verticalCenter:parent.verticalCenter; width: parent.width-x-38; elide: Text.ElideRight; text:navRow.modelData.name; font.pixelSize:15; color:Theme.ink}
                    Text {anchors.right:parent.right; anchors.rightMargin:10; anchors.verticalCenter:parent.verticalCenter; text:navRow.modelData.id==="running" ? root.runningRows.length : navRow.modelData.id==="pinned" ? root.pinnedRows.length : navRow.modelData.count || ""; color:Theme.muted; font.pixelSize:13}
                    HoverHandler{id:hover}
                    TapHandler {onTapped:root.browse(navRow.modelData.id)}
                    Accessible.role:Accessible.Button; Accessible.name:modelData.name; Accessible.onPressAction:root.browse(modelData.id)
                }
            }
        }
        }
    }
    Item {
        id:heading
        visible:root.desktop; x:rail.x+rail.width+24; y:5; width:root.width-x-22; height:66
        DesktopSortButton {
            id: sortControl; objectName: "desktop-app-sort"
            anchors.right: parent.right; anchors.rightMargin: 255; y: 5
            visible: root.flow.desktopScope!=="running" && root.flow.desktopScope!=="pinned"
            selected: root.flow.scopeFocus===5
            label: ["A–Z", "Z–A", "Manual"][root.flow.appSort]
            onCycle: root.flow.cycleSort()
        }
        Text { width:parent.width-265-(sortControl.visible ? sortControl.width+10 : 0); elide:Text.ElideRight; textFormat:Text.PlainText; text:root.section; font.family:Theme.displayFamily; font.pixelSize:30; color:Theme.ink }
        Rectangle {
            objectName: "desktop-app-search"
            anchors.right: parent.right; y: 4; width: 245; height: 36; radius: 10
            color: Theme.surface; border.width: root.flow.scopeFocus===4 ? 2 : 1
            border.color: root.flow.scopeFocus===4 ? Theme.focusGlow : Theme.divider
            MenuGlyph { x: 10; y: 9; width: 18; height: 18; glyph: "search" }
            Text {
                x: 37; anchors.verticalCenter: parent.verticalCenter; width: parent.width-72
                text: root.flow.search || "Find an application"; textFormat: Text.PlainText
                color: root.flow.search ? Theme.ink : Theme.muted; elide: Text.ElideRight; font.pixelSize: 14
            }
            MouseArea { anchors.fill: parent; onClicked: root.flow.editSearch() }
            SocialIconButton { anchors.right: parent.right; y: 2; icon: "x"; label: "Clear search"
                visible: !!root.flow.search; onClicked: root.flow.applySearch("") }
        }
        Text {
            readonly property int count: root.desktop && root.active ? root.flow.rows.filter(row => !row.folder).length : 0
            y: 40; text: count + (count === 1 ? " application" : " applications")
                + (root.flow.appSort===2 && root.flow.canArrange ? "   ·   Drag to reorder" : "")
            font.pixelSize: 14; color: Theme.muted
        }
    }
    Row {
        id:activity; x:heading.x; y:heading.y+heading.height+5; width:heading.width; height:72; spacing:9
        visible:root.desktop && !root.flow.desktopScope && !root.flow.hiddenView && !root.flow.search && !root.flow.folderId && !root.flow.groupSource && root.runningRows.length>0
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
        text: root.flow.groupSource ? "Choose another application or a folder  ·  Back to cancel" : root.flow.status || (!root.desktop && root.flow.hiddenView ? "Hidden applications" : "")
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
                text: root.desktop && modelData.folder && modelData.members ? "Folder · " + modelData.members.length
                    : modelData.launching ? "Opening…" : modelData.minimized ? "Minimized" : modelData.running ? "Open" : ""
                color: Theme.muted; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter
            }
            DesktopShortcut {
                controller: root.desktop && !root.flow.hiddenView && (root.flow.appSort!==2 || root.flow.canArrange) && (!modelData.folder || modelData.id.startsWith("folder:apps:")) ? root.flow : null
                arrange: root.flow.appSort===2 && root.flow.canArrange
                itemId: modelData.id; title: modelData.name; application: true; folder: !!modelData.folder
            }
            MouseArea {
                id:mouse; hoverEnabled:root.desktop; anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: mouse => {
                    if (mouse.button === Qt.RightButton)
                        root.flow.pointerOptions(modelData.id, false, mapToItem(null, mouse.x, mouse.y))
                    else root.flow.open(index, false)
                }
                onPressAndHold: mouse => { if (!root.desktop || mouse.source!==Qt.MouseEventNotSynthesized) root.flow.options(index) }
            }
        }
    }
    Text {
        anchors.centerIn: grid; visible: !root.flow.rows.length
        text: root.flow.search ? "No matching applications" : root.flow.hiddenView ? "No hidden apps" : (!root.flow.ready ? "Loading applications…" : root.flow.desktopScope==="running" ? "No applications are running" : root.flow.desktopScope==="pinned" ? "Pin an application from its context menu" : "No applications found")
        color: Theme.muted; font.pixelSize: 18
    }
}
