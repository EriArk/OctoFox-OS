import QtQuick
import QtQuick.Shapes

Item {
    id: root
    property bool expanded: false
    property bool customPanel: false
    property real expandedHeight: 229
    property real expandedWidth: Theme.screenBounds.width
    property real contentTop: 12
    property bool handlesRecessed: expanded
    property bool otherPanelVisible: false
    property real panelHeight: 0
    readonly property bool panelVisible: panelHeight > 0
    property real handleDrop: handlesRecessed ? Theme.adventureTabHeight+8 : 0
    readonly property bool headerVisible: !panelVisible && handleDrop < Theme.adventureTabHeight+7.9
    Behavior on handleDrop {
        NumberAnimation { duration: Theme.motion(90); easing.type: Easing.InOutCubic }
    }
    readonly property real closedWidth: Theme.adventureTabWidth
    property string button: "Y"
    readonly property string buttonGlyph: {
        const family=Theme.controller?.family, profile=Theme.controller?.profile
        // With no recognized pad, show the real keyboard shortcuts, not
        // directional placeholders for unknown face-button positions.
        return !Theme.controller || family === "generic" ? button : Theme.buttonLabel(button)
    }
    property string label: "Recent games"
    readonly property real keyInset: button === "Y" ? 30 : 22
    property string toggleName: "continue-toggle"
    property alias contentItem: tray
    signal toggled()
    // Same nested recess widths as ChassisFrame. A screen cutout, not a raised lip.
    function screenCutout(inset) {
        const left = inset, right = width-inset;
        const bottom = Theme.screenBevel-inset;
        return "M " + left + " -16 H " + right + " V " + bottom
            + " H " + left + " Z";
    }
    width: panelVisible ? expandedWidth : closedWidth
    height: Math.max(Theme.adventureTabHeight,panelHeight)
    onExpandedHeightChanged: if(expanded && !opening.running)panelHeight=expandedHeight
    onExpandedChanged: {
        opening.stop(); closing.stop();
        if (expanded) opening.start(); else closing.start();
    }
    SequentialAnimation {
        id: opening
        PauseAnimation { duration: Theme.motion(root.otherPanelVisible ? 180 : root.panelVisible ? 0 : 100) }
        NumberAnimation { target: root; property: "panelHeight"; to: root.expandedHeight; duration: Theme.motion(220); easing.type: Easing.OutCubic }
    }
    NumberAnimation {
        id: closing; target: root; property: "panelHeight"; to: 0
        duration: Theme.motion(170); easing.type: Easing.InOutCubic
    }
    // Clip the sinking handles at the footer lip; never paint over its controls.
    Item {
        x: -8; y: root.height-Theme.adventureTabHeight-8
        width: root.closedWidth+16; height: Theme.adventureTabHeight+8
        clip: true; visible: root.headerVisible; enabled: !root.handlesRecessed
        layer.enabled: true
        layer.textureSize: Qt.size(Math.ceil(width*Theme.uiScale),Math.ceil(height*Theme.uiScale))
        layer.smooth: true
        Item {
            x: 8; y: 8+root.handleDrop; width: root.closedWidth; height: Theme.adventureTabHeight
            ChassisHandle {
                anchors.fill: parent
                visible: root.headerVisible && root.height <= Theme.adventureTabHeight+0.1
                yellow: root.button === "Y"
            }
            Item {
                id: toggle
                objectName: root.toggleName
                visible: root.headerVisible
                width: root.width; height: Theme.adventureTabHeight
                Accessible.role: Accessible.Button; Accessible.name: root.buttonGlyph+" "+root.label
                Accessible.onPressAction: root.toggled()
                Text {
                    objectName: "drawer-key-"+root.button
                    x: root.keyInset; y: 7; width: 21; height: 24
                    text: root.buttonGlyph; color: root.button === "Y" ? Theme.ink : Theme.accentInk
                    font.pixelSize: 20; font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                }
                Text {
                    x: (root.button === "Y" ? root.keyInset : 18)+28; y: 7; width: root.closedWidth-x-22; height: 24
                    text: root.label; color: root.button === "Y" ? Theme.ink : Theme.accentInk
                    font.pixelSize: 13; font.weight: Font.Medium
                    fontSizeMode: Text.HorizontalFit; minimumPixelSize: 10
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                }
                MouseArea { anchors.fill: parent; onClicked: root.toggled() }
            }

        }
    }
    Item {
        x: -1; y: root.height-root.panelHeight-15; width: root.width+2; height: root.panelHeight+15
        visible: root.panelVisible && !root.customPanel
        clip: true
        readonly property bool spansScreen: root.expandedWidth >= Theme.screenBounds.width
        Rectangle {
            visible: !parent.spansScreen
            x: -8; y: 15; width: root.width + 8; height: root.panelHeight + 12
            radius: 12; color: Theme.chassis; border.color: Theme.rim
        }
        Shape {
        visible: parent.spansScreen
        x: 1; y: 15; width: root.width; height: root.panelHeight
        ShapePath {
            strokeColor: "transparent"; fillRule: ShapePath.OddEvenFill
            fillColor: Theme.chassis
            // Paint past the clipped side edges so antialiasing cannot expose
            // the previous screen perimeter below its raised bottom edge.
            PathSvg { path: "M -1 -16 H " + (root.width+1) + " V " + (root.panelHeight+1) + " H -1 Z" + root.screenCutout(0) }
        }
        ShapePath {
            strokeColor: "transparent"; fillRule: ShapePath.OddEvenFill
            fillColor: Theme.edgeShadow
            PathSvg { path: root.screenCutout(0) + root.screenCutout(2) }
        }
        ShapePath {
            strokeColor: "transparent"; fillRule: ShapePath.OddEvenFill
            fillColor: Theme.screenSlope
            PathSvg { path: root.screenCutout(2) + root.screenCutout(9) }
        }
        ShapePath {
            strokeColor: "transparent"; fillRule: ShapePath.OddEvenFill
            fillColor: Theme.screenContact
            PathSvg { path: root.screenCutout(9) + root.screenCutout(Theme.screenBevel) }
        }
        }
    }
    Item {
        id: tray
        objectName: root.toggleName+"-content"
        x: 14; y: root.height-root.panelHeight+root.contentTop; width: root.width-28; height: Math.max(0,root.panelHeight-root.contentTop-6); clip: true
        visible: root.panelVisible && root.panelHeight>root.contentTop+2
        enabled: root.expanded
    }
}
