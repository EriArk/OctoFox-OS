import QtQuick

ChassisDrawer {
    id: root
    required property var shell
    objectName: "quick-apps-drawer"
    expanded: shell.quickAppsOpen
    property real availableWidth: Theme.screenBounds.width
    readonly property bool desktop: Theme.desktopLayout
    readonly property bool overlayWindows: desktop && shell.apps.workspace.mode==="overlay"
        && (shell.apps.workspace.windows || []).some(w=>w.room!=="__i3_scratch")
    readonly property bool insideFolder: desktop && shell.apps.quickFolder.length>0
    readonly property var folder: insideFolder ? shell.apps.quickFolders.find(f=>f.id===shell.apps.quickFolder) : null
    readonly property int groupWidth: overlayWindows && dock.cards ? 88 : 0
    readonly property int folderHeight: insideFolder ? 132 : 0
    expandedWidth: desktop ? Math.min(availableWidth, Math.max(248, dock.implicitWidth+38+groupWidth,
                                      insideFolder ? Math.max(310, members.implicitWidth+38) : 0)) : Theme.screenBounds.width
    expandedHeight: folderHeight + (dock.cards ? 182 : overlayWindows ? 142 : 100)
    contentTop: 12
    button: "X"; label: "Quick Apps"; toggleName: "quick-apps-handle"
    onToggled: shell.toggleQuickApps()
    Binding { target: root.shell.apps; property: "windowCards"; value: root.desktop }
    onExpandedChanged: if (!expanded && desktop && shell.apps.workspace.mode)
        shell.apps.windowAction("window-preview","","")
    Binding {
        target: root.shell.apps; property: "favoriteCapacity"
        // Desktop scrolls instead of hiding pins on resize. Never derive capacity from content.
        value: root.desktop ? 256 : Math.max(0,Math.floor((Theme.screenBounds.width-38-20)/62)-2)
    }
    CapButton {
        parent: root.contentItem; anchors.horizontalCenter: parent.horizontalCenter; y: root.folderHeight+78
        visible: root.expanded && root.overlayWindows && !dock.cards
        width: 210; height: 36; centered: true; label: root.shell.apps.workspace.hidden ? "Restore windows" : "Hide windows"
        onActivated: { root.shell.apps.windowAction("toggle"); root.shell.toggleQuickApps() }
    }
    Rectangle {
        parent: root.contentItem
        width: parent.width; height: 124; radius: 12; color: Theme.chassisDark; visible: root.insideFolder
        border.color: Theme.rim
        Text {
            x: 16; y: 8; width: parent.width-62; text: root.folder?.name || ""
            color: Theme.accentInk; font.family: Theme.displayFamily; font.pixelSize: 18
            textFormat: Text.PlainText; elide: Text.ElideRight
        }
        SocialIconButton {
            anchors.right: parent.right; anchors.rightMargin: 5; y: 3
            tint: Theme.selection; glyph: "close"; label: "Close folder"; onClicked: root.shell.apps.closeQuickFolder()
        }
        AppsDock {
            id: members; objectName: "quick-folder-members"
            y: 40; x: 5; width: parent.width-10; height: 78
            flow: root.shell.apps; entries: root.insideFolder ? flow.rail : []
            enabled: root.expanded && root.insideFolder && !flow.menu.length
        }
    }
    Item {
        parent: root.contentItem
        visible: root.groupWidth>0
        anchors.right: parent.right
        y: root.folderHeight; width: root.groupWidth; height: dock.height
        Accessible.role: Accessible.Button
        Accessible.name: toggleLabel.text
        Accessible.onPressAction: groupTap.toggle()
        Rectangle { x: 1; anchors.verticalCenter: parent.verticalCenter; width: 1; height: 86; color: Theme.rim }
        Rectangle {
            anchors.centerIn: parent; width: 78; height: 78; radius: 14
            color: groupTap.containsMouse ? Qt.alpha(Theme.accentInk,.14) : "transparent"
            MenuGlyph {
                anchors.horizontalCenter: parent.horizontalCenter; y: 9; width: 31; height: 31
                glyph: root.shell.apps.workspace.hidden ? "files-copy" : "desktop"; ink: Theme.accentInk
            }
            Text {
                id: toggleLabel; anchors.horizontalCenter: parent.horizontalCenter; y: 48
                text: root.shell.apps.workspace.hidden ? "Show all" : "Hide all"
                color: Theme.accentInk; font.pixelSize: 14; font.family: Theme.displayFamily
            }
        }
        MouseArea {
            id: groupTap; anchors.fill: parent; hoverEnabled: true
            function toggle() { root.shell.apps.windowAction("toggle"); root.shell.toggleQuickApps() }
            onClicked: toggle()
        }
    }
    AppsDock {
        id: dock
        entries: root.insideFolder ? flow.baseRail : flow.rail
        parent: root.contentItem
        x: 5; y: root.folderHeight; width: parent.width-10-root.groupWidth
        height: cards ? 158 : 78
        showWindows: root.desktop && !root.insideFolder
        capture: root.expanded && root.visible
        flow: root.shell.apps
        enabled: root.expanded && !root.insideFolder && !root.shell.apps.menu.length
        opacity: root.insideFolder ? .56 : 1
    }
}
