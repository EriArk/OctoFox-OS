import QtQuick

Item {
    id: root
    required property var flow
    property point popupOrigin: Qt.point(-1,-1)
    readonly property bool compact: Theme.desktopLayout && popupOrigin.x >= 0
    onVisibleChanged: if (!visible) popupOrigin = Qt.point(-1,-1)
    Connections {
        target: root.flow
        function onPointerMenuAt(position) { root.popupOrigin = root.mapFromItem(null, position.x, position.y) }
    }
    Rectangle {
        anchors.fill: parent; color: Theme.surfaceColor("#70162723"); visible: root.flow.menu.length > 0
        MouseArea { anchors.fill: parent; onClicked: root.flow.menuAction(-1) }
        Rectangle {
            objectName: "apps-actions-popup"
            x: root.compact ? Math.max(6, Math.min(root.popupOrigin.x, parent.width-width-6)) : (parent.width-width)/2
            y: root.compact ? Math.max(6, Math.min(root.popupOrigin.y, parent.height-height-6)) : (parent.height-height)/2
            width: Math.min(root.compact ? 302 : 360,parent.width-16)
            height: Theme.desktopLayout ? Math.min(parent.height-16,78+root.flow.menu.length*(root.compact ? 38 : 48)) : Math.min(parent.height-24,84+root.flow.menu.length*48)
            radius: 18; color: Theme.paper; border.color: Theme.divider
            MouseArea { anchors.fill: parent }
            Image {
                visible: Theme.desktopLayout; x:16; y:14; width:32; height:32
                source: "image://desktop-app/"+encodeURIComponent(root.flow.menuTarget.icon || "application-x-executable")
                fillMode: Image.PreserveAspectFit
            }
            Text { x:Theme.desktopLayout ? 58 : 24; y:Theme.desktopLayout ? 14 : 20; height:32; width:parent.width-x-60; verticalAlignment:Text.AlignVCenter; text:Theme.desktopLayout ? root.flow.menuTarget.name || "Application" : "Application"; textFormat:Text.PlainText; elide:Text.ElideRight; font.family:Theme.displayFamily; font.pixelSize:Theme.desktopLayout ? 18 : 24; color:Theme.ink }
            SocialIconButton { anchors.right:parent.right; anchors.rightMargin:16; y:16; glyph:"close"; label:"Back"; onClicked:root.flow.menuAction(-1) }
            ListView {
                id: actions; x:Theme.desktopLayout ? 12 : 18; y:Theme.desktopLayout ? 56 : 66; width:parent.width-36; height:parent.height-y-18; clip:true
                model:root.flow.menu; currentIndex:root.flow.menuIndex; keyNavigationEnabled:false
                onCurrentIndexChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain)
                delegate: ActivityRow {
                    required property var modelData; required property int index
                    objectName: "apps-menu-action-"+index
                    width:actions.width; height:root.compact ? 38 : 48; flat:true; drillDown:false
                    label:modelData.label; glyph:modelData.id?"desktop":modelData.action==="close"?"close":index===actions.count-1?"back":index===0?"star":"desktop"
                    selected:root.flow.menuIndex===index
                    onActivated:root.flow.menuAction(index)
                }
            }
        }
    }
}
