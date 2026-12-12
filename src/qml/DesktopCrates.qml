import QtQuick
import QtQuick.Controls as C

Item {
    id: root
    required property var flow
    signal pointerProject(string projectId, point position)
    readonly property bool narrow: width<1220 || height<490
    readonly property color accent: flow.current.color || Theme.rim
    readonly property string heading: flow.section==="installed" ? "Installed" : flow.section==="updates" ? "Updates" : flow.current.title || ""
    function inspect(entry, origin) {
        const id=entry.id
        if (!flow.opened) flow.open(flow.focusIndex,true)
        flow.openProject(entry.index)
        if (origin && flow.detailOpen && flow.project.id===id) pointerProject(id,origin)
    }
    Binding { target: root.flow; property: "gridColumns"; value: gallery.columns }

    Text {
        id: title; y: 3; text: "Crates"; color: Theme.ink
        font.family: Theme.displayFamily; font.pixelSize: 29
    }
    Text {
        x: title.width+16; y: 13; width: search.x-x-15; elide: Text.ElideRight
        text: root.flow.syncStatus || root.flow.current.subtitle || ""
        textFormat: Text.PlainText; font.pixelSize: 15; color: Theme.muted
    }
    Rectangle {
        id: search; objectName: "desktop-crate-search"
        anchors.right: parent.right; y: 3; width: Math.min(340,parent.width*.28); height: 35
        radius: 10; color: Theme.surface; border.color: Theme.divider
        MenuGlyph { x: 10; y: 8; width: 18; height: 18; glyph: "search" }
        Text {
            x: 38; anchors.verticalCenter: parent.verticalCenter; width: parent.width-76
            text: root.flow.query || "Search projects"; textFormat: Text.PlainText
            color: root.flow.query ? Theme.ink : Theme.muted; elide: Text.ElideRight; font.pixelSize: 14
        }
        Accessible.role: Accessible.Button; Accessible.name: "Search projects"
        Accessible.onPressAction: root.flow.editSearch()
        MouseArea { anchors.fill: parent; onClicked: root.flow.editSearch() }
        SocialIconButton { anchors.right: parent.right; y: 1; icon: "x"; label: "Clear search"
            visible: !!root.flow.query; onClicked: root.flow.applySearch("") }
    }
    Row {
        id: shelf; width: parent.width; y: 44; spacing: 8
        height: Math.min(154,Math.max(78,root.height*.21))
        Repeater {
            model: root.flow.crates
            CrateTile {
                required property int index
                required property var modelData
                entry: modelData; shelf: true
                width: (root.width-40)/6; height: parent.height
                lifted: root.flow.focusIndex===index && !root.flow.section
                selected: lifted && !root.flow.opened
                Rectangle {
                    anchors.fill: parent; radius: 14; z: -1
                    color: parent.lifted ? Qt.alpha(root.accent,.23) : hover.hovered ? Theme.selection : "transparent"
                }
                HoverHandler { id: hover }
                onActivated: root.flow.browse(index,"")
            }
        }
    }
    Rectangle { y: shelf.y+shelf.height+6; width: root.width; height: 1; color: Theme.divider }
    Item {
        id: headingRow; y: shelf.y+shelf.height+12; width: root.width; height: 40
        Text {
            id: name; text: root.heading
            anchors.verticalCenter: parent.verticalCenter
            font.family: Theme.displayFamily; font.pixelSize: 24; color: Theme.ink
        }
        Text {
            x: name.width+13; anchors.verticalCenter: parent.verticalCenter
            text: root.flow.projectCount + (root.flow.projectCount===1 ? " project" : " projects")
            font.pixelSize: 14; color: Theme.muted
        }
        DesktopSortButton {
            objectName: "desktop-crate-sort"
            anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter
            label: [root.flow.section ? "Default" : "Featured","A–Z","Z–A"][root.flow.sortMode]
            onCycle: root.flow.cycleSort()
        }
    }
    Rectangle {
        id: collection
        visible: root.flow.installedCount>0 || root.flow.updateCount>0 || root.flow.hasDownloads
        width: root.narrow ? buttons.width : Math.min(290,root.width*.215)
        x: root.narrow ? root.width-width-155 : root.width-width
        y: root.narrow ? headingRow.y+3 : gallery.y+5
        height: root.narrow ? 34 : buttons.height+64
        color: root.narrow ? "transparent" : Qt.tint(Theme.paper,Qt.alpha(root.accent,.14))
        border.color: root.narrow ? "transparent" : Theme.divider; radius: 13
        Text { x: 15; y: 12; visible: !root.narrow; text: "Your collection"
            font.family: Theme.displayFamily; font.pixelSize: 20; color: Theme.ink }
        Grid {
            id: buttons; x: root.narrow ? 0 : 12; y: root.narrow ? 0 : 47
            columns: root.narrow ? 4 : 1; spacing: 7
            Repeater {
                model: [
                    {id:"installed",name:"Installed",count:root.flow.installedCount,glyph:"boxes",tint:Theme.green},
                    {id:"updates",name:"Updates",count:root.flow.updateCount,glyph:"reload",tint:Theme.blue},
                    {id:"all",name:"Update all",count:root.flow.updateCount,glyph:"arrow-down",tint:Theme.green},
                    {id:"downloads",name:"Downloads",count:root.flow.hasDownloads ? -1 : 0,glyph:"download",tint:Theme.blue}
                ]
                Rectangle {
                    id: shortcut
                    required property var modelData
                    objectName: "desktop-crate-"+modelData.id
                    visible: modelData.count!==0 && (modelData.id!=="all" || root.flow.section==="updates")
                    width: root.narrow ? label.implicitWidth+43 : collection.width-24
                    height: root.narrow ? 34 : 49; radius: 9
                    color: root.flow.section===modelData.id || over.hovered ? Theme.selection : Theme.surface
                    border.color: Theme.divider
                    Rectangle { x: 6; anchors.verticalCenter: parent.verticalCenter
                        width: root.narrow ? 24 : 32; height: width; radius: 7; color: Qt.alpha(shortcut.modelData.tint,.52)
                        MenuGlyph { anchors.centerIn: parent; width: 17; height: 17; glyph: shortcut.modelData.glyph }
                    }
                    Text { id: label; anchors.verticalCenter: parent.verticalCenter; x: root.narrow ? 34 : 48
                        text: shortcut.modelData.name+(shortcut.modelData.count>0 && shortcut.modelData.id!=="all" ? "  "+shortcut.modelData.count : "")
                        font.pixelSize: root.narrow ? 13 : 15; color: Theme.ink }
                    function choose() {
                        if (modelData.id==="downloads") root.flow.showDownloads()
                        else if (modelData.id==="all") root.flow.updateAll()
                        else root.flow.browse(root.flow.focusIndex,root.flow.section===modelData.id ? "" : modelData.id)
                    }
                    HoverHandler { id: over }
                    TapHandler { onTapped: shortcut.choose() }
                    Accessible.role: Accessible.Button; Accessible.name: label.text; Accessible.onPressAction: choose()
                }
            }
        }
    }
    GridView {
        id: gallery; objectName: "desktop-crate-gallery"
        x: -4; y: headingRow.y+headingRow.height+4
        width: root.width+8-(collection.visible && !root.narrow ? collection.width+14 : 0)
        height: Math.max(1,root.height-y)
        readonly property int columns: Math.max(2,Math.min(6,Math.floor(width/303)))
        cellWidth: width/columns
        readonly property real idealHeight: Math.round(cellWidth*.55)+60
        cellHeight: Math.min(height,height>=idealHeight*1.78 && height<idealHeight*2 ? Math.floor(height/2) : idealHeight)
        clip: true; boundsBehavior: Flickable.StopAtBounds
        model: root.flow.projects
        currentIndex: count ? root.flow.projectIndex : -1
        function reveal() { if (currentIndex>=0) positionViewAtIndex(currentIndex,GridView.Contain) }
        onCurrentIndexChanged: Qt.callLater(reveal)
        onColumnsChanged: Qt.callLater(reveal)
        onModelChanged: Qt.callLater(reveal)
        C.ScrollBar.vertical: C.ScrollBar {}
        delegate: Item {
            required property var modelData
            width: gallery.cellWidth; height: gallery.cellHeight
            CratesProjectCard {
                objectName: "crate-project-"+entry.index
                anchors.fill: parent; anchors.margins: 7
                entry: modelData; desktop: true; accent: root.accent
                selected: hoverCard.hovered || (root.flow.opened && entry.index===root.flow.projectIndex)
                HoverHandler { id: hoverCard }
                TapHandler { acceptedButtons: Qt.RightButton; onTapped: point => root.inspect(modelData,point.scenePosition) }
                onActivated: root.inspect(modelData,null)
            }
        }
        Text {
            anchors.centerIn: parent; visible: !gallery.count
            text: root.flow.query ? "No matching projects" : root.flow.syncStatus || (root.flow.section==="updates" ? "No updates available" : "No projects yet")
            font.family: Theme.displayFamily; font.pixelSize: 21; color: Theme.muted
        }
    }
}
