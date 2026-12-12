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
    property bool grouped: false
    property Item hoveredSlot: null
    Timer { id: keyboardHint; interval: 2000 }
    onEnabledChanged: if (!enabled) { hoveredSlot=null; keyboardHint.stop() }
    readonly property int pitch: grouped ? 55 : desktop ? 68 : 62
    readonly property int slotHeight: grouped ? 46 : 54
    implicitWidth: entries.length*pitch+sectionGap
    readonly property var favorites: entries.filter(row => row.railPinned)
    readonly property var running: entries.filter(row => !row.railPinned)
    readonly property real sectionGap: favorites.length && running.length ? (grouped ? 18 : 20) : 0
    Item {
        id: row
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(root.width,root.implicitWidth)
        height: root.slotHeight
        y: root.grouped ? 18 : 0
        Item {
            visible: root.grouped
            y: -18; width: parent.width; height: 17; clip: true
            readonly property real split: root.favorites.length*root.pitch+root.sectionGap-(pins.contentX-pins.originX)
            Text {
                x: 7; width: Math.max(0,parent.split-x-9); clip: true
                visible: root.favorites.length>0
                text: "Pinned"; color: Qt.alpha(Theme.accentInk,.84)
                font.pixelSize: 11; font.weight: Font.Medium
            }
            Text {
                x: Math.max(6,parent.split+5); visible: root.running.length>0
                text: "Running"; color: Qt.alpha(Theme.accentInk,.84)
                font.pixelSize: 11; font.weight: Font.Medium
            }
        }
        ListView {
            id: pins; objectName: "quick-apps-favorites"
            width: root.desktop ? parent.width : root.favorites.length*62; height: root.slotHeight
            model: root.desktop ? root.entries : root.favorites; orientation: ListView.Horizontal
            interactive: root.desktop && contentWidth>width; clip: true
            boundsBehavior: Flickable.StopAtBounds
            currentIndex: root.desktop && root.enabled && root.flow.railFocused ? root.flow.focusIndex : -1
            function reveal() { if (currentIndex>=0) positionViewAtIndex(currentIndex,ListView.Contain) }
            onCurrentIndexChanged: {
                Qt.callLater(reveal)
                if (root.grouped && root.enabled && currentIndex>=0) {
                    root.hoveredSlot=null
                    keyboardHint.restart()
                }
            }
            onWidthChanged: Qt.callLater(reveal)
            WheelHandler {
                enabled: pins.interactive
                target: null
                onWheel: event => {
                    const delta=event.pixelDelta.y || event.angleDelta.y*root.pitch/120
                    pins.contentX=Math.max(0,Math.min(pins.contentWidth-pins.width,pins.contentX-delta))
                }
            }
            delegate: AppIcon { gap: root.desktop && index===root.favorites.length ? root.sectionGap : 0 }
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
    // One text bubble for the whole desktop rail, including keyboard/gamepad focus.
    Basic.ToolTip {
        id: hint
        readonly property Item targetSlot: root.hoveredSlot || (keyboardHint.running ? pins.currentItem : null)
        readonly property real center: targetSlot ? row.x + targetSlot.x - pins.contentX + targetSlot.gap + root.pitch/2 : 0
        readonly property string detail: targetSlot?.windows>1 ? targetSlot.windows+" open windows" : targetSlot?.stateLabel || ""
        visible: root.grouped && root.enabled && root.visible && !!targetSlot && center>=0 && center<=root.width
        delay: root.hoveredSlot ? 300 : 0
        width: Math.min(240, Math.max(116, title.implicitWidth+24))
        height: detail ? 44 : 32
        x: Math.max(0,center-width/2); y: -height-21
        padding: 4
        contentItem: Column {
            spacing: 1
            Text {
                id: title; width: parent.width; horizontalAlignment: Text.AlignHCenter
                text: hint.targetSlot?.modelData.name || ""; textFormat: Text.PlainText; elide: Text.ElideRight
                color: Theme.accentInk; font.pixelSize: 13
            }
            Text {
                width: parent.width; horizontalAlignment: Text.AlignHCenter
                visible: !!text; color: Qt.alpha(Theme.accentInk,.8); font.pixelSize: 11
                text: hint.detail
            }
        }
        background: Item {
            Rectangle {
                x: Math.max(8,Math.min(parent.width-22,hint.center-hint.x-7)); y: parent.height-8
                width: 14; height: 14; rotation: 45; color: Theme.chassisDark; border.color: Theme.rim
            }
            Rectangle { anchors.fill: parent; radius: 8; color: Theme.chassisDark; border.color: Theme.rim }
        }
    }
    component AppIcon: Item {
            id: slot
            required property var modelData
            required property int index
            property int railIndex: index
            objectName: "quick-app-slot-"+railIndex
            property int gap: 0
            width: root.pitch+gap; height: root.slotHeight
            readonly property bool active: root.desktop && root.flow.current===modelData.id && !modelData.minimized
            readonly property int windows: root.desktop ? (modelData.windowChoices?.length || 0) : 0
            readonly property string stateLabel: modelData.launching ? "Opening…" : modelData.minimized ? "Minimized" : active ? "Active" : modelData.running ? "Open" : ""
            Rectangle {
                visible: slot.gap>0; x: Math.floor(slot.gap/2); y: 5; height: 34; width: 1; color: Theme.rim; opacity: .65
            }
            Rectangle {
                x: slot.gap+4; width:root.pitch-8; height:root.grouped?41:49; radius:10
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
                y: pointer.pressed ? 4 : 1; width: root.grouped ? 38 : 44; height: width
                fillMode: Image.PreserveAspectFit
                source: "image://desktop-app/" + encodeURIComponent(modelData.icon || "application-x-executable")
                sourceSize: Qt.size(88,88)
                opacity: slot.selected || pointer.containsMouse ? 1 : .85
                Behavior on y { NumberAnimation { duration: Theme.motion(65) } }
            }
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter; anchors.horizontalCenterOffset: slot.gap/2
                y: root.grouped ? 43 : 49; width: !root.grouped || slot.selected ? 30 : 16; height: 3; radius: 1.5
                visible: slot.selected || (root.grouped && !!(modelData.running || modelData.launching))
                color: slot.selected || modelData.launching ? Theme.yellow : modelData.minimized ? Theme.rim : "#b9dfa0"
            }
            Rectangle {
                x: root.desktop ? parent.width-width-(root.grouped ? 2 : 5) : parent.width-10; y: root.grouped ? 0 : root.desktop?3:4
                width: root.desktop ? (slot.windows>1 ? count.implicitWidth+(root.grouped?8:10) : 11) : 4
                height: slot.windows>1 ? (root.grouped?16:18) : width; radius: height/2
                visible: slot.windows>1 || (!root.grouped && (modelData.running || modelData.launching))
                color: root.grouped ? "#efd793" : !root.desktop ? (modelData.launching?Theme.yellow:Theme.surfaceColor("#b6ef9d"))
                     : modelData.launching ? "#ffd465" : slot.active ? "#a8f49e" : modelData.minimized ? Theme.chassisDark : "#96dcff"
                border.width: root.desktop?1.5:0; border.color: root.grouped ? "#f5e6bc" : modelData.minimized?Theme.rim:Theme.chassisDark
                Text { id: count; visible:slot.windows>1; text:slot.windows; anchors.centerIn:parent; font.pixelSize:11; color:!root.grouped && modelData.minimized?Theme.accentInk:"#123738" }
            }
            MouseArea {
                id: pointer; anchors.fill: parent; anchors.leftMargin: slot.gap
                hoverEnabled: root.desktop
                onEntered: if (root.grouped) { keyboardHint.stop(); root.hoveredSlot=slot }
                onExited: if (root.hoveredSlot===slot) root.hoveredSlot=null
                onPressed: if (root.grouped) { keyboardHint.stop(); root.hoveredSlot=null }
                Basic.ToolTip.visible: root.desktop && !root.grouped && containsMouse && root.enabled && !pressed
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
        visible: !root.grouped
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
