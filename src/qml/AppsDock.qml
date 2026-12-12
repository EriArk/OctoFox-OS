import QtQuick
import QtQuick.Controls.Basic as Basic

// Plain app icons in the shared chassis drawer; no keycaps or wells.
Item {
    id: root
    objectName: "apps-chassis-dock"
    required property var flow
    clip: true
    readonly property bool desktop: Theme.desktopLayout
    property var entries: flow.rail
    readonly property int pitch: desktop ? 68 : 62
    property bool showWindows: false
    property bool capture: false
    property int requestNumber: 0
    // Keep complete cards on short PC displays. Reserve scroll buttons
    // only when the minimum readable width no longer fits.
    readonly property int iconWidth: (entries.length-cardCount)*pitch+sectionGap
    readonly property bool overflow: cards && cardCount*164+iconWidth>width
    readonly property int cardPitch: {
        const space=width-iconWidth-(overflow?56:0)
        const capacity=Math.max(1,Math.floor(space/164))
        return Math.max(164,Math.min(216,Math.floor(space/Math.max(1,Math.min(capacity,cardCount)))))
    }
    readonly property int cardCount: showWindows ? entries.filter(e=>e.cardId).length : 0
    readonly property bool cards: cardCount>0
    implicitWidth: iconWidth+cardCount*216
    readonly property var favorites: entries.filter(row => row.railPinned)
    readonly property var running: entries.filter(row => !row.railPinned)
    readonly property real sectionGap: favorites.length && running.length ? 20 : 0
    Item {
        id: row
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.max(0,Math.min(root.width-(root.overflow?56:0),root.implicitWidth))
        height: root.cards ? 158 : 54
        ListView {
            id: pins; objectName: "quick-apps-favorites"
            width: root.desktop ? parent.width : root.favorites.length*62; height: parent.height
            model: root.desktop ? root.entries : root.favorites; orientation: ListView.Horizontal
            interactive: root.desktop && contentWidth>width; clip: true
            cacheBuffer: root.cards ? 0 : 320
            function scrollBy(delta) {
                contentX=Math.max(originX,Math.min(originX+contentWidth-width,contentX+delta))
            }
            boundsBehavior: Flickable.StopAtBounds
            currentIndex: root.desktop && root.enabled && root.flow.railFocused ? root.flow.focusIndex : -1
            function reveal() { if (currentIndex>=0) positionViewAtIndex(currentIndex,ListView.Contain) }
            onCurrentIndexChanged: Qt.callLater(reveal)
            onWidthChanged: Qt.callLater(reveal)
            WheelHandler {
                enabled: pins.interactive
                target: null
                onWheel: event => {
                    const step=root.cards ? root.cardPitch : root.pitch
                    pins.scrollBy(-(event.pixelDelta.y || event.angleDelta.y*step/120))
                }
            }
            delegate: Item {
                id: tile
                required property var modelData
                required property int index
                readonly property bool card: root.cards && !!modelData.cardId
                readonly property int gap: root.desktop && index===root.favorites.length ? root.sectionGap : 0
                width: (card ? root.cardPitch : root.pitch)+gap; height: pins.height
                AppIcon {
                    visible: !tile.card
                    anchors.verticalCenter: parent.verticalCenter
                    index: tile.index; modelData: tile.modelData; gap: tile.gap
                }
                Loader {
                    active: tile.card
                    x: tile.gap+4; y: 2; width: root.cardPitch-8; height: parent.height-4
                    sourceComponent: WindowCard { entry: tile.modelData; railIndex: tile.index }
                }
            }
        }
        Item {
            x: pins.width; width: root.sectionGap; height: 54
            visible: !root.desktop && root.sectionGap>0
            Rectangle { x: 8; y: 7; width: 2; height: 36; radius: 1; color: Theme.chassisDark }
            Rectangle { x: 10; y: 7; width: 1; height: 36; radius: .5; color: Theme.rim; opacity: .65 }
        }
        ListView {
            id: runningList; objectName: "quick-apps-list"
            x: pins.width+root.sectionGap; width: Math.max(0,parent.width-x); height: 54
            model: root.desktop ? [] : root.running; orientation: ListView.Horizontal
            interactive: contentWidth>width; clip: true
            currentIndex: !root.desktop && root.flow.railFocused && root.flow.focusIndex>=root.favorites.length ? root.flow.focusIndex-root.favorites.length : -1
            function reveal() { if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain) }
            onCurrentIndexChanged: Qt.callLater(reveal)
            onWidthChanged: Qt.callLater(reveal)
            delegate: AppIcon { railIndex: index+root.favorites.length }
        }
    }
    component ScrollButton: Basic.Button {
        required property int direction
        visible: root.overflow
        width: 26; height: 54; anchors.verticalCenter: parent.verticalCenter
        enabled: direction<0 ? !pins.atXBeginning : !pins.atXEnd
        opacity: enabled ? 1 : .3
        Accessible.name: direction<0 ? "Previous windows" : "More windows"
        contentItem: Text {
            text: parent.direction<0 ? "‹" : "›"; font.pixelSize: 28; color: Theme.accentInk
            horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle { radius: 10; color: Qt.alpha(Theme.accentInk,parent.hovered?.22:.09) }
        onClicked: pins.scrollBy(direction*root.cardPitch)
    }
    ScrollButton { direction: -1; anchors.left: parent.left }
    ScrollButton { direction: 1; anchors.right: parent.right }
    component WindowCard: Rectangle {
        id: card
        required property var entry
        required property int railIndex
        objectName: "quick-window-"+entry.cardId
        readonly property bool selected: root.flow.railFocused && root.flow.focusIndex===railIndex && root.enabled
        readonly property var windowInfo: (root.flow.workspace.windows || []).find(w=>w.id===entry.cardId)
        readonly property bool current: !entry.minimized && !root.flow.workspace.hidden &&
            (root.flow.current===entry.id || (!root.flow.current && windowInfo?.lastFocused &&
             windowInfo.room===root.flow.workspace.activeRoom))
        readonly property string caption: windowInfo?.title || entry.name
        readonly property string icon: "image://desktop-app/"+encodeURIComponent(entry.icon || "application-x-executable")
        readonly property string requested: root.capture && visible ? (entry.cardId || "") : ""
        property string ticket: ""
        property string frame: ""
        function requestFrame() {
            frame=""
            ticket=""
            if (!requested) return
            ticket=String(++root.requestNumber)
            root.flow.windowAction("window-preview",requested,ticket)
        }
        onRequestedChanged: Qt.callLater(requestFrame)
        Component.onCompleted: { Qt.callLater(requestFrame); Qt.callLater(claimFocus) }
        Connections {
            target: root.flow
            function onWindowPreview(windowId,request,image) {
                if (card.requested===windowId && card.ticket===request) card.frame=image
            }
        }
        function claimFocus() { if(selected && visible) forceActiveFocus(Qt.OtherFocusReason) }
        onSelectedChanged: Qt.callLater(claimFocus)
        onVisibleChanged: Qt.callLater(claimFocus)
        radius: 13
        color: selected ? Theme.yellow : tap.containsMouse ? Theme.blue : Theme.selection
        Accessible.role: Accessible.Button
        Accessible.name: caption+(entry.minimized ? ", Minimized" : current ? ", Active" : "")
        Accessible.onPressAction: root.flow.open(railIndex,true)
        Image {
            x: 9; y: 6; width: 22; height: 22; source: card.icon; sourceSize: Qt.size(44,44)
            fillMode: Image.PreserveAspectFit
        }
        Text {
            x: 37; y: 1; width: parent.width-x-25; height: 32
            text: card.caption; textFormat: Text.PlainText; elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
            color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 14
        }
        Rectangle {
            visible: card.current || card.entry.minimized
            x: parent.width-18; y: 13; width: 9; height: card.entry.minimized ? 3 : 9; radius: height/2
            color: card.entry.minimized ? Theme.ink : Theme.accent
        }
        Rectangle {
            anchors { fill: parent; margins: 4; topMargin: 34 }
            radius: 9; color: Theme.chassisDark
            Image {
                id: snapshot
                anchors.fill: parent; anchors.margins: 3
                source: card.frame; fillMode: Image.PreserveAspectFit; cache: false
                asynchronous: true; smooth: true
            }
            Image {
                visible: snapshot.status!==Image.Ready
                anchors.centerIn: parent; width: 58; height: 58
                sourceSize: Qt.size(116,116); source: card.icon; fillMode: Image.PreserveAspectFit
            }
        }
        MouseArea {
            id: tap; anchors.fill: parent; hoverEnabled: true
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            Basic.ToolTip.visible: containsMouse && !pressed
            Basic.ToolTip.delay: 650
            Basic.ToolTip.text: card.caption+(card.entry.minimized ? " · Minimized" : "")
            onClicked: mouse => {
                if (mouse.button===Qt.RightButton)
                    root.flow.pointerOptions(card.entry.id,true,mapToItem(null,mouse.x,mouse.y))
                else root.flow.open(card.railIndex,true)
            }
            onPressAndHold: root.flow.options(card.railIndex,true)
        }
    }
    component AppIcon: Item {
            id: slot
            required property var modelData
            required property int index
            property int railIndex: index
            objectName: "quick-app-slot-"+railIndex
            property int gap: 0
            width: root.pitch+gap; height: 54
            readonly property bool active: root.desktop && root.flow.current===modelData.id && !modelData.minimized
            readonly property int windows: root.desktop ? (modelData.windowChoices?.length || 0) : 0
            readonly property string stateLabel: modelData.launching ? "Opening…" : modelData.minimized ? "Minimized" : active ? "Active" : modelData.running ? "Open" : ""
            Rectangle { visible: slot.gap>0; x:9; y:6; height:40; width:2; radius:1; color:Theme.rim }
            Rectangle {
                x: slot.gap+4; width:root.pitch-8; height:49; radius:12
                visible: root.desktop && (pointer.containsMouse || slot.selected)
                color: Qt.alpha(Theme.accentInk,pointer.containsMouse?.18:.1)
            }
            readonly property bool selected: root.flow.railFocused && root.flow.focusIndex===railIndex && root.enabled
            function claimFocus() { if(selected && visible)forceActiveFocus(Qt.OtherFocusReason) }
            onSelectedChanged: Qt.callLater(claimFocus)
            onVisibleChanged: Qt.callLater(claimFocus)
            Component.onCompleted: Qt.callLater(claimFocus)
            Accessible.role: Accessible.Button; Accessible.name: modelData.name + (modelData.launching ? ", Opening" : modelData.minimized ? ", Minimized" : modelData.running ? ", Open" : "")
            Accessible.onPressAction: root.flow.open(railIndex, true)
            Image {
                anchors.horizontalCenter: parent.horizontalCenter; anchors.horizontalCenterOffset: slot.gap/2
                y: pointer.pressed ? 4 : 1; width: 44; height: 44
                fillMode: Image.PreserveAspectFit
                source: "image://desktop-app/" + encodeURIComponent(modelData.icon || "application-x-executable")
                sourceSize: Qt.size(88,88)
                opacity: slot.selected || pointer.containsMouse ? 1 : .85
                Behavior on y { NumberAnimation { duration: Theme.motion(65) } }
            }
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter; anchors.horizontalCenterOffset: slot.gap/2
                y: 49; width: 30; height: 3; radius: 1.5
                visible: slot.selected; color: Theme.yellow
            }
            Rectangle {
                x: root.desktop ? parent.width-width-5 : parent.width-10; y: root.desktop?3:4
                width: root.desktop ? (slot.windows>1 ? count.implicitWidth+10 : 11) : 4
                height: slot.windows>1 ? 18 : width; radius: height/2
                visible: modelData.running || modelData.launching || slot.windows>1
                color: !root.desktop ? (modelData.launching?Theme.yellow:Theme.surfaceColor("#b6ef9d"))
                     : modelData.launching ? "#ffd465" : slot.active ? "#a8f49e" : modelData.minimized ? Theme.chassisDark : "#96dcff"
                border.width: root.desktop?1.5:0; border.color: modelData.minimized?Theme.rim:Theme.chassisDark
                Text { id: count; visible:slot.windows>1; text:slot.windows; anchors.centerIn:parent; font.pixelSize:11; color:modelData.minimized?Theme.accentInk:"#123738" }
            }
            MouseArea {
                id: pointer; anchors.fill: parent; anchors.leftMargin: slot.gap
                hoverEnabled: root.desktop
                Basic.ToolTip.visible: root.desktop && containsMouse && root.enabled && !pressed
                Basic.ToolTip.delay: 350
                Basic.ToolTip.text: modelData.name+(slot.stateLabel ? " · "+slot.stateLabel : "")+(slot.windows>1?" · "+slot.windows+" windows":"")
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: mouse => {
                    if (mouse.button === Qt.RightButton)
                        root.flow.pointerOptions(modelData.id, true, mapToItem(null, mouse.x, mouse.y))
                    else {
                        const anchor=mapToItem(null,width/2,0)
                        const choose=slot.windows>1
                        root.flow.open(railIndex, true)
                        if(choose) root.flow.pointerMenuAt(anchor)
                    }
                }
                onPressAndHold: root.flow.options(railIndex, true)
            }
        }
    Text {
        visible: !root.cards
        y: 58; width: parent.width; height: 19; horizontalAlignment: Text.AlignHCenter
        readonly property var app: root.flow.railFocused && (!root.desktop || root.enabled) ? root.entries[root.flow.focusIndex] : null
        text: app ? app.name + (app.launching ? " · Opening…" : app.minimized ? " · Minimized" : app.running ? " · Open" : "") : ""
        color: Theme.accentInk; font.pixelSize: 12; elide: Text.ElideRight; textFormat: Text.PlainText
    }
    Column {
        anchors.centerIn: parent; spacing: 7; visible: !root.favorites.length && !root.running.length
        Text { anchors.horizontalCenter: parent.horizontalCenter; text: "Quick Apps"; color: Theme.textColor("#fff4ce"); font.family: Theme.displayFamily; font.pixelSize: 20 }
        Text { anchors.horizontalCenter: parent.horizontalCenter; text: "Pin favourites in Apps"; color: Theme.textColor("#e2eee6"); font.pixelSize: 13 }
    }
}
