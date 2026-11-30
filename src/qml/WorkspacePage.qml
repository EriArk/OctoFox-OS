import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
    required property var flow
    required property bool managing
    signal manage(bool open)
    property string room: "2:Apps"
    property string selectedWindow: ""
    property bool renaming: false
    property string removing: ""
    property bool naming: false
    readonly property var rooms: flow.workspace.rooms || []
    readonly property var windows: flow.workspace.windows || []
    readonly property var picked: windows.find(w => w.id === selectedWindow) || null
    Connections {
        target: root.flow
        function onChanged() {
            const current = root.flow.workspace.activeRoom
            if (current && root.rooms.includes(current)) root.room = current
        }
    }
    onRoomsChanged: if (!rooms.includes(room)) room = rooms[0] || "2:Apps"
    function chooseRoom(value) {
        room = value
        flow.windowAction("show", value)
        manage(false)
    }
    function windowAction(action, value) {
        if (!picked) return
        flow.windowAction(action, picked.id, value || "")
        if (action === "focus" || action === "fullscreen") manage(false)
    }
    component Tool: Button {
        id: button
        property bool listRow: false
        implicitHeight: listRow ? 44 : 34
        leftPadding: 12; rightPadding: 12
        background: Rectangle {
            radius: 7; color: button.checked || button.hovered || button.down ? Theme.selection : Theme.paper
            border.color: button.activeFocus ? Theme.focusGlow : Theme.divider
        }
        contentItem: Text {
            text: button.text; textFormat: Text.PlainText; color: button.enabled ? Theme.ink : Theme.muted
            verticalAlignment: Text.AlignVCenter; horizontalAlignment: button.listRow ? Text.AlignLeft : Text.AlignHCenter
            font.pixelSize: 14; elide: Text.ElideRight
        }
    }
    ColumnLayout {
        anchors.fill: parent; spacing: 8
        RowLayout {
            Layout.fillWidth: true
            ListView {
                id: strip
                Layout.fillWidth: true; Layout.preferredHeight: 38
                orientation: ListView.Horizontal; clip: true; spacing: 4
                model: root.rooms
                delegate: Tool {
                    required property string modelData
                    width: Math.min(170, implicitWidth); text: modelData.replace(/^\d+:/,"")
                    checked: root.room === modelData
                    onClicked: root.chooseRoom(modelData)
                }
            }
            Tool { text: root.managing ? "Done" : "Manage windows"; onClicked: root.manage(!root.managing) }
        }
        Rectangle {
            Layout.fillWidth: true; Layout.fillHeight: true
            Layout.maximumWidth: 1000; Layout.alignment: Qt.AlignHCenter
            radius: 10; color: Theme.paper; border.color: Theme.divider; visible: root.managing
            ColumnLayout {
                anchors.fill: parent; anchors.margins: 14
                RowLayout {
                    Tool { text: "New workspace"; onClicked: { root.renaming=false; root.naming=true; nameField.clear(); nameField.forceActiveFocus() } }
                    Tool { text: "Rename"; enabled: root.room !== "2:Apps"; onClicked: { root.renaming=true; root.naming=true; nameField.text=root.room.replace(/^\d+:/,""); nameField.forceActiveFocus() } }
                    Tool { text: "Remove workspace"; enabled: root.room !== "2:Apps"; onClicked: {
                        if (root.windows.some(w => w.room===root.room)) root.removing=root.room
                        else root.flow.windowAction("remove",root.room)
                    } }
                }
                RowLayout {
                    visible: root.naming
                    TextField { id: nameField; placeholderText: "Workspace name"; maximumLength: 48; onAccepted: saveName.clicked() }
                    Tool { id: saveName; text: "Save"; enabled: nameField.text.trim().length > 0; onClicked: { root.flow.windowAction(root.renaming ? "rename" : "create",root.room,nameField.text.trim()); root.naming=false } }
                    Tool { text: "Cancel"; onClicked: root.naming=false }
                }
                RowLayout {
                    visible: !!root.removing
                    Label { text:"Move open windows to"; color:Theme.ink }
                    ComboBox { id:moveTo; model:root.rooms.filter(r=>r!==root.removing) }
                    Tool { text:"Move and remove"; onClicked:{ root.flow.windowAction("move-and-remove",root.removing,moveTo.currentText);root.removing="" } }
                    Tool { text:"Cancel"; onClicked:root.removing="" }
                }
                Rectangle {
                    id:map; Layout.fillWidth:true; Layout.preferredHeight:Math.min(100,root.height*.19)
                    color:Theme.surface; radius:6; clip:true
                    Repeater {
                        model:root.windows.filter(w=>w.room===root.room && w.area && w.area.width)
                        Tool {
                            required property var modelData
                            readonly property var a:modelData.area
                            readonly property var r:modelData.rect
                            readonly property real ratio:Math.min(map.width/a.width,map.height/a.height)
                            x:(map.width-a.width*ratio)/2+(r.x-a.x)*ratio; y:(r.y-a.y)*ratio
                            width:Math.max(1,r.width*ratio);height:Math.max(1,r.height*ratio)
                            text:modelData.title; checked:root.selectedWindow===modelData.id
                            onClicked:root.selectedWindow=modelData.id
                        }
                    }
                }
                ListView {
                    Layout.fillWidth: true; Layout.fillHeight: true; clip: true
                    model: root.windows
                    delegate: Tool {
                        required property var modelData
                        listRow: true; width: ListView.view.width; checked: modelData.id === root.selectedWindow
                        text: modelData.title + "   ·   " + (modelData.room === "__i3_scratch" ? "Minimized" : modelData.room.replace(/^\d+:/,""))
                        onClicked: root.selectedWindow = modelData.id
                    }
                    Label { anchors.centerIn: parent; visible: !root.windows.length; text: "No open windows"; color: Theme.muted }
                }
                Flow {
                    Layout.fillWidth: true; Layout.preferredHeight: childrenRect.height; spacing: 5
                    visible: !!root.picked
                    Repeater {
                        model: [["Focus","focus"],[root.picked && root.picked.floating ? "Tile" : "Float","float"],[root.picked && root.picked.zoom ? "Restore size" : "Maximize","maximize"],["Fullscreen","fullscreen"],["Minimize","minimize"],["Split horizontal","horizontal"],["Split vertical","vertical"],["Close","close"]]
                        Tool { required property var modelData; text: modelData[0]; onClicked: root.windowAction(modelData[1]) }
                    }
                    ComboBox {
                        visible: !!root.picked && !!root.picked.application
                        model:["Default placement","Always tile","Always float","Always fullscreen"]
                        currentIndex:root.picked?["default","tile","float","fullscreen"].indexOf(root.picked.rule):0
                        onActivated:root.windowAction("rule",["default","tile","float","fullscreen"][currentIndex])
                    }
                    ComboBox {
                        visible:!!root.picked && (root.flow.workspace.outputs || []).length>1
                        model:["Automatic",...(root.flow.workspace.outputs || [])]
                        displayText:"Launch monitor · "+(root.picked?.preferredOutput || "Automatic")
                        onActivated:root.windowAction("output-rule",currentIndex?currentText:"")
                    }
                    ComboBox { id: destination; model: root.rooms; enabled: !!root.picked; onActivated: root.windowAction("move",currentText); displayText: "Move to workspace" }
                    ComboBox { model: root.flow.workspace.outputs || []; visible: count > 1; onActivated: root.windowAction("output",currentText); displayText: "Move to monitor" }
                }
                Label { visible: text.length>0; text: root.flow.workspaceError; color: Theme.ink }
            }
        }
        Item { Layout.fillHeight: true; visible: !root.managing
            Text { x:8; y:20; visible: !root.windows.length; text: "Open an application from Apps"; color: Theme.muted }
        }
    }
}
