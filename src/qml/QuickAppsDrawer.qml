import QtQuick

ChassisDrawer {
    id: root
    required property var shell
    objectName: "quick-apps-drawer"
    expanded: shell.quickAppsOpen
    expandedWidth: Theme.desktopLayout ? Math.min(Theme.screenBounds.width, 1080) : Theme.screenBounds.width
    expandedHeight: Theme.desktopProfile && root.shell.apps.workspace.mode ? 142 : 100
    contentTop: 12
    button: "X"; label: "Quick Apps"; toggleName: "quick-apps-handle"
    onToggled: shell.toggleQuickApps()
    Binding {
        target: root.shell.apps; property: "favoriteCapacity"
        value: Math.max(0,Math.floor((root.expandedWidth-38-20)/62)-2)
    }
    CapButton {
        parent: root.contentItem; anchors.horizontalCenter: parent.horizontalCenter; y: 78
        visible: Theme.desktopProfile && root.expanded && !!root.shell.apps.workspace.mode
        width: 210; height: 36; centered: true; label: root.shell.apps.workspace.hidden ? "Restore windows" : "Show desktop"
        onActivated: { root.shell.apps.windowAction("toggle"); root.shell.toggleQuickApps() }
    }
    AppsDock {
        parent: root.contentItem
        anchors.horizontalCenter: parent.horizontalCenter
        y: 0; width: parent.width-10
        height: 78
        flow: root.shell.apps
        enabled: root.expanded && !root.shell.apps.menu.length
    }
}
