import QtQuick

Rectangle {
    id: root
    property bool selected: false
    required property string label
    signal cycle()
    height: 34
    width: Math.max(135, caption.implicitWidth+44)
    radius: 10
    color: hover.hovered ? Theme.selection : Theme.surface
    border.color: selected ? Theme.focusGlow : Theme.divider
    border.width: selected ? 2 : 1
    Text {
        id: caption; anchors.verticalCenter: parent.verticalCenter; x: 12
        text: "Sort · " + root.label; font.pixelSize: 14; color: Theme.ink
    }
    MenuGlyph { anchors.right: parent.right; anchors.rightMargin: 10; anchors.verticalCenter: parent.verticalCenter
        width: 15; height: 15; glyph: "reload"; ink: Theme.muted }
    HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
    TapHandler { onTapped: root.cycle() }
    Accessible.role: Accessible.Button
    Accessible.name: caption.text
    Accessible.onPressAction: root.cycle()
}
