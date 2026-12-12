import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var gallery
    readonly property var hall: gallery.hall
    readonly property var summary: hall.gallery
    readonly property var detail: hall.detail
    readonly property var allGames: hall.gameRows
    readonly property bool compact: width<950
    readonly property bool inspector: width>=910
    readonly property bool browsing: gallery.active && !gallery.detailOpen && !hall.galleryMenuOpen
    readonly property int columns: Math.max(3,Math.floor(grid.width/112))
    property string platform: ""
    property bool inList: false
    readonly property var platforms: {
        const result=[{id:"",label:"All platforms"}]
        for(const row of allGames)
            if(row.platform && !result.some(p=>p.id===row.platform))result.push({id:row.platform,label:row.platform})
        return result
    }
    readonly property var games: {
        const term=query.text.trim().toLocaleLowerCase()
        return allGames.filter(game=>(!platform || platform===game.platform) && game.title.toLocaleLowerCase().includes(term))
    }
    readonly property int gameIndex: games.findIndex(g=>g.id===hall.selectedGame)
    readonly property bool viewing: gameIndex>=0 && hall.route!=="sets"
    function reconcile() {
        if(!visible || !browsing || !games.length)return
        if(hall.route==="sets" || gameIndex<0)hall.browseGame(games[Math.max(0,gameIndex)].id)
    }
    onGamesChanged: Qt.callLater(reconcile)
    onPlatformsChanged: if(platform && !platforms.some(p=>p.id===platform))platform=""
    onBrowsingChanged: if(browsing)Qt.callLater(reconcile)
    Component.onCompleted: Qt.callLater(reconcile)
    function chooseGame(i) {
        if(i>=0 && i<games.length)hall.browseGame(games[i].id)
    }
    function progress(row) {
        if(!row.total)return row.status||"Progress unavailable"
        return row.complete?row.earned+" / "+row.total+" earned":row.earned+" earned  ·  "+row.unknown+" unknown"
    }
    Shortcut {
        sequence:"Ctrl+F"; enabled: root.browsing && root.visible
        onActivated: { query.forceActiveFocus();query.selectAll() }
    }
    Connections {
        target: root.gallery.shell
        enabled: root.visible && root.browsing
        function onJournalNavigate(command) {
            if(!root.games.length) {
                if(command==="open" && !root.allGames.length)root.hall.openAchievementAccount()
                return
            }
            if(root.inList) {
                if(command==="open" || command==="right"){root.inList=false;return}
                if(command!=="left")root.chooseGame(root.gameIndex+(command==="up"?-1:1))
                return
            }
            const i=root.hall.rowIndex
            if(command==="left" && i%root.columns===0){root.inList=true;return}
            if(command==="open") {
                if(grid.count)root.gallery.shell.activate(i,"list")
                else root.hall.openGalleryMenu()
                return
            }
            const step=command==="up"?-root.columns:command==="down"?root.columns:command==="left"?-1:1
            if(grid.count)root.hall.focusAchievement(Math.max(0,Math.min(grid.count-1,i+step)))
        }
    }
    component Badge: Rectangle {
        id: badge
        required property var record
        readonly property bool earned: record.earnedState==="earned"
        readonly property bool locked: record.earnedState==="locked"
        readonly property color metal: earned ? Theme.yellow : locked ? Theme.rim : (Theme.dark?"#49405c":"#c5b1d6")
        radius: width*.24; border.width: 1; border.color: Qt.darker(metal,1.3)
        gradient: Gradient {
            GradientStop { position:0; color:Qt.lighter(badge.metal,1.29) }
            GradientStop { position:.43; color:badge.metal }
            GradientStop { position:1; color:Qt.darker(badge.metal,1.25) }
        }
        Rectangle {
            anchors.fill:parent; anchors.margins:3; radius:parent.radius-2
            border.color:"#91ffffff"; color: "transparent"
        }
        Rectangle {
            anchors.fill:parent; anchors.margins:6; radius:parent.radius-5
            color: badge.earned?"#244842":Qt.darker(badge.metal,1.65)
            border.color:Qt.darker(badge.metal,1.35)
            Rectangle {
                anchors.fill:parent; anchors.margins:4; radius:width/2; color:"transparent"; border.color:Qt.alpha(badge.metal,.6)
                visible: art.status!==Image.Ready
            }
        }
        Image {
            id: art; anchors.fill: parent; anchors.margins: 6
            source: badge.visible?badge.record.icon||"":""; asynchronous: true
            sourceSize: Qt.size(160,160); fillMode: Image.PreserveAspectFit
        }
        Text {
            anchors.centerIn: parent; visible: art.status!==Image.Ready
            text: badge.earned?"★":badge.locked?"◇":"?"; font.pixelSize: badge.width*.5
            color: badge.earned?"#ffdc7d":Theme.accentInk
        }
        Rectangle {
            anchors.bottom: parent.bottom; anchors.right: parent.right
            width: 19; height: 19; radius: 10; color: badge.earned?Theme.green:Theme.paper; border.color: Theme.divider
            Text {
                anchors.centerIn: parent; color: Theme.ink; font.pixelSize: 12
                text: badge.earned?(badge.record.mode==="Hardcore"?"H":"✓"):badge.locked?"–":"?"
            }
        }
    }
    Item {
        id: gamesPanel; width: Math.min(274,root.width*.245); height: parent.height; enabled: root.browsing
        Basic.TextField {
            id: query; objectName: "ra-search"; width: parent.width; height: 35
            selectByMouse: true; maximumLength: 100; leftPadding: 32; rightPadding: 30
            placeholderText: "Search games"; placeholderTextColor: Theme.muted; color: Theme.ink; font.pixelSize: 14
            background: Rectangle { color: Theme.surface; radius: 8; border.color: query.activeFocus?Theme.rim:Theme.divider }
            MenuGlyph { x: 8; y: 9; width: 17; height: 17; glyph:"search"; ink: Theme.muted }
            Text {
                visible: !!query.text; anchors.right: parent.right; anchors.rightMargin: 9; y: 4
                text:"×"; color: Theme.ink; font.pixelSize: 20
                MouseArea { anchors.fill: parent; anchors.margins: -5; onClicked: query.clear() }
            }
            Keys.onReturnPressed: root.forceActiveFocus()
            Keys.onEscapePressed: { clear(); root.forceActiveFocus() }
        }
        JournalFilter {
            y: 43; width: parent.width; model: root.platforms; selectedId: root.platform
            onActivated: index=>root.platform=root.platforms[index].id
        }
        ListView {
            id: list; y: 88; width: parent.width; height: parent.height-y-81; clip: true; spacing: 5
            model: root.games; currentIndex: root.gameIndex; highlightMoveDuration: 0
            boundsBehavior: Flickable.StopAtBounds
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
            delegate: Rectangle {
                id: game; required property int index; required property var modelData
                width: list.width-6; height: 85; radius: 10
                color: ListView.isCurrentItem?Theme.selection:hit.containsMouse?Qt.alpha(Theme.rim,.08):Theme.surface
                border.color: ListView.isCurrentItem?(root.inList?Theme.focusGlow:Theme.rim):Theme.divider
                Rectangle {
                    x: 8; y: 10; width: root.compact?38:48; height: 65; radius: 5; color: Qt.alpha(Theme.rim,.13)
                    Image { id: cover; anchors.fill: parent; source: game.modelData.cover||""; sourceSize: Qt.size(120,160); asynchronous: true; fillMode: Image.PreserveAspectFit }
                    MenuGlyph { visible: cover.status!==Image.Ready; anchors.centerIn: parent; glyph:"game-controller"; width: 28; height: 28; ink: Theme.muted }
                }
                Column {
                    x: root.compact?52:66; y: 10; width: parent.width-x-8; spacing: 4
                    Text { text: game.modelData.title; textFormat: Text.PlainText; width: parent.width; font.bold: true; font.pixelSize: 14; minimumPixelSize: 11; fontSizeMode: Text.HorizontalFit; color: Theme.ink; elide: Text.ElideRight }
                    Text { text: game.modelData.platform||""; textFormat: Text.PlainText; width: parent.width; font.pixelSize: 12; color: Theme.muted; elide: Text.ElideRight }
                    Text { text: root.progress(game.modelData); width: parent.width; font.pixelSize: 12; minimumPixelSize: 10; fontSizeMode: Text.HorizontalFit; color: Theme.muted; elide: Text.ElideRight }
                }
                MouseArea { id:hit; anchors.fill:parent; hoverEnabled:true; onClicked: { root.forceActiveFocus();root.inList=false;root.chooseGame(game.index) } }
            }
        }
        JournalTool { width:parent.width; y:parent.height-74; text:"RA account"; tint:Theme.green; onClicked:root.hall.openAchievementAccount() }
        JournalTool { width:parent.width; y:parent.height-34; text:"Account history"; onClicked:root.hall.openHistory() }
    }
    Rectangle { x: gamesPanel.width+12; width:1; height: parent.height; color: Theme.divider }
    Item {
        id: collection; x: gamesPanel.width+26; width: parent.width-x-(root.inspector?info.width+16:0)
        height: parent.height; enabled:root.browsing
        HomeCardBackdrop { width: parent.width; height: 83 }
        Text {
            x: 16; y: 9; width: parent.width-32; font.family:Theme.displayFamily; color:Theme.accentInk; font.pixelSize:24; textFormat:Text.PlainText
            text:root.viewing?root.summary.title:"Your collection"; elide:Text.ElideRight
        }
        Text {
            x: 16; y: 42; width: parent.width-32; elide:Text.ElideRight; color:Theme.accentInk; font.pixelSize:13
            text:root.viewing?root.progress(root.summary)+"   ·   "+root.summary.status:""
        }
        Rectangle {
            x: 16; y: 67; height: 5; width: parent.width-32; radius: 3; color: "#750e2122"; visible: root.viewing && root.summary.complete
            Rectangle { height: parent.height; radius: 3; width: parent.width*root.summary.earned/Math.max(1,root.summary.total); color: Theme.yellow }
        }
        JournalTool {
            y: 91; width: parent.width; height: 32; tint: Theme.green; visible: root.viewing
            text: root.summary.filter+"    ·    "+root.summary.sort+"    ⌄"
            onClicked:root.hall.openGalleryMenu()
        }
        GridView {
            id: grid; objectName:"desktop-badges"; y:131; width:parent.width; height:parent.height-y; clip:true
            cellWidth:width/root.columns; cellHeight:Math.max(114,Math.floor(height/Math.max(1,Math.floor(height/114)))); boundsBehavior:Flickable.StopAtBounds
            model:root.viewing?root.hall.rows:[]; currentIndex:root.hall.rowIndex; highlightMoveDuration:0
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
            delegate: Item {
                required property int index; required property var modelData
                width:grid.cellWidth; height:grid.cellHeight
                Rectangle {
                    anchors.fill: parent; anchors.margins:3; radius:10
                    color: parent.GridView.isCurrentItem?Theme.selection:pointer.containsMouse?Qt.alpha(Theme.rim,.11):"transparent"
                    border.color: parent.GridView.isCurrentItem && !root.inList?Theme.rim:"transparent"
                    Badge { y:6; anchors.horizontalCenter:parent.horizontalCenter; width:Math.min(78,parent.height-47); height:width; record:parent.parent.modelData }
                    Text {
                        x:5; y:Math.min(78,parent.height-47)+10; width:parent.width-10; color:Theme.ink; font.pixelSize:13
                        text:parent.parent.modelData.title; textFormat:Text.PlainText; wrapMode:Text.WordWrap
                        maximumLineCount:2; horizontalAlignment:Text.AlignHCenter; elide:Text.ElideRight
                    }
                    MouseArea {
                        id:pointer; anchors.fill:parent; hoverEnabled:true
                        onClicked: {
                            root.forceActiveFocus();root.inList=false
                            if(root.inspector)root.hall.focusAchievement(parent.parent.index)
                            else root.gallery.shell.activate(parent.parent.index,"list")
                        }
                    }
                }
            }
        }
        Text {
            anchors.centerIn:grid; width:parent.width-30; visible:!grid.count
            color:Theme.muted; wrapMode:Text.WordWrap; font.pixelSize:15; horizontalAlignment:Text.AlignHCenter
            text:root.allGames.length && !root.games.length?"No games match these filters.":root.summary.empty
        }
    }
    Rectangle {
        id:info; visible:root.inspector; width:Math.min(300,root.width*.255); height:parent.height
        anchors.right:parent.right; radius:14; color:Qt.tint(Theme.surface,Qt.alpha(Theme.yellow,.12)); border.color:Qt.alpha(Theme.yellow,.55)
        Flickable {
            anchors.fill:parent; anchors.margins:14; clip:true; contentHeight:details.height; boundsBehavior:Flickable.StopAtBounds
            Basic.ScrollBar.vertical: Basic.ScrollBar {}
            Connections { target:root.hall; function onChanged(){if(info.visible)details.parent.contentY=0} }
            Column {
                id:details; width:parent.width-6; spacing:12; visible:!!grid.count
                Item {
                    width:parent.width; height:144
                    Repeater {
                        model: 12
                        Rectangle {
                            required property int index
                            width:index%2?6:10; height:width; radius:2; rotation:45
                            color:index%2?Theme.rim:Theme.yellow
                            x: parent.width/2-width/2+Math.cos(index*Math.PI/6)*87
                            y: 72-height/2+Math.sin(index*Math.PI/6)*65
                        }
                    }
                    Badge { anchors.centerIn:parent; width:100; height:100; record:root.detail }
                }
                Text {
                    width:parent.width; text:root.detail.title||""; textFormat:Text.PlainText; wrapMode:Text.Wrap
                    horizontalAlignment:Text.AlignHCenter; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:22
                }
                Text {
                    width:parent.width; horizontalAlignment:Text.AlignHCenter; color:Theme.muted; font.pixelSize:14; wrapMode:Text.Wrap
                    text: (root.detail.earnedState==="earned"?"Earned":root.detail.earnedState==="locked"?"Locked":"Unknown")
                        +(root.detail.mode?"  ·  "+root.detail.mode:"")+(root.detail.points>=0?"  ·  "+root.detail.points+" pts":"")
                }
                Text {
                    width:parent.width; text:root.detail.earnedDate||""; visible:!!text; horizontalAlignment:Text.AlignHCenter
                    color:Theme.muted; font.pixelSize:13
                }
                Rectangle { width:parent.width; height:1; color:Theme.divider }
                Text { width:parent.width; text:root.detail.description||""; textFormat:Text.PlainText; wrapMode:Text.Wrap; font.pixelSize:15; color:Theme.ink }
                Image {
                    id:moment; width:parent.width; height:width*.56; visible:!!source.toString()
                    source:root.detail.moment||""; asynchronous:true; fillMode:Image.PreserveAspectFit
                }
                JournalTool {
                    visible:!!root.detail.capture && moment.status===Image.Ready; width:parent.width; text:"View moment"
                    enabled:root.browsing; onClicked:root.hall.openMoment()
                }
                Text {
                    width:parent.width; visible:!root.detail.moment || moment.status===Image.Error
                    text:root.detail.expired?"Photo left the recent buffer":moment.status===Image.Error?"Picture unavailable":"No captured moment"
                    color:Theme.muted; font.pixelSize:13; wrapMode:Text.WordWrap
                }
            }
        }
        Text { visible:!grid.count; anchors.centerIn:parent; text:"No achievement selected"; color:Theme.muted; font.pixelSize:13 }
    }
}
