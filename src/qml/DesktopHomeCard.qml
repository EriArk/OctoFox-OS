import QtQuick

Rectangle {
    id: card
    required property var shell
    required property string kind
    required property string title
    function gameAt(source,x,y) {
        if (!shelf) return ""
        const p = covers.mapFromItem(source,x,y)
        return covers.childAt(p.x,p.y)?.modelData?.id || ""
    }
    readonly property bool shelf: kind === "library"
    readonly property bool ship: kind === "ship"
    readonly property bool social: kind === "friends" || kind === "lobby"
    readonly property var people: shell.dashboard.people
    radius: 14
    color: kind === "lobby" ? Qt.tint(Theme.surface,Qt.alpha(Theme.green,.3)) : Theme.surface
    border.color: Theme.divider
    clip: true

    Image {
        anchors.fill: parent; visible: card.ship
        source: card.ship ? "qrc:/home-backdrops/ship-cabin.jpg" : ""
        fillMode: Image.PreserveAspectCrop; asynchronous:true
    }
    Rectangle {
        anchors.fill: parent; visible: card.ship
        gradient: Gradient { GradientStop { position: .35; color:"transparent" } GradientStop { position: 1; color:"#dc102f30" } }
    }
    MenuGlyph {
        x:16; y:14; width:28; height:28; visible:card.social
        glyph: card.kind==="lobby" ? "game-controller" : "group"
    }
    Text {
        id: heading
        x:16; y: card.ship ? parent.height-height-18 : card.social ? Math.max(40,parent.height*.45) : 13
        width:parent.width-32; text:card.title; elide:Text.ElideRight
        font.family:Theme.displayFamily; font.pixelSize:card.ship || card.shelf ? 23 : 19
        color:card.ship ? "#fffdf4" : Theme.ink
    }
    Text {
        x:16; y:heading.y+heading.height+2; width:parent.width-32; visible:card.social
        text:card.kind==="friends" ? (card.people.map(p=>p.name).slice(0,3).join(" · ") || "Open friends")
             : (card.shell.social.homeLobby.title || "Open lobby")
        elide:Text.ElideRight; color:Theme.muted; font.pixelSize:14
    }
    Row {
        anchors.right:parent.right; anchors.rightMargin:14; anchors.verticalCenter:parent.verticalCenter; spacing:8
        visible:card.kind==="friends"
        Repeater {
            model:card.kind==="friends" ? card.people.slice(0,3) : []
            Rectangle { required property var modelData; required property int index; width:44; height:width; radius:width/2
                color:[Theme.blue,Theme.pink,Theme.green][index]; border.color:Theme.paper; border.width:2
                Text { anchors.centerIn:parent; text:(modelData.name || "?").charAt(0); color:Theme.ink; font.pixelSize:18 }
            }
        }
    }
    Item {
        id:strip
        x:14; y:heading.y+heading.height+10; width:parent.width-2*x; height:Math.max(0,parent.height-y-12)
        visible:card.shelf
        readonly property int slots:Math.max(1,Math.min(5,Math.floor((width+9)/210)))
        property var library: []
        function reload() {
            if (card.shelf) library=card.shell.dashboard.gameShortcuts()
        }
        Component.onCompleted:Qt.callLater(reload)
        Connections { target:card.shell.multiverse; function onLibraryChanged(){Qt.callLater(strip.reload)} }
        Connections { target:card.shell.crates; function onCatalogueChanged(){Qt.callLater(strip.reload)} }
        readonly property var games: {
            if (!card.shelf) return []
            const library=strip.library
            const games=library.map(row=>{
                const id=row.id.slice(5), project=card.shell.crates.gameProject(id)
                return {id:id,title:project.title || row.title,art:row.art || project.hero || ""}
            })
            const illustrated=games.filter(g=>g.art)
            if (illustrated.length<=strip.slots)
                return illustrated.concat(games.filter(g=>!g.art)).slice(0,strip.slots)
            // Spread the available places across the illustrated catalogue.
            return Array.from({length:strip.slots},(_,i)=>illustrated[Math.floor(i*illustrated.length/strip.slots)])
        }
        Text { anchors.centerIn:parent; visible:strip.games.length===0; text:"Open your game library"; color:Theme.muted
            TapHandler {onTapped:card.shell.goToPage(1)}
        }
        Row {
            id: covers
            anchors.fill:parent; spacing:9
            Repeater {
                model:strip.games
                Item {
                    objectName:"home-game-"+modelData.id
                    required property var modelData; width:(strip.width-(strip.slots-1)*9)/strip.slots; height:strip.height
                    Rectangle {
                        width:parent.width; height:Math.max(0,parent.height-32); radius:6; color:Theme.selection; clip:true
                        Image { anchors.fill:parent; source: modelData.art || "qrc:/cover-fallbacks/neutral-0.png"; fillMode:Image.PreserveAspectCrop; asynchronous:true }
                    }
                    Text { anchors.bottom:parent.bottom; width:parent.width; height:28; verticalAlignment:Text.AlignVCenter
                        text:modelData.title; font.family:Theme.displayFamily; font.pixelSize:15; color:Theme.ink; elide:Text.ElideRight
                    }
                    TapHandler {onTapped:card.shell.launchDesktopGame(modelData.id)}
                }
            }
        }
    }
}
