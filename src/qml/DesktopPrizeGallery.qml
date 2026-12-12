import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var panel
    readonly property var view: panel.view
    readonly property var shelf: view.shelf || []
    readonly property var items: view.items || []
    readonly property bool compact: height < 415 || width < 890
    readonly property int columns: collection.width >= 645 ? 3 : 2
    readonly property int shelfHeight: compact ? 74 : Math.min(150,Math.floor(height*.25))
    readonly property string owner: view.player_id || ""
    property int filter: 0
    property int shelfGame: 0
    property int action: -1
    readonly property var rows: {
        const matches=[]
        for (let i=0;i<items.length;++i) {
            const award=items[i]
            if (filter===0 || (filter===1 && award.trophy) || (filter===2 && award.level>0)) matches.push(i)
        }
        return matches
    }
    readonly property var external: shelf.find(t => t.game_id===shelfGame)
    readonly property int selectedRow: external ? -1 : rows.indexOf(view.index)
    readonly property var selected: external || (selectedRow>=0 ? items[view.index] : null) || ({})
    readonly property bool displayed: !!external || !!selected.on_shelf
    readonly property bool canDisplay: !!(external || selected.trophy) && view.connected && !view.busy && !view.stale
    readonly property string status: view.status || (view.busy ? "Refreshing collection…" :
        view.stale && items.length ? "Saved collection · Reconnect to refresh" : !view.connected ? "Sign in to restore your rewards." : "")
    onOwnerChanged: { filter=0; shelfGame=0; action=-1 }
    onExternalChanged: if(!external && shelfGame) shelfGame=0
    onRowsChanged: Qt.callLater(ensureSelection)
    onVisibleChanged: if (visible)Qt.callLater(ensureSelection)
    onSelectedRowChanged: Qt.callLater(reveal)
    onColumnsChanged: Qt.callLater(reveal)
    function date(value) {
        const d=new Date(value)
        return value && !isNaN(d.getTime()) ? Qt.formatDate(d,"d MMM yyyy") : ""
    }
    function choose(i) {
        if(i<0 || i>=rows.length)return
        action=-1
        shelfGame=0
        panel.shell.activate(100+rows[i],"profile")
    }
    function ensureSelection() {
        if (visible && rows.length && selectedRow<0 && !external && panel.active) choose(0)
    }
    function changeFilter(i) {
        action=-1
        shelfGame=0
        filter=i
        ensureSelection()
        reveal()
    }
    function inspectShelf(game) {
        action=-1
        filter=0
        const i=items.findIndex(t=>t.game_id===game)
        if(i>=0)choose(i)
        else shelfGame=game
    }
    function reveal() {
        if (selectedRow>=0 && grid.count>selectedRow)grid.positionViewAtIndex(selectedRow,GridView.Contain)
    }
    function perform(id) {
        if(!panel.active)return
        if(id===2){
            if (!canDisplay)return
            if(external){panel.account.removeDisplayedTrophy(shelfGame);return}
        }
        panel.shell.activate(id,"profile")
    }
    readonly property var actions: [refresh,celebrate,place,earlier,closet]
    function cycle(delta) {
        for(let n=0;n<actions.length;n++){
            action=(action+delta+actions.length)%actions.length
            if(actions[action].enabled && actions[action].visible)return
        }
        action=-1
    }
    Binding { target: root.panel.shell; property: "desktopPrizeGrid"; value: root.panel.active }
    Connections {
        target: root.panel.shell
        function onPrizeNavigation(direction) {
            if (!root.panel.active)return
            if(direction==="previous" || direction==="next") {
                root.changeFilter((root.filter+(direction==="previous"?2:1))%3)
            } else if(direction==="actions") {
                if(root.action>=0)root.action=-1
                else root.cycle(1)
            } else if(direction==="confirm"){
                if(root.action>=0) {
                    const button=root.actions[root.action]
                    if(button.enabled && button.visible)root.perform(root.action)
                }else if(root.canDisplay)root.perform(2)
                else if(root.selected.slot)root.perform(4)
                else root.cycle(1)
            } else if(root.action>=0) {
                if(direction==="up" || direction==="down")root.action=-1
                else root.cycle(direction==="left"?-1:1)
            } else {
                const delta=direction==="down"?root.columns:direction==="up"?-root.columns:direction==="left"?-1:1
                const dest=root.selectedRow+delta
                if(!root.rows.length || (direction==="down" && dest>=root.rows.length))root.cycle(1)
                else root.choose(Math.max(0,Math.min(root.rows.length-1,dest)))
            }
        }
    }
    component Label: Text {
        color: Theme.ink; font.pixelSize: 13; textFormat: Text.PlainText; elide: Text.ElideRight
    }
    component Command: JournalTool {
        required property int number
        marked: root.action===number
        height: 33; labelSize: root.compact ? 12 : 14
        tint: number===1 ? Theme.yellow : number===2 ? Theme.green : number===4 ? Theme.pink : Theme.blue
        onClicked: { root.action=number;root.perform(number) }
    }
    Item {
        id: collection
        width: Math.floor(parent.width*.655); height: parent.height
        Label { font.family: Theme.displayFamily; font.pixelSize: root.compact?17:21; text: "Your trophy shelf" }
        Label { anchors.right: parent.right; y: 4; text: root.shelf.length+" / 5 displayed"; color: Theme.muted }
        Rectangle {
            id: cabinet
            y: root.compact?25:33; width: parent.width; height: root.shelfHeight; radius: 10
            color: Theme.chassisDark
            HomeCardBackdrop { anchors.fill: parent; radius: cabinet.radius }
            Rectangle {
                anchors.fill: parent; radius: cabinet.radius; color: "#70203938"
                border.width: 2; border.color: Theme.chassis
            }
            Row {
                anchors.fill: parent; anchors.margins: 6; spacing: 6
                Repeater {
                    model: 5
                    delegate: Rectangle {
                        id: slot
                        required property int index
                        readonly property var trophy: root.shelf[index] || ({})
                        readonly property bool occupied: !!trophy.game_id
                        width: (parent.width-24)/5; height: parent.height-5; radius: 7
                        color: hover.containsMouse ? "#4ffffde6" : occupied ? "#28fff7da" : "#40082023"
                        border.color: occupied && root.selected.game_id===trophy.game_id ? Theme.focusGlow : "#48d1e7df"
                        PrizeEmblem { gallery: true;
                            visible: slot.occupied; anchors.horizontalCenter: parent.horizontalCenter
                            width: Math.min(parent.width-4,parent.height-18); height: width
                            kind: slot.trophy.hardcore ? "hardcore" : slot.trophy.completed ? "completed" : "beaten"
                        }
                        MenuGlyph {
                            visible: !slot.occupied; anchors.horizontalCenter: parent.horizontalCenter; y: (parent.height-height-17)/2
                            width: Math.min(39,parent.height-25); height: width; glyph: "trophy"; ink: "#89d0e3db"
                        }
                        Label {
                            anchors.bottom: parent.bottom; anchors.bottomMargin: 3; x: 4; width: parent.width-8
                            horizontalAlignment: Text.AlignHCenter; text: slot.occupied ? slot.trophy.title : "Empty"
                            font.pixelSize: root.compact ? 10 : 12; color: slot.occupied?"#fff6cd":"#bed4cf"
                        }
                        MouseArea { id: hover; anchors.fill: parent; hoverEnabled: true; enabled: slot.occupied; onClicked: root.inspectShelf(slot.trophy.game_id) }
                        Accessible.role: occupied ? Accessible.Button : Accessible.StaticText
                        Accessible.name: occupied ? trophy.title : "Empty place "+(index+1)
                        Accessible.onPressAction: if(occupied)root.inspectShelf(trophy.game_id)
                    }
                }
            }
            Rectangle {
                anchors.bottom: parent.bottom; width: parent.width; height: 8; radius: 4
                gradient: Gradient {
                    GradientStop { position: 0; color: "#ffe3a4" }
                    GradientStop { position: .32; color: "#ddad72" }
                    GradientStop { position: 1; color: "#946342" }
                }
            }
        }
        Item {
            id: filters
            y: cabinet.y+cabinet.height+6; width: parent.width; height: root.compact?30:36
            Label { anchors.verticalCenter: parent.verticalCenter; text: "Collection"; font.family: Theme.displayFamily; font.pixelSize: root.compact?16:20 }
            Row {
                anchors.right: parent.right; spacing: 5
                Repeater {
                    model: ["All","Game trophies","Level rewards"]
                    delegate: JournalTool {
                        id: tab
                        required property int index
                        required property string modelData
                        text: modelData; width: index===0 ? 51 : root.compact?101:134; height: filters.height
                        hoverEnabled: true
                        Accessible.role: Accessible.PageTab; Accessible.selected: root.filter===index; Accessible.name: text
                        selected: root.filter===index; labelSize: root.compact?12:14
                        tint: Qt.tint(Theme.surface,Qt.alpha(Theme.rim,Theme.dark ? .70 : .23))
                        onClicked: root.changeFilter(index)
                    }
                }
            }
        }
        GridView {
            id: grid; objectName: "desktop-prize-grid"
            y: filters.y+filters.height+6; width: parent.width; height: Math.max(1,footer.y-y-4)
            // A ceremony can close straight into the profile. Avoid pending offscreen
            // delegates when the gallery loader is released in the same frame.
            model: visible ? root.rows.length : 0
            cacheBuffer: 0
            currentIndex: visible ? root.selectedRow : -1; clip: true; boundsBehavior: Flickable.StopAtBounds
            cellWidth: Math.floor((width-6)/root.columns)
            cellHeight: Math.max(82,Math.floor(height/Math.max(1,Math.round(height/(root.compact?91:119)))))
            onCellHeightChanged: Qt.callLater(root.reveal)
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
            delegate: Rectangle {
                id: tile
                required property int index
                readonly property var award: root.items[root.rows[index]] || ({})
                readonly property bool chosen: root.selectedRow===index
                width: grid.cellWidth-6; height: grid.cellHeight-6; radius: 9
                color: chosen ? Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.28)) : over.containsMouse ? Theme.selection
                    : Qt.tint(Theme.surface,Qt.alpha(award.trophy?Theme.blue:Theme.green,.12))
                border.width: chosen ? 2 : 1; border.color: chosen ? Theme.focusGlow : Theme.divider
                PrizeEmblem { gallery: true; id: icon; x: 2; anchors.verticalCenter: parent.verticalCenter; width: Math.min(parent.width*.35,parent.height-8); height: width; kind: tile.award.kind || "beaten" }
                Column {
                    x: icon.width+5; width: parent.width-x-7; anchors.verticalCenter: parent.verticalCenter; spacing: root.compact?3:6
                    Label { width: parent.width; text: tile.award.title || ""; font.pixelSize: root.compact?12:14; font.bold: true; wrapMode: Text.Wrap; maximumLineCount: 2 }
                    Label { width: parent.width; color: Theme.muted; font.pixelSize: 11; text: root.panel.summary(tile.award) }
                    Label { width: parent.width; color: Theme.accent; font.pixelSize: 11; text: tile.award.on_shelf?"★  On shelf":"Collected" }
                }
                MouseArea { id: over; anchors.fill: parent; hoverEnabled: true; onClicked: root.choose(tile.index) }
                Accessible.role: Accessible.ListItem; Accessible.selected: chosen; Accessible.name: award.title || ""
                Accessible.onPressAction: root.choose(index)
            }
            Label {
                anchors.centerIn: parent; width: parent.width-28; visible: !grid.count; color: Theme.muted
                horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap
                text: root.status || (root.filter || root.view.next_before ? "No matching rewards on this page." : "Your first level rewards and verified trophies will appear here.")
            }
        }
        Row {
            id: footer; anchors.bottom: parent.bottom; width: parent.width; spacing: 5
            Command { id: refresh; number: 0; width: 90; text: root.view.connected?"Refresh":"Sign in"; enabled: !root.view.busy }
            Command { id: closet; number: 4; width: 95; text: "Wardrobe" }
            Item { width: footer.width-350; height: 32 }
            Command { id: earlier; number: 3; width: 150; text: "Earlier rewards ↓"; enabled: !!root.view.next_before && root.view.connected && !root.view.busy }
        }
    }
    Rectangle {
        id: inspector
        x: collection.width+16; width: parent.width-x; height: parent.height; radius: 12
        color: Qt.tint(Theme.surface,Qt.alpha(Theme.yellow,.12)); border.color: Qt.alpha(Theme.yellow,.55)
        Basic.ScrollView {
            id: info; anchors.fill: parent; anchors.margins: root.compact?9:15; clip: true
            contentWidth: availableWidth; contentHeight: detail.height
            property string identity: String(root.selected.id || root.shelfGame)
            onIdentityChanged: contentItem.contentY=0
            Column {
                id: detail; width: info.availableWidth-5; spacing: root.compact?6:10
                Command {
                    id: celebrate; number: 1; width: parent.width; visible: root.view.pending>0
                    text: "✦  Celebrate  ·  "+(root.view.pending||0); enabled: !root.view.busy
                }
                Rectangle {
                    width: parent.width; height: root.compact?86:Math.min(181,root.height*.3); radius: 10
                    color: "transparent"
                    Repeater {
                        model: root.selected.id || root.external ? 12 : 0
                        Rectangle {
                            required property int index
                            width: index%2?5:9; height: width; rotation: 45; radius: 1
                            color: index%2?Theme.rim:Theme.yellow
                            x: parent.width/2-width/2+Math.cos(index*Math.PI/6)*Math.min(parent.height*.69,parent.width*.43)
                            y: parent.height/2-height/2+Math.sin(index*Math.PI/6)*parent.height*.47
                        }
                    }
                    PrizeEmblem { gallery: true; anchors.centerIn: parent; width: parent.height; height: width; visible: !!root.selected.id || !!root.external; kind: root.selected.kind || (root.selected.hardcore?"hardcore":root.selected.completed?"completed":"beaten") }
                    MenuGlyph { anchors.centerIn: parent; width: 55; height: width; visible: !root.selected.id && !root.external; glyph: "trophy"; ink: Qt.alpha(Theme.accent,.45) }
                }
                Label {
                    width: parent.width; text: root.selected.title || "Your collection"; wrapMode: Text.Wrap
                    horizontalAlignment: Text.AlignHCenter; font.family: Theme.displayFamily; font.pixelSize: root.compact?18:23
                }
                Label { width: parent.width; visible: !!text; text: root.external ? "Displayed trophy" : root.panel.summary(root.selected); color: Theme.muted; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap }
                Repeater {
                    model: root.selected.grants || []
                    delegate: Label {
                        required property var modelData
                        width: detail.width; wrapMode: Text.Wrap; font.pixelSize: 12
                        text: root.panel.label(modelData.kind)+"   ·   "+root.date(modelData.earned_at)
                    }
                }
                Command {
                    id: place; number: 2; width: parent.width; visible: !!root.external || !!root.selected.trophy
                    objectName: "prize-shelf-toggle"; text: root.displayed ? "Remove from shelf" : "Place on shelf"; enabled: root.canDisplay
                }
                Label { width: parent.width; visible: !!text; text: root.status; wrapMode: Text.Wrap; color: Theme.muted; font.pixelSize: 12 }
                Rectangle { visible: milestones.count>0; width: parent.width; height: 1; color: Theme.divider }
                Label { visible: milestones.count>0; text: "Upcoming level rewards"; font.bold: true; color: Theme.accent }
                Repeater {
                    id: milestones; model: root.view.upcoming || []
                    delegate: Item {
                        id: upcoming
                        required property var modelData
                        width: detail.width; height: Math.max(23,rewardName.implicitHeight)
                        Rectangle {
                            width: 54; height: 23; radius: 9; color: Theme.selection
                            Label { anchors.centerIn: parent; text: "Lv "+upcoming.modelData.level; font.family: Theme.brandFamily }
                        }
                        Label {
                            id: rewardName; x: 64; width: parent.width-x; anchors.verticalCenter: parent.verticalCenter
                            wrapMode: Text.Wrap; font.pixelSize: 13; color: Theme.muted
                            text: (upcoming.modelData.workshop?"Fabrication supplies":"Clothing")+(upcoming.modelData.slot?" + look slot":"")
                        }
                    }
                }
            }
        }
    }
}
