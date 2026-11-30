import QtQuick
import QtQuick.Shapes
import QtQuick.Controls

Item {
    id: root
    required property var flow
    property bool takesFocus: false
    property bool recessed: false
    width: 56 + flow.controls.length * 38
    height: Theme.adventureTabHeight
    enabled: takesFocus && !recessed && flow.view.controls
    function point(px, py) {
        const p = buttons.mapFromItem(root, px, py)
        const button = buttons.childAt(p.x, p.y)
        if (button && button.index !== undefined) flow.focus("controls", button.index)
    }
    readonly property real drop: recessed || !flow.view.controls ? height : 0
    clip: true
    Item {
        width: parent.width; height: parent.height; y: -root.drop
        Behavior on y { NumberAnimation { duration: Theme.motion(150); easing.type: Easing.InOutCubic } }
        Shape {
            id: panel
            anchors.fill: parent
            readonly property string outline: "M 1 0 H " + (width-1)
                + " Q " + (width-8) + " 1 " + (width-14) + " 12 L " + (width-23) + " 27"
                + " Q " + (width-28) + " 35 " + (width-38) + " 35 H 38 Q 28 35 23 27 L 14 12 Q 8 1 1 0 Z"
            ShapePath {
                strokeWidth: 1; strokeColor: Theme.rim
                fillGradient: LinearGradient {
                    x1: 0; y1: 0; x2: 0; y2: 36
                    GradientStop { position: 0; color: Theme.chassis }
                    GradientStop { position: 1; color: Theme.chassisTop }
                }
                PathSvg { path: panel.outline }
            }
        }
        Row {
            id: buttons
            anchors.centerIn: parent; spacing: 7
            Repeater { model: root.flow.controls
                Item { required property var modelData; required property int index; width: 31; height: 30
                    Accessible.role: Accessible.Button; Accessible.name: modelData.label
                    Accessible.onPressAction: root.flow.command(modelData.id)
                    Rectangle { anchors.fill: parent; anchors.margins: 1; radius: 7; color: root.takesFocus && root.flow.view.area === "controls" && root.flow.view.controlIndex === index ? Theme.surfaceColor("#4476b3a4") : mouse.containsMouse ? Theme.surfaceColor("#2276b3a4") : "transparent"; border.width: root.takesFocus && root.flow.view.area === "controls" && root.flow.view.controlIndex === index ? 1 : 0; border.color: Theme.yellow }
                    Image { anchors.centerIn: parent; width: 19; height: 19; sourceSize: Qt.size(38,38); source: modelData.source || "qrc:/files-controls/"+modelData.icon+".svg" }
                    MouseArea { id: mouse; anchors.fill: parent; hoverEnabled: true; onClicked: {root.flow.focus("controls",index);root.flow.command(modelData.id)} }
                    ToolTip.visible: mouse.containsMouse; ToolTip.delay: 600; ToolTip.text: modelData.label
                }
            }
        }
    }
}
