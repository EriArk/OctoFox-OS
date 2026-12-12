import QtQuick

Item {
    id: root
    required property var flow
    property var pointerTarget: null
    Connections {
        target: root.flow
        function onChanged() {
            if (!root.flow.detailOpen || root.flow.actionsOpen) root.pointerTarget=null
        }
    }
    property bool active: false
    enabled: active
    onActiveChanged: if(!active) flow.leave()
    Binding { target: root.flow; property: "reducedMotion"; value: Theme.reducedMotion }
    readonly property bool desktop: Theme.desktopLayout
    readonly property var updates: desktop && visible ? flow.availableUpdates : []
    readonly property real gutter: 12
    readonly property real sideMargin: 27
    readonly property real innerWidth: width-2*sideMargin
    readonly property real headerHeight: 37
    readonly property real usableHeight: height-headerHeight-30
    readonly property int columns: Theme.desktopLayout ? Math.min(6,Math.max(3,Math.floor((innerWidth+gutter)/185))) : 3
    readonly property real tileHeight: Theme.desktopLayout ? Math.min(225,(usableHeight-gutter)/Math.ceil(flow.crates.length/columns)) : (usableHeight-gutter)/2
    Binding { target: root.flow; property: "columns"; value: root.desktop ? 1 : root.columns }
    Item {
        visible: !root.desktop && !flow.opened
        x: root.sideMargin; y: 3; width: root.innerWidth; height: root.height-3
        Text { x: 6; y: 0; text: "Crates"; font.family: Theme.displayFamily; font.pixelSize: 27; color: Theme.ink }
        Text { anchors.right: parent.right; anchors.rightMargin: 7; y: 9; visible: root.flow.updateCount===0; text: root.flow.syncStatus || root.flow.crates.length+" crates"; color: Theme.muted; font.pixelSize: 13 }
        CapButton { anchors.right: parent.right; y: 0; width: 172; height: 28; visible: root.flow.updateCount>0
            label: "Update all · "+root.flow.updateCount; textSize: 13; claimsFocus: false; tint: Theme.green; onActivated: root.flow.updateAll() }
        Repeater {
            model: root.flow.crates
            CrateTile {
                required property int index
                required property var modelData
                entry: modelData
                x: (index%root.columns)*(width+root.gutter)
                y: root.headerHeight+Math.floor(index/root.columns)*(height+root.gutter)
                width: Math.min(Theme.desktopLayout ? 260 : root.innerWidth,(root.innerWidth-(root.columns-1)*root.gutter)/root.columns)
                height: root.tileHeight
                selected: root.active && root.flow.focusIndex===index
                opening: root.flow.opening && root.flow.focusIndex===index
                onActivated: root.flow.open(index,Theme.reducedMotion)
            }
        }
    }
    Rectangle {
        id:rail; visible:root.desktop
        x:12; y:3; width:Math.min(255,root.width*.22); height:root.height-y-Theme.adventureTabHeight
        radius:12; color:Theme.surface; border.color:Theme.divider
        Text {x:18; y:14; text:"Crates"; font.family:Theme.displayFamily; font.pixelSize:25; color:Theme.ink}
        Column {
            x:8; y:60; width:parent.width-16; spacing:4
            Repeater {
                model:root.desktop ? root.flow.crates : []
                Rectangle {
                    id:category; required property int index; required property var modelData
                    width:parent.width; height:Math.max(34,Math.min(54,(rail.height-175)/6-4)); radius:8
                    color:index===root.flow.focusIndex ? Theme.selection : mouse.hovered ? Qt.alpha(Theme.accent,.07) : "transparent"
                    Image {x:5; anchors.verticalCenter:parent.verticalCenter; width:46; height:parent.height-4; fillMode:Image.PreserveAspectFit; asynchronous:true
                        source:"qrc:/crates/low-poly/"+["new","workshop","adventure","arcade","strategy","tools"][category.modelData.art]+".png"}
                    Text {x:58; width:parent.width-x-5; anchors.verticalCenter:parent.verticalCenter; text:category.modelData.title; font.family:Theme.displayFamily; font.pixelSize:16; color:Theme.ink; elide:Text.ElideRight}
                    HoverHandler{id:mouse}
                    function choose(){if(root.flow.detailOpen || root.flow.updatePrompt)return; if(root.flow.opened)root.flow.back();root.flow.select(index)}
                    TapHandler { onTapped:category.choose() }
                    Accessible.role:Accessible.PageTab; Accessible.name:modelData.title; Accessible.selected:index===root.flow.focusIndex; Accessible.onPressAction:choose()
                }
            }
        }
        Rectangle {x:14; width:parent.width-28; height:1; anchors.bottom:parent.bottom; anchors.bottomMargin:88; color:Theme.divider}
        Column {
            x:18; anchors.bottom:parent.bottom; anchors.bottomMargin:14; spacing:5
            Text {text:"Your collection"; font.family:Theme.displayFamily; font.pixelSize:17; color:Theme.ink}
            Text {text:root.flow.installedCount+" installed"; color:Theme.muted; font.pixelSize:14}
            Text {text:root.flow.syncStatus || (root.updates.length ? root.updates.length+" updates available" : "No updates listed"); color:Theme.muted; font.pixelSize:13}
        }
    }
    Rectangle {
        id:updateBar; visible:root.desktop && root.updates.length>0
        x:rail.x+rail.width+18; y:3; width:parent.width-x-12; height:64; radius:10; color:Theme.selection
        Text {x:15; y:8; text:root.updates.length===1?"1 update available":root.updates.length+" updates available"; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:19}
        Text {x:15; y:37; width:parent.width-x-170; text:root.updates.map(p=>p.title+" "+p.version).join(" · "); color:Theme.muted; elide:Text.ElideRight; font.pixelSize:13}
        CapButton {anchors.right:parent.right; anchors.rightMargin:12; anchors.verticalCenter:parent.verticalCenter; width:130; height:34; label:"Update all"; tint:Theme.green; centered:true; onActivated:root.flow.updateAll()}
    }
    Loader {
        anchors.fill:parent; anchors.leftMargin:root.desktop ? rail.x+rail.width+8 : 0; anchors.topMargin:updateBar.visible ? 76 : 0; anchors.bottomMargin:root.desktop ? Theme.adventureTabHeight : 0; active:root.visible && (root.desktop || root.flow.opened)
        sourceComponent: CratesCataloguePage {
            onPointerProject: (id, point) => root.pointerTarget={id:id,origin:point}
            desktopBrowse:root.desktop; flow: root.flow; active: root.active }
    }
    Rectangle {
        anchors.fill: parent; visible: root.flow.updatePrompt; color: Theme.surfaceColor("#55000000"); z: 5
        MouseArea { anchors.fill: parent }
        Rectangle {
            anchors.centerIn: parent; width: Math.min(380,parent.width-30); height: 160
            color: Theme.paper; radius: 14; border.color: Theme.rim; border.width: 2
            Text { x: 20; y: 16; text: "Update all?"; font.family: Theme.displayFamily; font.pixelSize: 23; color: Theme.ink }
            Text { x: 20; y: 49; width: parent.width-40; text: "Some updates have not been verified for this device."; wrapMode: Text.WordWrap; font.pixelSize: 15; color: Theme.muted }
            Row { x: 20; anchors.bottom: parent.bottom; anchors.bottomMargin: 16; spacing: 12
                CapButton { width: 152; height: 34; label: "Cancel"; tint: Theme.blue; centered: true; selected: root.flow.updateChoice===0; onActivated: root.flow.confirmUpdates(false) }
                CapButton { width: 152; height: 34; label: "Update anyway"; tint: Theme.green; centered: true; selected: root.flow.updateChoice===1; onActivated: root.flow.confirmUpdates(true) }
            }
        }
    }
}
