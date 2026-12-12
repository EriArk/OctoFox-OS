import QtQuick
import QtQuick.Shapes
import QtQuick.Controls.Basic as Basic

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
    readonly property int utilityWidth: overlayWindows ? 52 : 0
    readonly property int shoulder: desktop ? 60 : 0
    readonly property int panelWidth: contentItem.width-shoulder
    customPanel: desktop
    expandedWidth: desktop ? Math.min(availableWidth, 28+shoulder+Math.max(
        154, dock.implicitWidth+utilityWidth, insideFolder ? Math.max(310,members.implicitWidth+10) : 0))
        : Theme.screenBounds.width
    expandedHeight: desktop ? folderHeight+78 : 100
    contentTop: desktop ? 6 : 12
    button: "X"; label: "Quick Apps"; toggleName: "quick-apps-handle"
    onToggled: shell.toggleQuickApps()
    Binding {
        target: root.shell.apps; property: "favoriteCapacity"
        // Desktop scrolls instead of hiding pins on resize. Never derive capacity from content.
        value: root.desktop ? 256 : Math.max(0,Math.floor((Theme.screenBounds.width-38-20)/62)-2)
    }
    // Continue the screen aperture around the open dock. Only its upper
    // contour is exposed, so there is no stroke across the foot or left rail.
    Item {
        id: frame
        visible: root.desktop && root.panelVisible
        anchors.bottom: parent.bottom
        x: -1; width: root.width+1; height: root.panelHeight+Theme.screenBevel+15
        clip: true; z: -1
        Shape {
            id: edge
            width: frame.width; height: root.expandedHeight+Theme.screenBevel+15
            readonly property real lip: Theme.screenBevel+15
            readonly property real base: height-5
            function contour(inset) {
                const top=lip-inset, bottom=base-inset
                const right=width-root.shoulder
                const bend=right+inset*0.48
                const corner=15
                return "M "+(inset+1)+" 0 V "+(lip-corner)+" Q "+(inset+1)+" "+top+" "+(corner+1)+" "+top
                    +" H "+bend+" q 11 0 18 12 L "+(width-20+inset*0.48)+" "+(bottom-12)
                    +" Q "+(width-12+inset*0.48)+" "+bottom+" "+width+" "+bottom
                    +" V "+height+" H 0 V 0 Z"
            }
            ShapePath {
                strokeColor: "transparent"; fillColor: Theme.screenContact
                PathSvg { path: edge.contour(Theme.screenBevel) }
            }
            ShapePath {
                strokeColor: "transparent"; fillColor: Theme.screenSlope
                PathSvg { path: edge.contour(9) }
            }
            ShapePath {
                strokeColor: "transparent"; fillColor: Theme.edgeShadow
                PathSvg { path: edge.contour(2) }
            }
            ShapePath {
                strokeColor: "transparent"
                fillGradient: LinearGradient {
                    x1: 0; y1: frame.height+Theme.bottomEdge-Theme.viewportHeight
                    x2: 0; y2: frame.height+Theme.bottomEdge
                    GradientStop { position: 0.24; color: Theme.chassisTop }
                    GradientStop { position: 0.75; color: Theme.chassis }
                    GradientStop { position: 0.94; color: Theme.chassis }
                    GradientStop { position: 1; color: Theme.chassisFoot }
                }
                PathSvg { path: edge.contour(0) }
            }
        }
    }
    component DockButton: Basic.Button {
        id: control
        property string glyph
        property int angle: 0
        width: 36; height: 36
        padding: 0
        Accessible.name: text
        Basic.ToolTip.visible: hovered && !down
        Basic.ToolTip.delay: 350
        Basic.ToolTip.text: text
        background: Rectangle {
            radius: 10
            color: Qt.alpha(Theme.accentInk,parent.down ? .22 : parent.hovered || parent.visualFocus ? .14 : 0)
        }
        contentItem: Item {
            MenuGlyph {
                anchors.centerIn: parent; width: 20; height: 20
                // Clip transformed strokes to the moving tray on Qt's software renderer.
                layer.enabled: true
                layer.textureSize: Qt.size(Math.ceil(width*Theme.uiScale),Math.ceil(height*Theme.uiScale))
                layer.smooth: true
                glyph: control.glyph; rotation: control.angle
                ink: Theme.accentInk
            }
        }
    }
    Item {
        parent: root.contentItem
        visible: root.overlayWindows
        x: root.panelWidth-root.utilityWidth; y: root.folderHeight+15
        width: root.utilityWidth; height: 44
        Rectangle { x: 5; y: 5; width: 1; height: 34; color: Theme.rim; opacity: .65 }
        DockButton {
            x: 14; y: 4
            text: root.shell.apps.workspace.hidden ? "Show windows" : "Hide windows"
            glyph: root.shell.apps.workspace.hidden ? "files-copy" : "desktop"
            onClicked: { root.shell.apps.windowAction("toggle"); root.shell.toggleQuickApps() }
        }
    }
    DockButton {
        parent: root.contentItem; visible: root.desktop
        x: root.panelWidth; y: root.folderHeight+19
        text: "Close Quick Apps"; glyph: "chevron"; angle: 90
        onClicked: root.toggled()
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
        x: grouped ? 0 : 5; y: root.folderHeight
        width: Math.max(0,grouped ? root.panelWidth-root.utilityWidth : parent.width-10)
        height: grouped ? 66 : 78
        flow: root.shell.apps
        enabled: root.expanded && !root.insideFolder && !root.shell.apps.menu.length
        opacity: root.insideFolder ? .56 : 1
    }
}
