import QtQuick

// Internal drag only. Leave taps, touch swipes and context clicks to the original delegate.
DropArea {
    id: zone
    required property var controller
    required property string itemId
    property string title: ""
    property bool arrange: false
    property bool application: false
    property bool collection: false
    property bool folder: false
    readonly property string kind: application ? "octofox-app" : "octofox-game"
    anchors.fill: parent
    enabled: Theme.desktopLayout && !!controller && !!itemId
    keys: [kind]
    onEntered: drag => {
        drag.accepted = !!drag.source && drag.source.itemId !== itemId && drag.source.controller === controller
    }
    onDropped: drop => {
        if (!drop.source || drop.source.controller !== controller || drop.source.itemId === itemId) return
        const source = drop.source.itemId
        drop.acceptProposedAction()
        if (arrange && !folder) Qt.callLater(controller.moveShortcut, source, itemId)
        else if (application) Qt.callLater(controller.groupApps, source, itemId)
        else Qt.callLater(controller.dropGame, source, itemId, collection)
    }
    Rectangle {
        visible: zone.containsDrag; anchors.fill: parent; radius: 9
        color: Qt.alpha(Theme.green,.27); border.color: Theme.accent; border.width: 2
    }
    DragHandler {
        id: gesture
        target: null
        enabled: zone.enabled && !zone.collection && !zone.folder
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        acceptedButtons: Qt.LeftButton
        onActiveChanged: {
            if (active) {
                ghost.itemId=zone.itemId
                ghost.controller=zone.controller
                ghost.label=zone.title
                ghost.Drag.active=true
            } else if (ghost.Drag.active) {
                if (enabled && zone.visible && zone.itemId===ghost.itemId) ghost.Drag.drop()
                else ghost.Drag.cancel()
            }
        }
        onCanceled: ghost.Drag.cancel()
    }
    Rectangle {
        id: ghost
        property string itemId
        property var controller
        property string label
        parent: zone.Window.window ? zone.Window.window.contentItem : zone
        z: 10000; visible: Drag.active
        x: gesture.centroid.scenePosition.x-width/2
        y: gesture.centroid.scenePosition.y-height/2
        Drag.keys: [zone.kind]; Drag.hotSpot: Qt.point(width/2,height/2)
        Drag.supportedActions: Qt.CopyAction; Drag.proposedAction: Qt.CopyAction
        width: Math.min(230,caption.implicitWidth+30); height: 36; radius: 11
        color: Theme.chassis; border.color: Theme.edgeLight
        Text {
            id: caption; anchors.centerIn: parent; width: parent.width-24
            text: ghost.label; textFormat: Text.PlainText; elide: Text.ElideRight
            font.family: Theme.displayFamily; font.pixelSize: 15; color: Theme.accentInk
        }
    }
}
