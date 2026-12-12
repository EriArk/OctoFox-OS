import QtQuick
import QtQuick.Controls.Basic as Basic
import QtQuick.Layouts

Item {
    id: root
    required property var flow
    required property bool managing
    signal manage(bool open)
    readonly property int stripHeight: 50
    readonly property var desktopData: flow.workspace
    readonly property var rooms: desktopData.rooms || []
    readonly property var outputs: desktopData.outputs || []
    readonly property var windows: desktopData.windows || []
    readonly property string room: rooms.includes(desktopData.activeRoom) ? desktopData.activeRoom : rooms[0] || ""
    readonly property var here: windows.filter(w=>w.room===room)
    readonly property bool fitting: !!desktopData.fitPreview
    readonly property bool offerFit: Theme.desktopProfile && !fitting && here.some(w =>
        !w.fullscreen && w.area.height > 0 && w.area.height < 620 && w.naturalHeight > w.area.height)
    readonly property var minimized: windows.filter(w=>w.room==="__i3_scratch")
    readonly property var listed: here.concat(minimized)
    readonly property var active: here.find(w=>w.focused) || here.find(w=>w.lastFocused) || null
    property string choice: ""
    readonly property var picked: (managing && listed.find(w=>w.id===choice)) || active || (managing && listed[0]) || null
    readonly property bool stowed: picked?.room==="__i3_scratch"
    readonly property bool regular: !!picked && !stowed && !picked.fullscreen && !picked.zoom
    property var menu: null
    property string form: ""
    property string subject: ""
    property bool returnLive: false
    readonly property bool small: width<1070
    function icon(app) {
        const name=app && !app.includes("/") ? app : "application-x-executable"
        return "image://desktop-app/"+encodeURIComponent(name)
    }
    function label(id) { return id.replace(/^\d+:/,"") }
    function count(id) { return windows.filter(w=>w.room===id).length }
    function describe(w) {
        return w.room==="__i3_scratch" ? "Minimized" : w.fullscreen ? "Fullscreen" :
               w.zoom ? "Maximized" : w.floating ? "Floating" : "Tiled"
    }
    function choose(id) {
        if (!rooms.includes(id)) return
        choice=""
        flow.windowAction("show",id)
    }
    function act(action,id,value) {
        if (!listed.some(w=>w.id===id)) return
        if (managing) choice=id
        flow.windowAction(action,id,value || "")
        if (action==="focus" || action==="fullscreen") manage(false)
    }
    function finish() {
        // The exclusive management layer releases keyboard focus as it unmaps.
        // Restore the chosen live client afterwards, never a minimized one.
        const id=picked?.id
        const originalRoom=room
        manage(false)
        if (id) Qt.callLater(function() {
            if (root.visible && !root.managing && root.room===originalRoom
                    && root.here.some(w=>w.id===id))
                root.flow.windowAction("focus",id)
        })
    }
    function closeTools() {
        form=""; menu=null; subject=""
        if (returnLive) manage(false)
        returnLive=false
    }
    function back() {
        if (menu && menu.kind!=="window" && menu.kind!=="room") menu={kind:"window",point:menu.point}
        else if (menu || form) closeTools()
        else if (managing) finish()
        else return false
        return true
    }
    function edit(kind,id) {
        if (!managing) { returnLive=true; manage(true) }
        menu=null; subject=id; form=kind
        if (kind!=="remove") {
            nameField.text=kind==="rename" ? label(id) : ""
            nameField.forceActiveFocus()
            nameField.selectAll()
        }
    }
    function options(id,point) {
        if (!rooms.includes(id)) return
        if (!managing) { returnLive=true; manage(true) }
        subject=id
        menu={kind:"room",point:point}
    }
    function windowMenu(id,point) {
        if (!listed.some(w=>w.id===id)) return
        choice=id
        subject=id
        menu={kind:"window",point:point}
    }
    function tabAt(point) {
        const p=tabs.mapFromItem(null,point.x,point.y)
        if (!tabs.contains(p)) return ""
        const target=rooms[tabs.indexAt(p.x+tabs.contentX,p.y+tabs.contentY)]
        return target && target!==room ? target : ""
    }
    function commitName() {
        const text=nameField.text.trim()
        if (!text || !["create","rename"].includes(form)) return
        flow.windowAction(form,subject,text)
        closeTools()
    }
    onManagingChanged: {
        if (!managing) { menu=null; form=""; returnLive=false; choice="" }
    }
    onRoomChanged: choice=""
    onVisibleChanged: if (!visible && managing) manage(false)
    onListedChanged: {
        if (choice && !listed.some(w=>w.id===choice)) choice=""
        if (menu && menu.kind!=="room" && !listed.some(w=>w.id===subject)) closeTools()
    }
    onRoomsChanged: if ((menu?.kind==="room" || form) && !rooms.includes(subject)) closeTools()

    component Tool: Basic.Button {
        id: btn
        property string glyph: ""
        property color tint: Theme.paper
        property string hint: ""
        property int badge: -1
        property bool alignLeft: false
        implicitHeight: 36
        implicitWidth: Math.ceil(caption.implicitWidth)+(glyph?26:0)+(badge>=0?34:0)+24
        padding: 0; hoverEnabled: true
        Accessible.name: hint || text
        Basic.ToolTip.visible: hovered && !!hint
        Basic.ToolTip.text: hint
        Basic.ToolTip.delay: 420
        background: Rectangle {
            radius: 10; color: btn.down ? Theme.selection : btn.hovered ? Qt.tint(btn.tint,Qt.alpha(Theme.accent,.16)) : btn.tint
            border.color: btn.visualFocus ? Theme.focusGlow : btn.checked ? Theme.rim : Theme.divider
            border.width: btn.visualFocus || btn.checked ? 2 : 1
            opacity: btn.enabled?1:.55
        }
        contentItem: Item {
            opacity: btn.enabled?1:.48
            MenuGlyph {
                visible: !!btn.glyph; glyph: btn.glyph; width: 18; height: 18
                x: !btn.text ? (parent.width-width)/2 : 10; anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                id: caption
                anchors.fill: parent; anchors.leftMargin: btn.glyph?34:10; anchors.rightMargin: btn.badge>=0?36:9
                text: btn.text; textFormat: Text.PlainText; elide: Text.ElideRight
                font.family: Theme.displayFamily; font.pixelSize: 15; color: Theme.ink
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: btn.alignLeft || btn.glyph || btn.badge>=0 ? Text.AlignLeft : Text.AlignHCenter
            }
            Rectangle {
                visible: btn.badge>=0; anchors.right: parent.right; anchors.rightMargin: 7
                anchors.verticalCenter: parent.verticalCenter
                width: 23; height: 22; radius: 8; color: btn.checked ? Theme.chassis : Theme.selection
                Text { anchors.centerIn: parent; text: btn.badge; color: btn.checked?Theme.accentInk:Theme.ink; font.pixelSize: 12; font.bold: true }
            }
        }
    }
    Rectangle {
        id: toolbar
        width: parent.width; height: root.stripHeight; radius: 14
        color: Theme.selection; border.color: Theme.divider
        enabled: !root.menu && !root.form
        RowLayout {
            anchors.fill: parent; anchors.margins: 7; spacing: 6
            Tool { visible: tabs.contentWidth>tabs.width && !tabs.atXBeginning; text:"‹"; hint:"Previous workspaces"; onClicked:tabs.flick(900,0) }
            ListView {
                id: tabs
                Layout.fillWidth: true; Layout.preferredHeight: 36
                Layout.maximumWidth: Math.max(1,contentWidth)
                orientation: ListView.Horizontal; clip: true; spacing: 5
                boundsBehavior: Flickable.StopAtBounds
                model: root.rooms
                currentIndex: root.rooms.indexOf(root.room)
                onCurrentIndexChanged: if (currentIndex>=0) positionViewAtIndex(currentIndex,ListView.Contain)
                delegate: Tool {
                    id: tab
                    required property string modelData
                    objectName: "workspace-tab-"+modelData
                    text: root.label(modelData); badge: root.count(modelData)
                    width: Math.min(196,Math.max(112,implicitWidth))
                    checked: root.room===modelData
                    tint: overview.dropRoom===modelData ? Theme.yellow : checked ? Theme.tabColors[4] : Theme.paper
                    hint: text+" · "+badge+" windows"
                    onClicked: root.choose(modelData)
                    TapHandler { acceptedButtons: Qt.RightButton; onTapped: point => root.options(tab.modelData,root.mapFromItem(null,point.scenePosition.x,point.scenePosition.y)) }
                }
            }
            Tool { visible: tabs.contentWidth>tabs.width && !tabs.atXEnd; text:"›"; hint:"Next workspaces"; onClicked:tabs.flick(-900,0) }
            Tool { text:"＋"; hint:"New workspace"; tint:Theme.green; Layout.preferredWidth:38; onClicked:root.edit("create",root.room) }
            Tool { glyph:"more"; hint:"Workspace options"; Layout.preferredWidth:38; onClicked:root.options(root.room,mapToItem(root,0,height)) }
            Item { Layout.fillWidth: true; Layout.preferredWidth: 0; Layout.minimumWidth: 1 }
            Tool {
                visible: root.offerFit
                text: "Fit display"; tint: Theme.blue
                hint: "Preview a smaller scale for this monitor for 15 seconds"
                onClicked: root.flow.windowAction("display-fit",root.desktopData.roomOutputs[root.room])
            }
            Tool { visible: root.fitting; text:"Undo"; onClicked:root.flow.windowAction("display-revert") }
            Tool { visible: root.fitting; text:"Keep scale"; tint: Theme.green; onClicked:root.flow.windowAction("display-keep") }
            Text {
                visible: !root.small && !root.fitting && !root.offerFit
                text: root.picked ? root.describe(root.picked) : "Auto tiling"
                color: Theme.muted; font.pixelSize: 13
            }
            Repeater {
                model: root.fitting ? [] : ["horizontal","vertical","float"]
                delegate: Tool {
                    required property string modelData
                    readonly property bool floatKey: modelData==="float"
                    Layout.preferredWidth: 39
                    enabled: root.regular && (floatKey || !root.picked.floating)
                    checked: enabled && (floatKey ? root.picked.floating : root.picked.split===modelData)
                    hint: floatKey ? (checked?"Tile window":"Float window") : modelData==="horizontal" ? "Split left / right" : "Split top / bottom"
                    tint: checked ? Theme.blue : Theme.paper
                    MenuGlyph {
                        anchors.centerIn: parent; width: 19; height: 19
                        glyph: parent.floatKey ? "files-copy" : "files-dual"
                        rotation: parent.modelData==="vertical" ? 90 : 0
                    }
                    onClicked: root.act(modelData,root.picked.id)
                }
            }
            Tool {
                objectName: "workspace-manage"
                text: root.managing ? "Done" : "Manage windows"
                tint: root.managing ? Theme.green : Theme.yellow
                Layout.preferredWidth: root.small?151:172
                onClicked: root.managing ? root.finish() : root.manage(true)
            }
        }
    }
    Column {
        visible: !root.managing && !root.here.length
        anchors.centerIn: parent; spacing: 12
        MenuGlyph { anchors.horizontalCenter: parent.horizontalCenter; glyph:"desktop"; width:52; height:52; ink:Theme.muted }
        Text { anchors.horizontalCenter: parent.horizontalCenter; text:"Open an application from Apps"; font.family:Theme.displayFamily; font.pixelSize:21; color:Theme.ink }
        Tool {
            anchors.horizontalCenter: parent.horizontalCenter
            visible: root.minimized.length>0; text:"Minimized windows"; badge:root.minimized.length
            onClicked:root.manage(true)
        }
    }
    // Fully covered clients and minimized windows have no clickable surface.
    // Only those need a shortcut below the map.
    readonly property var shortcuts: {
        if (!managing) return []
        const front=here.find(w=>w.zoom || w.fullscreen)
        return (front ? here.filter(w=>w.id!==front.id) : here.filter(w=>overview.covered(w))).concat(minimized)
    }
    ColumnLayout {
        visible: root.managing; enabled: !root.form && !root.menu
        anchors.fill: parent; anchors.topMargin: toolbar.height+Theme.panelInset
        anchors.bottomMargin: Theme.adventureTabHeight-5
        spacing: 8
        WorkspaceMap {
            id: overview
            Layout.fillWidth: true; Layout.fillHeight: true
            windows: root.managing ? root.here : []
            iconSource: root.icon; selectedId: root.picked?.id || ""
            roomAt: root.tabAt
            onSelect: wid => root.choice=wid
            onInvoke: (action,wid,value) => root.act(action,wid,value)
            onOptions: (wid,point) => root.windowMenu(wid,root.mapFromItem(null,point.x,point.y))
        }
        ListView {
            id: hiddenWindows
            visible: count>0
            Layout.fillWidth: true; Layout.preferredHeight: 38
            orientation: ListView.Horizontal; spacing: 7; clip: true
            model: root.shortcuts
            delegate: Tool {
                id: shortcut
                required property var modelData
                text: modelData.title; width: Math.min(240,implicitWidth)
                glyph: modelData.room==="__i3_scratch" ? "arrow-up" : "desktop"
                hint: (modelData.room==="__i3_scratch"?"Restore · ":"Focus · ")+text
                onClicked: root.act("focus",modelData.id)
                TapHandler {
                    acceptedButtons: Qt.RightButton
                    onTapped: p => root.windowMenu(shortcut.modelData.id,root.mapFromItem(null,p.scenePosition.x,p.scenePosition.y))
                }
            }
        }
    }

    function ruleName(rule) {
        return ({tile:"Always tile",float:"Always float",fullscreen:"Always fullscreen"})[rule] || "Default"
    }
    function commands() {
        if (!menu) return []
        const kind=menu.kind
        const rows=[]
        if (kind==="room") {
            if (room!==subject) rows.push({id:"show",label:"Switch workspace",glyph:"desktop"})
            if (subject!=="2:Apps") rows.push({id:"rename",label:"Rename workspace",glyph:"pencil"})
            rows.push({id:"create",label:"New workspace",glyph:"files-grid"})
            const display=desktopData.roomOutputs?.[subject]
            if (display && outputs.length>1) for (const out of outputs)
                if (out!==display) rows.push({id:"room-output",value:out,label:"Move workspace to "+out,glyph:"desktop"})
            if (subject!=="2:Apps") rows.push({id:"remove",label:"Remove workspace",glyph:"files-trash",danger:true})
        } else {
            const w=listed.find(win=>win.id===subject)
            if (!w) return []
            if (kind==="window") {
                const hidden=w.room==="__i3_scratch"
                rows.push({id:"focus",label:hidden?"Restore window":"Focus window",glyph:"desktop"})
                if (!hidden) {
                    if (!w.zoom && !w.fullscreen)
                        rows.push({id:"float",label:w.floating?"Tile":"Float",glyph:"files-copy"})
                    rows.push({id:"fullscreen",label:w.fullscreen?"Exit fullscreen":"Fullscreen",glyph:"expand"})
                    if (!w.fullscreen) rows.push({id:"maximize",label:w.zoom?"Restore size":"Maximize",glyph:"desktop"})
                    rows.push({id:"minimize",label:"Minimize",glyph:"arrow-down"})
                    if (rooms.length>1) rows.push({id:"move",label:"Move to workspace",glyph:"files-dual"})
                    if (outputs.length>1) rows.push({id:"output",label:"Move to monitor",glyph:"desktop"})
                    if (w.application && !w.zoom && !w.fullscreen)
                        rows.push({id:"rule",label:"Placement · "+ruleName(w.rule),glyph:"settings"})
                    if (w.application && outputs.length>1)
                        rows.push({id:"output-rule",label:"Launch monitor · "+(w.preferredOutput || "Automatic"),glyph:"desktop"})
                }
                rows.push({id:"close",label:"Close window",glyph:"close",danger:true})
            }
            if (kind==="rule") for (const rule of ["default","tile","float","fullscreen"])
                rows.push({id:kind,value:rule,label:ruleName(rule),glyph:rule==="default"?"settings":"desktop",enabled:w.rule!==rule})
            if (kind==="move") for (const id of rooms)
                if (id!==w.room) rows.push({id:kind,value:id,label:label(id),glyph:"files-dual"})
            if (kind==="output-rule") rows.push({id:kind,value:"",label:"Automatic",glyph:"desktop"})
            if (kind==="output" || kind==="output-rule") for (const out of outputs)
                if (kind!=="output" || w.output!==out) rows.push({id:kind,value:out,label:out,glyph:"desktop"})
        }
        return rows
    }
    PointerCard {
        visible: !!root.menu
        title: root.menu?.kind==="room" ? root.label(root.subject) : root.listed.find(w=>w.id===root.subject)?.title || "Window"
        subtitle: root.menu?.kind==="room" ? "Workspace  ·  "+root.count(root.subject)+" open" :
            ({"window":root.picked ? root.describe(root.picked) : "","move":"Move to workspace","rule":"Window placement","output":"Move to monitor","output-rule":"Launch monitor"})[root.menu?.kind] || ""
        glyph: "desktop"; tint:Theme.tabColors[4]
        artwork: root.menu && root.menu.kind!=="room" ? root.icon(root.picked?.application) : ""
        origin:root.menu?.point || Qt.point(0,0)
        actions:root.commands()
        onDismissed: root.closeTools()
        onChosen: action => {
            const target=root.subject
            if (!root.commands().some(row=>row.id===action.id && row.value===action.value && row.enabled!==false)) {
                root.closeTools()
                return
            }
            if (["create","rename","remove"].includes(action.id)) { root.edit(action.id,target); return }
            if (root.menu.kind==="window" && ["move","output","rule","output-rule"].includes(action.id)) {
                root.menu={kind:action.id,point:root.menu.point}
                return
            }
            if (action.id==="show") root.choose(target)
            else if (action.id==="room-output") root.flow.windowAction(action.id,target,action.value)
            else root.act(action.id,target,action.value)
            root.closeTools()
        }
    }
    Rectangle {
        anchors.fill:parent; color:Qt.alpha(Theme.chassisDark,.35); visible:!!root.form; radius:14
        MouseArea { anchors.fill:parent; onClicked:root.closeTools() }
        Rectangle {
            width: Math.min(426,parent.width-24); height:editor.height+40; anchors.centerIn:parent
            radius:18; color:Theme.paper; border.color:Theme.chassis; border.width:2
            MouseArea { anchors.fill:parent }
            Column {
                id:editor; x:20; y:20; width:parent.width-40; spacing:14
                readonly property bool remove: root.form==="remove"
                readonly property int occupants: root.count(root.subject)
                Text {
                    width:parent.width; elide:Text.ElideRight; textFormat:Text.PlainText
                    text:editor.remove ? "Remove "+root.label(root.subject)+"?" : root.form==="rename" ? "Rename workspace" : "New workspace"
                    font.pixelSize:23; font.family:Theme.displayFamily; color:Theme.ink
                }
                Basic.TextField {
                    id:nameField; width:parent.width; height:40; visible:!editor.remove; maximumLength:48
                    leftPadding:10; font.pixelSize:16; color:Theme.ink; placeholderText:"Workspace name"; placeholderTextColor:Theme.muted
                    background: Rectangle {radius:10; color:Theme.surface; border.color:nameField.activeFocus?Theme.focusGlow:Theme.divider; border.width:2}
                    onAccepted:root.commitName()
                }
                Text {
                    visible:editor.remove; width:parent.width; wrapMode:Text.Wrap; color:Theme.muted
                    text: editor.occupants ? "Move "+editor.occupants+(editor.occupants===1?" open window":" open windows")+" to" : "This workspace is empty."
                }
                Basic.ComboBox {
                    id:destination; width:parent.width; visible:editor.remove && editor.occupants>0
                    model:root.rooms.filter(r=>r!==root.subject)
                    displayText:root.label(currentText)
                }
                Row {
                    spacing:8; anchors.right: parent.right
                    Tool {text:"Cancel"; onClicked:root.closeTools()}
                    Tool {
                        text: editor.remove ? (editor.occupants?"Move and remove":"Remove") : root.form==="create"?"Create":"Save"
                        tint:editor.remove?Theme.pink:Theme.green
                        enabled:editor.remove ? root.subject!=="2:Apps" && (!editor.occupants || !!destination.currentText) : !!nameField.text.trim()
                        onClicked:{
                            if (!editor.remove) {root.commitName(); return}
                            root.flow.windowAction(editor.occupants?"move-and-remove":"remove",root.subject,destination.currentText)
                            root.closeTools()
                        }
                    }
                }
            }
        }
    }
    Text {
        anchors.right:parent.right; anchors.bottom:parent.bottom; width:parent.width*.5
        text:root.flow.workspaceError; textFormat:Text.PlainText; visible:!!text; elide:Text.ElideRight
        horizontalAlignment:Text.AlignRight; color:Theme.textColor("#a13940")
    }
}
