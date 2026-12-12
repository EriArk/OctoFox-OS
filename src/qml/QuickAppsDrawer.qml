import QtQuick
import QtQuick.Shapes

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
    readonly property int folderHeight: insideFolder ? 132 : 0
    // Approved desktop drawer 37. The shoulder and utility key stay fixed
    // while long icon lists scroll within the remaining width.
    readonly property int utilityWidth: overlayWindows ? 98 : 0
    readonly property int shoulder: desktop ? 94 : 0
    readonly property int panelWidth: contentItem.width-shoulder
    customPanel: desktop
    expandedWidth: desktop ? Math.min(availableWidth, 28+shoulder+Math.max(
        154, dock.implicitWidth+utilityWidth, insideFolder ? Math.max(310,members.implicitWidth+10) : 0))
        : Theme.screenBounds.width
    expandedHeight: desktop ? folderHeight+129 : 100
    contentTop: 12
    button: "X"; label: "Quick Apps"; toggleName: "quick-apps-handle"
    onToggled: shell.toggleQuickApps()
    Binding {
        target: root.shell.apps; property: "favoriteCapacity"
        // Desktop scrolls instead of hiding pins on resize. Never derive capacity from content.
        value: root.desktop ? 256 : Math.max(0,Math.floor((Theme.screenBounds.width-38-20)/62)-2)
    }
    Item {
        id: frame
        visible: root.desktop && root.panelVisible
        anchors.bottom: parent.bottom; width: root.width; height: root.panelHeight+7
        clip: true; z: -1
        Shape {
            id: shellEdge
            x: 1; y: 8; width: frame.width-2; height: root.expandedHeight-2
            readonly property real topEnd: width-root.shoulder
            readonly property string outline: "M 0 "+height+" V 15 Q 0 0 17 0 H "+topEnd
                +" q 15 0 24 18 L "+(width-25)+" "+(height-22)+" Q "+(width-14)+" "+height+" "+width+" "+height+" Z"
            ShapePath {
                strokeColor: Theme.edgeShadow; strokeWidth: 7; fillColor: "transparent"
                PathSvg { path: shellEdge.outline }
            }
            ShapePath {
                strokeColor: Theme.rim; strokeWidth: 1.5
                fillGradient: LinearGradient {
                    x1: 0; y1: 0; x2: 0; y2: shellEdge.height
                    GradientStop { position: 0; color: Theme.chassisTop }
                    GradientStop { position: 1; color: Theme.chassis }
                }
                PathSvg { path: shellEdge.outline }
            }
            ShapePath {
                strokeColor: Theme.edgeLight; strokeWidth: 1.3; fillColor: "transparent"
                PathSvg { path: "M 8 15 Q 9 8 20 8 H "+(shellEdge.topEnd-3)+" q 11 0 18 12" }
            }
        }
    }
    Item {
        parent: root.contentItem
        visible: root.overlayWindows
        x: root.panelWidth-root.utilityWidth; y: root.folderHeight+29
        width: root.utilityWidth; height: 49
        Accessible.role: Accessible.Button
        Accessible.name: utilityLabel.text
        Accessible.onPressAction: utilityTap.toggle()
        Rectangle { x: 6; y: -3; width: 1; height: 55; color: Theme.rim }
        Rectangle {
            x: 19; width: parent.width-x; height: parent.height; radius: 9
            border.color: Theme.rim
            color: Qt.alpha(Theme.accentInk,utilityTap.containsMouse ? .29 : .16)
            MenuGlyph {
                anchors.horizontalCenter: parent.horizontalCenter
                y: 5; width: 23; height: 23; glyph: "desktop"; ink: Theme.accentInk
            }
            Text {
                id: utilityLabel
                x: 3; width: parent.width-6; y: 30; horizontalAlignment: Text.AlignHCenter
                text: root.shell.apps.workspace.hidden ? "Show windows" : "Hide windows"
                color: Theme.accentInk; font.pixelSize: 11; minimumPixelSize: 9; fontSizeMode: Text.HorizontalFit
            }
            MouseArea {
                id: utilityTap; anchors.fill: parent; hoverEnabled: true
                function toggle() { root.shell.apps.windowAction("toggle"); root.shell.toggleQuickApps() }
                onClicked: toggle()
            }
        }
    }
    Item {
        parent: root.contentItem; visible: root.desktop
        x: 5; y: root.folderHeight+87; width: root.panelWidth+12; height: 23
        Accessible.role: Accessible.Button; Accessible.name: "Close Quick Apps"
        Accessible.onPressAction: root.toggled()
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: root.label; font.pixelSize: 13; color: Theme.accentInk
        }
        Text {
            anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter
            text: "⌄"; font.pixelSize: 19; color: Theme.accentInk
        }
        MouseArea { anchors.fill: parent; onClicked: root.toggled() }
    }
    Rectangle {
        parent: root.contentItem
        width: root.panelWidth; height: 124; radius: 12; color: Theme.chassisDark; visible: root.insideFolder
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
    AppsDock {
        id: dock
        entries: root.insideFolder ? flow.baseRail : flow.rail
        parent: root.contentItem
        grouped: root.desktop
        x: grouped ? 0 : 5; y: root.folderHeight+(grouped ? 4 : 0)
        width: Math.max(0,grouped ? root.panelWidth-root.utilityWidth : parent.width-10)
        height: grouped ? 83 : 78
        flow: root.shell.apps
        enabled: root.expanded && !root.insideFolder && !root.shell.apps.menu.length
        opacity: root.insideFolder ? .56 : 1
    }
}
