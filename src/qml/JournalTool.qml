import QtQuick
import QtQuick.Controls.Basic as Basic

Basic.Button {
    id: control
    property bool selected: false
    property int labelSize: 14
    property bool marked: false
    property color tint: Theme.blue
    height: 34
    implicitWidth: contentItem.implicitWidth+28
    horizontalPadding: 10
    hoverEnabled: true
    background: Rectangle {
        readonly property color face: control.selected ? Theme.yellow : control.tint
        radius: 9; color: Qt.darker(face,1.3)
        Rectangle {
            y: control.down?2:0; width: parent.width; height: parent.height-2; radius: 9
            border.width: control.marked ? 2 : 1
            border.color: control.activeFocus || control.marked ? Theme.focusGlow : Qt.darker(parent.face,1.09)
            gradient: Gradient {
                GradientStop { position:0; color:Qt.lighter(control.background.face, control.hovered?1.25:1.13) }
                GradientStop { position:1; color:control.background.face }
            }
            Rectangle { x:7; y:2; width:parent.width-14; height:1; color:"#65ffffff" }
        }
    }
    contentItem: Text {
        text: control.text; textFormat: Text.PlainText; elide: Text.ElideRight
        color: Theme.ink; font.pixelSize: control.labelSize; font.family: Theme.brandFamily
        horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
    }
    opacity: enabled ? 1 : .5
}
