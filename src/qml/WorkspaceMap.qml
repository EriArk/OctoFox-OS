import QtQuick
import QtQuick.Controls.Basic as Basic

// One surface per real container. Geometry is relative to the Sway work area,
// including when the monitor has a negative origin.
Item {
    id: map
    required property var iconSource
    required property var roomAt
    required property var windows
    required property string selectedId
    signal select(string wid)
    signal invoke(string action, string wid, string value)
    signal options(string wid, point position)
    readonly property var mapped: windows.filter(w=>w.area?.width>0 && w.area.height>0 && w.rect?.width>0 && w.rect.height>0)
    readonly property var area: mapped[0]?.area || ({x:0,y:0,width:1,height:1})
    readonly property real scaleFactor: Math.min(width/area.width,height/area.height)
    // At equal z, Repeater paints later siblings on top. Include covered
    // clients in the restore strip only when their card is inaccessible.
    function stackLevel(w) {
        return (w.fullscreen || w.zoom ? 6 : w.floating ? 3 : 0) + (selectedId===w.id ? 1 : 0)
    }
    function covered(w) {
        const index=mapped.findIndex(other=>other.id===w.id)
        if (index<0) return true
        const r=w.rect
        return mapped.some((other,i)=>{
            if (stackLevel(other)<stackLevel(w) || (stackLevel(other)===stackLevel(w) && i<=index)) return false
            const b=other.rect
            // A strip a few pixels wide is not a usable click target.
            const inset=Math.min(20,r.width/4,r.height/4)
            return b.x<=r.x+inset && b.y<=r.y+inset
                && b.x+b.width>=r.x+r.width-inset && b.y+b.height>=r.y+r.height-inset
        })
    }
    property string dragging: ""
    property string dropId: ""
    property string dropRoom: ""
    function resetDrag() { dragging=""; dropId=""; dropRoom="" }
    function tileAt(point) {
        for (let i=0;i<tiles.count;++i) {
            const cell=tiles.itemAt(i)
            if (cell && cell.canSwap && cell.modelData.id!==dragging
                && cell.contains(cell.mapFromItem(stage,point.x,point.y))) return cell.modelData.id
        }
        return ""
    }
    onVisibleChanged: if (!visible) resetDrag()
    Item {
        id: stage
        anchors.centerIn: parent; clip: true
        width: map.area.width*map.scaleFactor; height: map.area.height*map.scaleFactor
        Repeater {
            id: tiles
            model: map.mapped
            delegate: Item {
                id: cell
                required property var modelData
                readonly property bool selected: map.selectedId===modelData.id
                readonly property bool canSwap: !modelData.floating && !modelData.fullscreen && !modelData.zoom
                readonly property color tint: Theme.tabColors[(Number(modelData.id)+1)%Theme.tabColors.length]
                readonly property bool target: map.dropId===modelData.id
                readonly property var r: modelData.rect
                objectName: "workspace-map-"+modelData.id
                x: (r.x-map.area.x)*map.scaleFactor; y: (r.y-map.area.y)*map.scaleFactor
                width: r.width*map.scaleFactor; height: r.height*map.scaleFactor
                z: map.stackLevel(modelData)
                opacity: map.dragging===modelData.id ? .65 : 1
                clip: true
                activeFocusOnTab: true
                Accessible.role: Accessible.Button; Accessible.name: modelData.title
                Accessible.onPressAction: map.invoke("focus",modelData.id,"")
                Keys.onSpacePressed: map.invoke("focus",modelData.id,"")
                Keys.onMenuPressed: map.options(modelData.id,mapToItem(null,8,38))
                onActiveFocusChanged: if (activeFocus) map.select(modelData.id)
                Rectangle {
                    anchors.fill: parent; anchors.margins: 2
                    radius: 15
                    gradient: Gradient {
                        GradientStop { position: 0; color: Qt.tint(Theme.paper,Qt.alpha(cell.tint,.20)) }
                        GradientStop { position: 1; color: Qt.tint(Theme.paper,Qt.alpha(cell.tint,.46)) }
                    }
                    border.color: cell.target || cell.activeFocus ? Theme.focusGlow
                        : cell.selected || mouse.containsMouse ? Theme.chassis : Qt.darker(cell.tint,1.12)
                    border.width: cell.selected || cell.target || mouse.containsMouse ? 3 : 1
                    Image {
                        anchors.centerIn: parent; anchors.verticalCenterOffset: 18
                        visible: parent.height>95 && parent.width>62
                        width: Math.min(86,cell.width*.32,cell.height*.29); height: width
                        source: map.iconSource(cell.modelData.application)
                        sourceSize: Qt.size(96,96); fillMode: Image.PreserveAspectFit
                    }
                }
                MouseArea {
                    id: mouse
                    anchors.fill: parent; hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    cursorShape: map.dragging ? Qt.ClosedHandCursor : Qt.PointingHandCursor
                    property point start
                    onPressed: event => { start=Qt.point(event.x,event.y); map.select(cell.modelData.id) }
                    onPositionChanged: event => {
                        if (!(pressedButtons & Qt.LeftButton)) return
                        if (!map.dragging && Math.hypot(event.x-start.x,event.y-start.y)<9) return
                        map.dragging=cell.modelData.id
                        map.dropRoom=map.roomAt(mapToItem(null,event.x,event.y))
                        map.dropId=cell.canSwap ? map.tileAt(mapToItem(stage,event.x,event.y)) : ""
                    }
                    onCanceled: map.resetDrag()
                    onReleased: event => {
                        const from=map.dragging, to=map.dropId, room=map.dropRoom
                        map.resetDrag()
                        if (from) {
                            if (room) map.invoke("move",from,room)
                            else if (to) map.invoke("swap",from,to)
                        } else if (event.button===Qt.RightButton)
                            map.options(cell.modelData.id,mapToItem(null,event.x,event.y))
                        else if (contains(Qt.point(event.x,event.y))) map.invoke("focus",cell.modelData.id,"")
                    }
                }
                Rectangle {
                    x: 8; y: 8; radius: 9; width: Math.max(0,parent.width-16); height: 36; color: cell.tint
                    Text {
                        x: 11; anchors.verticalCenter: parent.verticalCenter
                        width: Math.max(0,keys.x-x-4); text: cell.modelData.title; textFormat: Text.PlainText
                        elide: Text.ElideRight; font.pixelSize: 16; font.family: Theme.displayFamily; color: Theme.ink
                    }
                    Row {
                        id: keys
                        anchors.right: parent.right; anchors.rightMargin: 3; anchors.verticalCenter: parent.verticalCenter
                        Repeater {
                            model: [
                                ["options","More actions","more",true],
                                ["minimize","Minimize","minus",cell.width>=210],
                                ["maximize",cell.modelData.zoom?"Restore size":"Maximize",cell.modelData.zoom?"files-copy":"square",cell.width>=210 && !cell.modelData.fullscreen],
                                ["close","Close","close",cell.width>=132]
                            ]
                            delegate: Basic.Button {
                                id: key
                                required property var modelData
                                width: 32; height: 30; padding:0; visible:modelData[3]
                                hoverEnabled:true; activeFocusOnTab:false
                                Accessible.name:modelData[1]
                                Basic.ToolTip.visible:hovered
                                Basic.ToolTip.delay:500; Basic.ToolTip.text:modelData[1]
                                background: Rectangle {
                                    radius:8
                                    color:key.hovered || key.pressed ? key.modelData[0]==="close"?Theme.pink:Theme.paper : "transparent"
                                }
                                contentItem: Item {
                                    Rectangle {
                                        anchors.centerIn: parent; width:12; height:key.modelData[2]==="minus"?2:11
                                        visible:["minus","square"].includes(key.modelData[2]); radius:1
                                        color:"transparent"; border.color:Theme.ink; border.width:1.5
                                    }
                                    MenuGlyph {
                                        anchors.centerIn: parent; width:18; height:18
                                        visible:!["minus","square"].includes(key.modelData[2])
                                        glyph:visible ? key.modelData[2] : ""
                                    }
                                }
                                onClicked: {
                                    if (modelData[0]==="options") map.options(cell.modelData.id,mapToItem(null,0,height))
                                    else map.invoke(modelData[0],cell.modelData.id,"")
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    Text {
        anchors.centerIn:parent; visible: !map.mapped.length
        text: "No windows on this workspace"; font.family: Theme.displayFamily; font.pixelSize: 19; color: Theme.muted
    }
}
