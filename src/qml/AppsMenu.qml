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
    readonly property var target: compact && visible ? flow.menuTarget : ({})
    readonly property bool choosing: compact && !!flow.menu[0]?.id
    onTargetChanged: if (visible && compact && !target.id) Qt.callLater(function(){
        if (root.visible && root.compact && !root.target.id) root.flow.menuAction(-1)
    })
    PointerCard {
        visible: root.compact && !!root.target.id
        origin: root.popupOrigin; tint: Theme.blue
        title: root.target.name || "Application"
        artwork: visible ? "image://desktop-app/"+encodeURIComponent(root.target.icon || "application-x-executable") : ""
        glyph: "desktop"
        subtitle: root.choosing ? "Choose window" : root.target.folder ? "Folder" : root.target.launching ? "Opening…" :
            root.target.minimized ? "Minimized" : root.target.running ? "Running" : root.target.favorite ? "Pinned" : "Application"
        readonly property bool direct: !root.choosing && !root.target.folder
        actions: {
            if (!visible) return []
            const rows=root.flow.menu.map((row,index)=>({
                id:row.id || (row.action==="move" ? "move-"+row.target : row.action) || "option-"+index, index, label:row.label,
                glyph:row.id?"desktop":row.action==="close"?"close":row.action==="home-pin"?"browser-home":index===0?(root.target.folder?"folder":"star"):index===1?"privacy":"desktop",
                danger:row.action==="close" || (index===0 && root.target.id.startsWith("window:"))
            }))
            if (!root.choosing) rows.pop() // Close is in the header.
            if (direct) rows.unshift({id:"open",label:root.target.running?"Switch to app":"Open",glyph:"play",enabled:!root.target.launching})
            return rows
        }
        current: root.flow.menuIndex+(direct?1:0)
        onDismissed: root.flow.menuAction(-1)
        onChosen: action => {
            const id=root.target.id
            if (!id) return
            if (action.id==="open") {
                const dock=root.flow.railFocused
                const point=root.popupOrigin
                root.flow.menuAction(-1)
                const index=(dock?root.flow.rail:root.flow.rows).findIndex(row=>row.id===id)
                if (index<0) return
                root.flow.open(index,dock)
                if (root.flow.menu.length) root.popupOrigin=point
                return
            }
            const live=root.flow.menu[action.index]
            if (live && live.label===action.label && (!live.id || live.id===action.id)) root.flow.menuAction(action.index)
        }
    }
    Rectangle {
        anchors.fill: parent; color: Theme.surfaceColor("#70162723"); visible: !root.compact && root.flow.menu.length > 0
        MouseArea { anchors.fill: parent; onClicked: root.flow.menuAction(-1) }
        Rectangle {
            objectName: "apps-actions-popup"
            x: (parent.width-width)/2
            y: (parent.height-height)/2
            width: Math.min(360,parent.width-16)
            height: Theme.desktopLayout ? Math.min(parent.height-16,78+root.flow.menu.length*48) : Math.min(parent.height-24,84+root.flow.menu.length*48)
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
                    width:actions.width; height:48; flat:true; drillDown:false
                    label:modelData.label; glyph:modelData.id?"desktop":modelData.action==="close"?"close":index===actions.count-1?"back":index===0?"star":"desktop"
                    selected:root.flow.menuIndex===index
                    onActivated:root.flow.menuAction(index)
                }
            }
        }
    }
}
