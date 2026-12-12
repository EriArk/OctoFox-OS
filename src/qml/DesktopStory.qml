import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var shell
    readonly property bool albumOpen: shell.overviewFace==="screens"
    readonly property var summary: shell.story
    readonly property var history: shell.storyHistory
    readonly property var photos: shell.storyMedia
    readonly property bool compact: height<440 || width<900
    property string game: ""
    property string session: ""
    readonly property var sessions: game ? history.filter(s=>s.adventure===game) : history
    readonly property int selected: Math.max(0,sessions.findIndex(s=>s.id===session))
    readonly property var games: {
        const list=[{id:"",label:"All games"}]
        for(const s of history)
            if(!list.some(r=>r.id===s.adventure))list.push({id:s.adventure,label:s.game})
        return list
    }
    function openPhoto(id) {
        if(id && !shell.album.showCapture(id))return
        shell.showOverview("screens")
    }
    Connections {
        target: root.shell
        enabled: root.visible && !root.albumOpen
        function onJournalNavigate(command) {
            if(command==="open"){root.openPhoto("");return}
            if(command==="left" || command==="right")return
            const delta=command==="up" ? -1 : 1
            const row=root.sessions[Math.max(0,Math.min(root.sessions.length-1,root.selected+delta))]
            if(row)root.session=row.id
        }
    }
    Item {
        anchors.fill: parent; visible: !root.albumOpen; enabled: root.shell.profileContentActive
        Row {
            id: stats; width: parent.width; height: root.compact?55:76; spacing: 10
            Repeater {
                model: [
                    {label:"Recorded playtime",value:root.summary.recordedTime||"—",color:Theme.blue},
                    {label:"Games played",value:String(root.summary.gamesPlayed??0),color:Theme.green},
                    {label:"Achievements",value:root.summary.achievementCount||"—",color:Theme.yellow}
                ]
                Rectangle {
                    required property var modelData
                    required property int index
                    width: (stats.width-20)/3; height: stats.height; radius: 12
                    id: stat
                    readonly property int inset: root.compact?55:75
                    color: Qt.tint(Theme.surface,Qt.alpha(modelData.color,.38))
                    border.color: Qt.alpha(modelData.color,.8)
                    Rectangle {
                        x: 10; anchors.verticalCenter: parent.verticalCenter; width: stat.inset-20; height: width; radius: width/2
                        color: Qt.darker(stat.modelData.color,1.2)
                        Rectangle {
                            anchors.fill: parent; anchors.bottomMargin: 3; radius: width/2
                            gradient: Gradient {
                                GradientStop { position: 0; color: Qt.lighter(stat.modelData.color,1.14) }
                                GradientStop { position: 1; color: stat.modelData.color }
                            }
                            Rectangle { anchors.fill:parent; anchors.margins:3; radius:width/2; color:"transparent"; border.color:"#72ffffff" }
                            MenuGlyph {
                                anchors.centerIn:parent; width: parent.width*.57; height:width
                                glyph:["clock","game-controller","trophy"][stat.index]; ink: Theme.ink
                            }
                        }
                    }
                    Text { x: inset; y: root.compact?5:10; text: modelData.label; font.pixelSize: 13; color: Theme.muted }
                    Text {
                        x: inset; y: root.compact?21:30; width: parent.width-x-10
                        text: modelData.value; elide: Text.ElideRight
                        color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: root.compact?22:29
                    }
                    Text {
                        visible: index===2 && !root.compact; anchors.right: parent.right; anchors.rightMargin: 12
                        y: 35; width: parent.width*.47; wrapMode: Text.WordWrap; maximumLineCount: 2; elide: Text.ElideRight
                        horizontalAlignment: Text.AlignRight; font.pixelSize: 12; color: Theme.muted
                        text: root.summary.achievementNote||""
                    }
                }
            }
        }
        Item {
            id: memories; width: parent.width*.405; y: stats.height+14; height: parent.height-y
            Text {
                y: 4; width: parent.width-openAlbum.width-8; text: root.compact?"Moments":"Recent moments"
                color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: root.compact?18:22; elide: Text.ElideRight
            }
            JournalTool {
                id: openAlbum; objectName:"story-open-screens"
                anchors.right: parent.right; text: "Screens  ›"; tint:Theme.yellow; onClicked: root.openPhoto("")
            }
            Rectangle {
                y: 46; width: parent.width; height: Math.max(0,thumbnails.y-y-8); radius: 14
                color: Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.12))
                border.color: Qt.alpha(Theme.yellow,.42)
                Repeater {
                    model: Math.floor(parent.height/24)
                    Rectangle {
                        required property int index
                        x: 10; y: 16+24*index; width: parent.width-20; height: 1; color: Qt.alpha(Theme.rim,.17)
                    }
                }
            }
            HomeScreensCollage {
                id: stack
                x: parent.width*.135; y: 60; width: parent.width*.81; height: Math.max(0,thumbnails.y-y-9)
                balanced: true; frameCount: Math.max(1,Math.min(3,root.photos.length))
                source: root.photos[0]?.source||""; rearSource: root.photos[1]?.source||""; thirdSource: root.photos[2]?.source||""
                visible: !!root.photos.length
                onActivated: root.openPhoto(root.photos[0].id)
            }
            Rectangle {
                visible: !!root.photos.length; anchors.horizontalCenter: parent.horizontalCenter
                y: stack.y+stack.artOffset-6; rotation: -6; width: root.compact?56:88; height: root.compact?15:24
                color: Qt.alpha(Theme.yellow,.68); border.color:Qt.alpha(Theme.yellow,.82)
            }
            Text {
                anchors.centerIn: parent; visible: !root.photos.length; width: parent.width-28
                text: "Your captured moments will appear here."; wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter; color: Theme.muted; font.pixelSize: 15
            }
            Row {
                id: thumbnails; anchors.bottom: parent.bottom; width: parent.width
                height: root.compact?55:Math.min(96,width*.21); spacing: 8
                Repeater {
                    model: root.photos.slice(0,3)
                    Rectangle {
                        required property var modelData
                        width: (thumbnails.width-16)/3; height: thumbnails.height; radius: 7; color: Theme.selection
                        Image {
                            anchors.fill: parent; anchors.margins: 4; source: parent.modelData.source
                            fillMode: Image.PreserveAspectFit; asynchronous: true; sourceSize: Qt.size(320,200)
                        }
                        MouseArea { anchors.fill: parent; onClicked: root.openPhoto(parent.modelData.id) }
                    }
                }
            }
        }
        Item {
            x: memories.width+8; y: memories.y; width: 17; height: memories.height
            Rectangle { x: 8; height: parent.height; width:1; color:Theme.divider }
            Repeater {
                model: Math.max(0,Math.floor(parent.height/42))
                Rectangle {
                    required property int index
                    y: 17+42*index; width: 17; height: 6; radius: 3; color: Theme.rim
                    Rectangle { y:1; x:2; width:13; height:2; color:Theme.edgeLight; radius:1 }
                }
            }
        }
        Item {
            id: timeline; x: memories.width+34; y: memories.y; width: parent.width-x; height: memories.height
            Text { y: 4; text: "Timeline"; font.family: Theme.displayFamily; font.pixelSize: root.compact?18:22; color: Theme.ink }
            JournalFilter {
                objectName: "story-games"; width: Math.min(235,parent.width*.54); anchors.right: parent.right
                model: root.games; selectedId: root.game
                onActivated: index=>root.game=root.games[index].id
            }
            Text {
                y: 41; width: parent.width; font.pixelSize: 12; color: Theme.muted; elide: Text.ElideRight
                text: !root.game && root.history.length<root.summary.sessionCount
                    ? "Latest "+root.history.length+" of "+root.summary.sessionCount+" sessions"
                    : root.sessions.length+(root.sessions.length===1?" session":" sessions")+(root.history.length<root.summary.sessionCount?" in recent history":"")
            }
            ListView {
                id: feed; objectName:"story-sessions"; y: 64; width: parent.width; height: parent.height-y; clip: true
                boundsBehavior: Flickable.StopAtBounds; model: root.sessions; currentIndex: root.selected
                highlightMoveDuration: 0
                onCurrentIndexChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain)
                Basic.ScrollBar.vertical: Basic.ScrollBar {}
                delegate: Item {
                    id: row
                    required property var modelData
                    required property int index
                    readonly property bool first: !index || root.sessions[index-1]?.date!==modelData.date
                    width: feed.width-12; height: card.y+card.height+5
                    Text { visible: row.first; text: row.modelData.date||"Date unknown"; font.bold: true; font.pixelSize: 13; color: Theme.muted; y: 3 }
                    Rectangle { x: 8; y: card.y; width: 2; height: card.height+5; color: Theme.divider }
                    Rectangle {
                        x: 1; y: card.y+18; width: 16; height: 16; radius: 8
                        color: card.selected?Theme.yellow:Theme.green; border.color: Qt.darker(color,1.18)
                        Rectangle { anchors.centerIn:parent; width:6; height:6; radius:3; color:Theme.paper }
                    }
                    Rectangle {
                        id: card
                        readonly property bool selected: root.selected===row.index
                        x: 22; y: row.first?26:0; width: parent.width-x; height: root.compact?64:76; radius: 10
                        color: selected?Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.22)):mouse.containsMouse?Qt.alpha(Theme.rim,.09):Theme.surface
                        Text {
                            x: 12; y: 8; width: parent.width-duration.width-40; text: row.modelData.game
                            textFormat: Text.PlainText; elide: Text.ElideRight; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: root.compact?16:19
                        }
                        Text {
                            id: duration; anchors.right: parent.right; anchors.rightMargin: 12; y: 11
                            width: Math.min(implicitWidth,parent.width*.38); elide: Text.ElideRight
                            text: row.modelData.duration; font.pixelSize: 14; color: Theme.ink
                        }
                        Text {
                            x: 12; y: root.compact?35:42; width: parent.width-24; color: Theme.muted; font.pixelSize: 13; elide: Text.ElideRight
                            readonly property string end: row.modelData.ended||""
                            text: (row.modelData.clock||"Time unknown")+(end?" – "+(end.startsWith(row.modelData.date+" · ")?end.slice(-5):end):"")+"   ·   "+row.modelData.status
                        }
                        MouseArea { id: mouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.session=row.modelData.id }
                    }
                }
                Text { anchors.centerIn: parent; text: "No recorded sessions"; visible: !feed.count; color: Theme.muted; font.pixelSize: 14 }
            }
        }
    }
    Loader {
        anchors.fill: parent; active: root.albumOpen
        sourceComponent: DesktopScreens { shell: root.shell }
    }
}
