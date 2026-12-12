import QtQuick
import QtQuick.Controls as C
import "DesktopHome.js" as Grid

Item {
    id: root
    objectName:"desktop-home"
    required property var shell
    readonly property var flow: shell.dashboard
    property var items: []
    property string selected: ""
    onSelectedChanged: if (selected && flow) flow.desktopFocus = selected
    property string folder: ""
    property bool editing: false
    property string panel: ""
    readonly property bool modal: !!panel && panel!=="move"
    property var choices: []
    property int cursor: 0
    property string message: ""
    property string dropTarget: ""
    readonly property var sdkWidgets: shell.controls.desktopContributions
    readonly property int gap: 14
    readonly property int columns: area.width >= 940 ? 8 : area.width >= 640 ? 4 : 2
    readonly property real cell: (area.width-(columns-1)*gap)/columns
    readonly property real rowHeight: Math.max(94,Math.min(165,(area.height-4*gap)/5))
    readonly property var shown: items.filter(item=>(item.folder || "")===folder)
    readonly property var layout: Grid.arrange(shown,columns)
    readonly property var current: items.find(item=>item.id===selected) || ({})
    readonly property bool interactive: visible && shell.unobstructed && !shell.quickAppsOpen && !shell.keyboard.open
    Binding { target: root.flow; property: "desktopInputEnabled"; value: root.interactive }
    Connections {
        target: root.flow
        function onDesktopLayoutChanged() { root.reload() }
        function onDesktopInput(action) { root.input(action) }
    }
    Component.onCompleted: reload()
    function reload() {
        const focusID = flow.desktopFocus
        items=flow.desktopLayout; editing=false; panel=""; message=""
        const last = items.find(i => i.id === focusID)
        folder = last?.folder || ""
        selected = last?.id || ""
        repairFocus()
    }
    function repairFocus() {
        if (!shown.some(i=>i.id===selected)) selected=shown.length ? shown[0].id : ""
        Qt.callLater(reveal)
    }
    function reveal() {
        const place=layout.find(p=>p.item.id===selected)
        if(!place)return
        const top=place.y*(rowHeight+gap), bottom=top+place.h*(rowHeight+gap)-gap
        if(top<area.contentY)area.contentY=top
        else if(bottom>area.contentY+area.height)area.contentY=Math.max(0,bottom-area.height)
        area.returnToBounds()
    }
    onColumnsChanged: Qt.callLater(reveal)
    function change(id,values) {
        items=items.map(i=>i.id===id ? Object.assign({},i,values) : i)
    }
    function menu(name,rows) {
        choices=rows; cursor=0; panel=name; message=""
    }
    function option(id,title) { return {id:id,title:title} }
    function editMenu() {
        editing=true
        let rows=[option("add","Add to Home"),option("new","New folder")]
        if(selected) {
            rows.push(option("move","Move"),option("size","Resize"))
            if(!selected.startsWith("folder:")){if(folder || items.some(i=>i.id.startsWith("folder:"))) rows.push(option("group","Move to folder"))}
            else rows.push(option("rename","Rename folder"))
            rows.push(option("remove","Remove from Home"))
        }
        rows.push(option("save","Save layout"),option("cancel","Discard changes"),option("reset","Restore default layout"))
        menu("Edit Home",rows)
    }
    function catalog() {
        let rows=[{id:"continue",title:"Continue",w:3,h:2},option("lobby","Play together"),option("recent","Recent games"),{id:"library",title:"From your library",w:6,h:2},option("friends","Friends"),option("awards","Recent achievements"),option("ship","Ship Home")]
        for(const w of flow.widgetChoices)if(w.id)rows.push(option("widget:"+w.id,w.title))
        for(const app of shell.apps.rows)rows.push({id:"app:"+app.id,title:app.name,art:"image://desktop-app/"+encodeURIComponent(app.icon || "application-x-executable")})
        for(const widget of sdkWidgets)rows.push(option(widget.id,widget.title))
        for(const group of shell.gamesCollections)rows.push(option("collection:"+group.id,group.name))
        rows=rows.concat(flow.gameShortcuts())
        menu("Add to Home",rows.filter(row=>!items.some(i=>i.id===row.id)))
    }
    function add(row) {
        items=items.concat([Object.assign({w:1,h:1,folder:folder},row)])
        selected=row.id;panel="";Qt.callLater(reveal)
    }
    function reorder(id,target) {
        if(!target || id===target)return
        const a=items.slice(), from=a.findIndex(i=>i.id===id), to=a.findIndex(i=>i.id===target)
        if(from<0 || to<0)return
        a.splice(to,0,a.splice(from,1)[0]);items=a;Qt.callLater(reveal)
    }
    function save() {
        if(flow.saveDesktopLayout(items)){editing=false;panel=""}
        else message="Could not save this layout"
    }
    function choose(row) {
        if(!row)return
        const id=row.id
        if(panel==="Edit Home") {
            if(id==="add"){catalog();return}
            if(id==="save"){save();return}
            if(id==="cancel"){reload();return}
            if(id==="reset"){menu("Restore default layout?",[option("keep","Keep editing"),option("reset","Restore defaults")]);return}
            if(id==="new" || id==="rename"){panel=id;nameField.text=id==="rename"?current.title:"Folder";nameField.selectAll();nameField.forceActiveFocus();return}
            if(id==="size"){
                const spans=selected==="continue"?[[3,2],[4,2],[4,3]]:[[1,1],[2,1],[2,2],[3,2]]
                menu("Tile size",spans.map(s=>({id:String(s),title:s.join(" × "),w:s[0],h:s[1]})));return
            }
            if(id==="group"){
                const groups=items.filter(i=>i.id.startsWith("folder:")&&i.id!==folder)
                menu("Move to folder",(folder?[option("","Home")]:[]).concat(groups));return
            }
            if(id==="remove"){
                items=items.filter(i=>i.id!==selected).map(i=>i.folder===selected ? Object.assign({},i,{folder:""}) : i)
                repairFocus()
            }
            panel=id==="move"?"move":"";return
        }
        if(panel==="Restore default layout?"){if(id==="reset"){items=flow.defaultDesktopLayout();folder="";repairFocus()}panel="";return}
        if(panel==="Add to Home"){add(row);return}
        if(panel==="Tile size")change(selected,{w:row.w,h:row.h})
        if(panel==="Move to folder"){change(selected,{folder:id});repairFocus()}
        panel=""
    }
    function finishName() {
        const title=nameField.text.trim()
        if(!title)return
        if(panel==="rename") {change(selected,{title:title});panel=""}
        else {
            // Folders are single-level. A new folder always belongs to Home.
            folder="";let n=1;while(items.some(i=>i.id==="folder:"+n))++n
            add(option("folder:"+n,title))
        }
    }
    function launch(item) {
        const id=item.id || ""
        if(id.startsWith("folder:")){folder=id;selected="";repairFocus();return}
        if(editing){editMenu();return}
        if(id==="continue")shell.activateDashboard("play")
        else if(id==="lobby")shell.activateDashboard("lobbies")
        else if(id==="library")shell.goToPage(1)
        else if(id==="recent")shell.pressButton("Y")
        else if(id.startsWith("collection:")){shell.goToPage(1);shell.openGamesRootItem("collections",id.substring(11))}
        else if(id==="friends")shell.openOnlineFace("chats")
        else if(id==="awards")shell.openProfile()
        else if(id==="ship")shell.openShip()
        else if(id.startsWith("sdk:"))shell.controls.activateContribution(id)
        else if(id.startsWith("game:"))shell.launchDesktopGame(id.substring(5))
        else if(id.startsWith("app:"))shell.apps.openDesktopId(id.substring(4))
        else if(id.startsWith("widget:"))flow.openDesktopWidget(id.substring(7))
    }
    function input(action) {
        if(panel==="rename" || panel==="new"){if(action==="back")panel="";else if(action==="open")finishName();return}
        if(panel && panel!=="move"){
            if(action==="back")panel=""
            else if(action==="open")choose(choices[cursor])
            else if(action==="up" || action==="down")cursor=Math.max(0,Math.min(choices.length-1,cursor+(action==="up"?-1:1)))
            return
        }
        if(action==="edit"){editMenu();return}
        if(current?.id?.startsWith("widget:") && !editing && flow.companion.interacting){
            if(action==="back"){flow.companion.end();return}
        }
        if(action==="back"){
            if(panel==="move")panel=""
            else if(folder){selected=folder;folder="";Qt.callLater(reveal)}
            else if(editing)editMenu()
            return
        }
        if(action==="open"){
            if(panel==="move"){panel="";return}
            if(!selected || editing && !selected.startsWith("folder:"))editMenu();else launch(current)
            return
        }
        const target=Grid.neighbor(layout,selected,action==="left"?-1:action==="right"?1:0,action==="up"?-1:action==="down"?1:0)
        if(panel==="move")reorder(selected,target);else selected=target
        reveal()
    }
    Row {
        id: tools; anchors.right:parent.right; y:3; spacing:8
        CapButton {visible:!!root.folder;width:112;height:32;textSize:14;centered:true;label:"Back to Home";onActivated:{root.selected=root.folder;root.folder="";root.reveal()} }
        CapButton {visible:root.editing;width:84;height:32;textSize:14;centered:true;label:"Discard";onActivated:root.reload()}
        CapButton {visible:root.editing;width:72;height:32;textSize:14;centered:true;tint:Theme.green;label:"Save";onActivated:root.save()}
        CapButton {objectName:"desktop-home-edit";width:128;height:32;textSize:14;centered:true;label:root.editing?"Layout actions":"Edit Home";onActivated:root.editMenu()}
    }
    Text { x:8; y:10; text:root.message || (root.folder?(root.items.find(i=>i.id===root.folder)||{}).title:""); color:Theme.ink;font.family:Theme.displayFamily;font.pixelSize:22 }
    Flickable {
        id: area; x:8;y:tools.height+12;width:parent.width-16;height:parent.height-y-Theme.adventureTabHeight
        clip:true;contentWidth:width;contentHeight:Math.max(height,root.layout.reduce((h,p)=>Math.max(h,(p.y+p.h)*(root.rowHeight+root.gap)),0))
        boundsBehavior:Flickable.StopAtBounds; C.ScrollBar.vertical:C.ScrollBar {}
        Repeater {
            model:root.layout
            Item {
                id:tile; required property var modelData
                readonly property var entry:modelData.item
                readonly property var provider:entry.id.startsWith("widget:") ? root.flow.widgetChoices.find(i=>i.id===entry.id.substring(7)) : root.sdkWidgets.find(i=>i.id===entry.id)
                x:modelData.x*(root.cell+root.gap);y:modelData.y*(root.rowHeight+root.gap)
                width:modelData.w*(root.cell+root.gap)-root.gap;height:modelData.h*(root.rowHeight+root.gap)-root.gap
                readonly property bool shortcut:entry.id.startsWith("app:")||entry.id.startsWith("game:")||entry.id.startsWith("folder:")
                Rectangle {anchors.fill:parent;radius:14;visible:!tile.shortcut && tile.entry.id!=="continue";color:Theme.surface;border.color:Theme.divider}
                Loader {anchors.fill:parent;active:tile.entry.id==="continue";sourceComponent:HomeDashboard {shell:root.shell;showcaseOnly:true}}
                Loader {anchors.fill:parent;active:!!tile.provider && !tile.provider.renderer;sourceComponent:ControlWidget {
                    shell:root.shell;modelData:Object.assign({},tile.provider,{w:tile.modelData.w,h:tile.modelData.h})
                    board:widgetBoard
                }}
                Loader {anchors.fill:parent;active:tile.provider?.renderer==="avatar-care-v1";sourceComponent:HomeCompanionWidget {shell:root.shell;assetBase:tile.provider.assetBase;presentationActive:root.interactive && !root.editing}}
                QtObject {id:widgetBoard;readonly property bool editing:root.editing;readonly property bool moving:false;readonly property bool adjusting:false;readonly property string selected:"";function select(id) {root.selected=tile.entry.id} function activate(id) {root.launch(tile.entry)}}
                Loader {
                    id: richCard
                    anchors.fill:parent
                    active:tile.entry.id==="library" || tile.entry.id==="ship" || tile.entry.id==="friends" || tile.entry.id==="lobby"
                    sourceComponent: DesktopHomeCard { shell:root.shell; kind:tile.entry.id; title:tile.entry.title }
                }
                Row {
                    id: recentArt
                    anchors { left:parent.left; top:parent.top; right:parent.right; margins:10 }
                    height:Math.max(0,parent.height-66);spacing:6
                    visible:tile.entry.id==="recent" && illustrations.length>0 && height>=24
                    readonly property var illustrations: tile.entry.id==="recent" ? root.shell.resumePoints.filter(g=>!!g.preview).slice(0,3) : []
                    Repeater {model:recentArt.illustrations
                        Image {required property var modelData;width:(recentArt.width-6*(recentArt.illustrations.length-1))/recentArt.illustrations.length;height:recentArt.height;asynchronous:true;clip:true;fillMode:Image.PreserveAspectCrop;source:modelData.preview}
                    }
                }
                Column {
                    anchors.centerIn:parent;anchors.verticalCenterOffset:recentArt.visible?(recentArt.height+10)/2:0;width:parent.width-20;spacing:recentArt.visible?2:8
                    visible:!["continue","library","ship","friends","lobby"].includes(tile.entry.id) && !tile.provider
                    Image {anchors.horizontalCenter:parent.horizontalCenter;visible:!!source.toString();width:Math.min(82,tile.width-28);height:width
                        source:tile.entry.art || "";fillMode:Image.PreserveAspectFit;asynchronous:true}
                    MenuGlyph {anchors.horizontalCenter:parent.horizontalCenter;visible:!tile.entry.art && !recentArt.visible;width:34;height:34;glyph:tile.entry.id==="ship"?"ship":tile.shortcut?"folder":tile.entry.id==="lobby"?"game-controller":tile.entry.id==="awards"?"star":tile.entry.id==="friends"?"group":"clock"}
                    Text {width:parent.width;text:tile.entry.title;color:Theme.ink;font.family:Theme.displayFamily;font.pixelSize:18;elide:Text.ElideRight;horizontalAlignment:Text.AlignHCenter}
                    Text {width:parent.width;visible:!!text;text:tile.entry.id==="recent"?(root.shell.resumePoints[0]?.title || "Browse recent games"):tile.entry.id==="lobby"?root.shell.social.homeLobby.title || "Open lobby":tile.entry.id==="friends"?root.flow.people.map(i=>i.name).slice(0,3).join(" · "):tile.entry.id==="awards"?(root.flow.achievements[0]?.title || ""):tile.entry.id.startsWith("folder:")?String(root.items.filter(i=>i.folder===tile.entry.id).length):(tile.entry.id.startsWith("widget:")||tile.entry.id.startsWith("sdk:"))?"Unavailable":""
                        color:Theme.muted;font.pixelSize:13;elide:Text.ElideRight;horizontalAlignment:Text.AlignHCenter}
                }
                Rectangle {anchors.fill:parent;color:"transparent";radius:14;border.width:2;border.color:Theme.focusGlow;visible:root.selected===tile.entry.id && root.interactive || root.dropTarget===tile.entry.id}
                MouseArea {
                    anchors.fill:parent
                    id: tilePointer
                    // Preserve the native screenshot, trophy, launch and companion controls inside rich tiles.
                    acceptedButtons: !root.editing && (tile.entry.id==="continue" || tile.entry.id==="library" || tile.provider?.renderer==="avatar-care-v1")
                        ? Qt.RightButton : Qt.LeftButton|Qt.RightButton
                    property real startX;property real startY;property bool moved:false
                    preventStealing:root.editing
                    onPressed: mouse=>{root.selected=tile.entry.id;startX=mouse.x;startY=mouse.y;moved=false}
                    onPositionChanged: mouse=>{
                        if(!pressed || !root.editing || Math.abs(mouse.x-startX)+Math.abs(mouse.y-startY)<8)return
                        moved=true
                        const p=mapToItem(area.contentItem,mouse.x,mouse.y)
                        const hit=root.layout.find(t=>p.x>=t.x*(root.cell+root.gap) && p.x<(t.x+t.w)*(root.cell+root.gap) && p.y>=t.y*(root.rowHeight+root.gap) && p.y<(t.y+t.h)*(root.rowHeight+root.gap))
                        root.dropTarget=hit?hit.item.id:""
                    }
                    onReleased:{if(moved)root.reorder(tile.entry.id,root.dropTarget);root.dropTarget=""}
                    onCanceled:root.dropTarget=""
                    onClicked: mouse => {
                        if (moved) return
                        if (mouse.button!==Qt.RightButton) { root.launch(tile.entry); return }
                        const gameId=tile.entry.id.startsWith("game:") ? tile.entry.id.slice(5)
                            : richCard.item?.gameAt(tilePointer,mouse.x,mouse.y)
                        if (gameId && !root.editing) root.shell.pointerGameContext(gameId)
                        else root.editMenu()
                    }
                }
                Accessible.role:Accessible.Button;Accessible.name:entry.title;Accessible.onPressAction:root.launch(entry)
            }
        }
    }
    Rectangle {
        anchors.fill:parent;visible:!!root.panel && root.panel!=="move";color:Qt.alpha(Theme.chassisDark,.38)
        MouseArea {anchors.fill:parent;onClicked:root.panel=""}
        Rectangle {
            anchors.centerIn:parent;width:Math.min(420,parent.width-20);height:Math.min(parent.height-16,root.panel==="new"||root.panel==="rename"?152:Math.max(115,choicesView.contentHeight+70))
            color:Theme.paper;radius:14;border.color:Theme.rim
            MouseArea {anchors.fill:parent}
            Text {x:16;y:12;text:root.panel==="new"?"New folder":root.panel==="rename"?"Rename folder":root.panel;color:Theme.ink;font.family:Theme.displayFamily;font.pixelSize:20}
            C.TextField {id:nameField;visible:root.panel==="new"||root.panel==="rename";x:16;y:48;width:parent.width-32;maximumLength:64;placeholderText:"Folder name";onAccepted:root.finishName()}
            C.Button {visible:nameField.visible;anchors.right:parent.right;anchors.bottom:parent.bottom;anchors.margins:12;text:"Save name";onClicked:root.finishName()}
            ListView {id:choicesView;visible:!nameField.visible;x:12;y:45;width:parent.width-24;height:parent.height-y-12;clip:true;model:root.choices;currentIndex:root.cursor
                onCurrentIndexChanged:positionViewAtIndex(currentIndex,ListView.Contain)
                delegate:C.ItemDelegate {required property var modelData;required property int index;width:choicesView.width;height:40;text:modelData.title;highlighted:index===root.cursor;onClicked:root.choose(modelData)
                    background:Rectangle {radius:6;color:parent.highlighted || parent.hovered ? Theme.selection : "transparent"}
                    contentItem:Text {text:modelData.title;color:Theme.ink;font.pixelSize:16;verticalAlignment:Text.AlignVCenter;elide:Text.ElideRight}
                }
                Text {anchors.centerIn:parent;visible:choicesView.count===0;text:"Nothing available to add";color:Theme.muted}
                C.ScrollBar.vertical:C.ScrollBar{}
            }
        }
    }
}
