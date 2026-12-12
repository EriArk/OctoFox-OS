import QtQuick
import QtQuick.Controls.Basic as Basic

// Views supply their current provider rows. The card owns presentation only.
Item {
    id: root
    anchors.fill: parent
    required property point origin
    required property string title
    required property var actions
    property string subtitle: ""
    property string artwork: ""
    property string glyph: "info"
    property color tint: Theme.green
    property int current: -1
    property bool avatar: false
    signal chosen(var action)
    signal dismissed()
    function reveal() {
        const item = buttons.itemAt(current)
        if (!item || !visible) return
        const top = item.y
        const bottom = top + item.height
        if (top < viewport.contentY) viewport.contentY = top
        else if (bottom > viewport.contentY + viewport.height)
            viewport.contentY = Math.max(0, bottom-viewport.height)
    }
    onCurrentChanged: Qt.callLater(reveal)
    onVisibleChanged: if (visible) { viewport.contentY=0; Qt.callLater(reveal) }
    MouseArea {
        anchors.fill: parent; acceptedButtons: Qt.AllButtons
        onClicked: root.dismissed()
        onWheel: event => event.accepted=true
    }
    Rectangle {
        id: panel
        objectName: "pointer-context-panel"
        x: Math.max(8,Math.min(root.width-width-8,root.origin.x+5))
        y: Math.max(8,Math.min(root.height-height-10,root.origin.y+4))
        width: Math.min(332,root.width-16)
        height: Math.min(root.height-18, header.height+body.height+21)
        color: Theme.paper; radius: 17
        border.color: Theme.chassis; border.width: 2
        Rectangle {
            anchors.fill: parent; anchors.topMargin: 5; anchors.bottomMargin: -4
            color: Qt.alpha(Theme.chassisDark,.52); radius: parent.radius; z:-1
        }
        MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons }
        Item {
            id: header
            x: 12; width: parent.width-24; height: Math.max(78,labels.height+24)
            Rectangle {
                x: 2; anchors.verticalCenter: parent.verticalCenter
                width: 52; height: 52; radius: root.avatar ? 26 : 13
                color: Qt.tint(Theme.surface,Qt.alpha(root.tint,.62)); border.color: Theme.divider
                MenuGlyph {
                    anchors.centerIn: parent; width: 27; height: 27
                    visible: !root.avatar && picture.status!==Image.Ready; glyph: root.glyph
                }
                Image {
                    id: picture
                    anchors.fill: parent; anchors.margins: 4
                    source: root.avatar ? "" : root.artwork; sourceSize: Qt.size(112,112)
                    asynchronous: true; fillMode: Image.PreserveAspectFit
                }
                AccountAvatar { visible: root.avatar; anchors.centerIn: parent; width: 48; name: root.title; source: root.avatar ? root.artwork : "" }
            }
            Column {
                id: labels
                x: 66; width: parent.width-x-37; anchors.verticalCenter: parent.verticalCenter; spacing: 3
                Text {
                    width: parent.width; text: root.title; textFormat: Text.PlainText
                    color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 19
                    maximumLineCount: 2; wrapMode: Text.Wrap; elide: Text.ElideRight
                }
                Text {
                    width: parent.width; text: root.subtitle; textFormat: Text.PlainText
                    visible: !!text; font.pixelSize: 12; color: Theme.muted; elide: Text.ElideMiddle
                }
            }
            SocialIconButton { anchors.right: parent.right; y: 12; glyph: "close"; tint: Theme.selection; label: "Close"; onClicked: root.dismissed() }
        }
        Flickable {
            id: viewport
            x: 12; y: header.height; width: panel.width-24; height: panel.height-y-13
            contentWidth: width; contentHeight: body.height; clip: true
            boundsBehavior: Flickable.StopAtBounds
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
            Item {
                id: body
                width: viewport.width-6
                height: layout.height
                Flow {
                    id: layout
                    width: parent.width; spacing: 5
                    readonly property bool paired: width>=278 && root.actions.length>2
                        && !root.actions[1].danger && !root.actions[2].danger
                        && root.actions[1].label.length<=22 && root.actions[2].label.length<=22
                    onPositioningComplete: root.reveal()
                    Repeater {
                        id: buttons
                        model: root.visible ? root.actions : []
                        delegate: Rectangle {
                            required property var modelData
                            required property int index
                            objectName: "pointer-action-"+modelData.id
                            readonly property bool main: index===0 && !modelData.danger
                            readonly property bool common: index===1 || index===2
                            readonly property bool paired: common && layout.paired
                            width: paired ? (layout.width-layout.spacing)/2 : layout.width
                            height: Math.max(main ? 46 : paired ? 52 : 36,caption.implicitHeight+14)
                            radius: 10
                            enabled: modelData.enabled!==false; opacity: enabled?1:.48
                            color: pointer.pressed ? Theme.selection : main ? (pointer.containsMouse?Qt.lighter(root.tint,1.1):root.tint)
                                 : pointer.containsMouse ? Theme.selection : common && !modelData.danger ? Theme.surface : "transparent"
                            border.width: index===root.current ? 2 : main || common ? 1 : 0
                            border.color: index===root.current ? Theme.focusGlow : main ? Qt.darker(root.tint,1.15) : Theme.divider
                            Accessible.role: Accessible.Button
                            Accessible.name: modelData.label
                            Accessible.onPressAction: if (enabled) root.chosen(modelData)
                            MenuGlyph {
                                x: parent.paired?8:13; width: 19; height: 19; anchors.verticalCenter: parent.verticalCenter
                                glyph: modelData.glyph || "chevron"; ink: caption.color
                            }
                            Text {
                                id: caption; x: parent.paired?33:44; width: parent.width-x-10; anchors.verticalCenter: parent.verticalCenter
                                text: modelData.label; textFormat: Text.PlainText; wrapMode: Text.Wrap
                                color: modelData.danger ? Theme.textColor("#a13940") : Theme.ink
                                font.pixelSize: parent.main?16:parent.paired?13:14
                                font.family: parent.main?Theme.displayFamily:Qt.application.font.family
                            }
                            MouseArea {
                                id: pointer; anchors.fill: parent; hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor; onClicked: root.chosen(modelData)
                            }
                        }
                    }
                }
            }
        }
    }
}
