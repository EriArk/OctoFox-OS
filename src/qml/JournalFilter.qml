import QtQuick
import QtQuick.Controls.Basic as Basic

Basic.ComboBox {
    id: control
    height: 34
    textRole: "label"
    valueRole: "id"
    property string selectedId: ""
    currentIndex: Math.max(0,model.findIndex(row=>row.id===selectedId))
    leftPadding: 11; rightPadding: 25
    background: Rectangle {
        color: Theme.surface; radius: 8
        border.color: control.activeFocus || control.hovered ? Theme.rim : Theme.divider
    }
    indicator: Text {
        x: control.width-21; anchors.verticalCenter: parent.verticalCenter
        text: "⌄"; color: Theme.muted; font.pixelSize: 15
    }
    contentItem: Text {
        text: control.displayText; color: Theme.ink; font.pixelSize: 14
        textFormat: Text.PlainText; elide: Text.ElideRight; verticalAlignment: Text.AlignVCenter
    }
    delegate: Basic.ItemDelegate {
        id: option
        required property int index
        required property var modelData
        width: ListView.view.width; height: 34
        background: Rectangle { radius: 5; color: option.index===control.highlightedIndex || option.hovered ? Theme.selection : Theme.paper }
        contentItem: Text {
            text: option.modelData.label; textFormat: Text.PlainText; elide: Text.ElideRight
            font.pixelSize: 14; color: Theme.ink
            verticalAlignment: Text.AlignVCenter; font.bold: option.index===control.currentIndex
        }
    }
    popup: Basic.Popup {
        y: control.height+3; padding: 5; margins: 8
        width: Math.max(182,control.width)
        implicitHeight: Math.min(260,contentItem.contentHeight+10)
        background: Rectangle { color: Theme.paper; radius: 9; border.color: Theme.divider }
        contentItem: ListView {
            clip: true; model: control.popup.visible ? control.delegateModel : null
            currentIndex: control.highlightedIndex
            boundsBehavior: Flickable.StopAtBounds
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
        }
    }
}
