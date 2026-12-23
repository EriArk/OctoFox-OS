import QtQuick

Item {
    id: root
    required property var shell
    property bool showcaseOnly: false
    readonly property var flow: shell.dashboard
    readonly property bool generic: flow.genericLayout
    readonly property bool active: visible && shell.primaryId === "home" && Qt.application.state === Qt.ApplicationActive
        && shell.unobstructed && !shell.quickAppsOpen && !shell.drawerOpen && !shell.keyboard.open
    readonly property real unit: 1
    readonly property real gap: 16 * unit
    readonly property real split: showcaseOnly ? -8 : width * .33
    readonly property real gameCardLeft: showcase.x
    readonly property real usableHeight: height - (shell.chooseAdventureAvailable ? Theme.adventureCutoutHeight : 0) - 10
    function hints(h) {
        if (!visible) return null
        if(flow.focus==="ship")return [h("A","Enter ship"),h("B","Back")]
        if(flow.widgetPicking)return [h("A","Select widget"),h("B","Cancel")]
        if(flow.focus==="widget" && flow.companion.interacting)return [h("A","Use"),h("Select","Change widget"),h("B","Back")]
        if(flow.focus==="widget")return [h("A",flow.widget.id?"Open":"Choose widget"),h("Select","Change widget"),h("B","Play focus")]
        return flow.focus === "play" ? [h("A",shell.liveGame.id ? "Return" : shell.homeGame.id ? shell.home.actionHint : "Choose a game"),h("Select","Game actions"),h("B","Back")] : [h("A","Open"),h("B","Play focus")]
    }

    // One quiet social area, with individual controls rather than a wall of tiles.
    Item {
        visible: !root.showcaseOnly
        id: activity
        x: root.gap; y: 12 * root.unit
        width: root.split - 2 * root.gap
        height: root.usableHeight - y
        Item {
            id: lobbyCard; objectName: "home-lobby-card"; width: parent.width; height: visible ? 54 : 0
            visible: true
            Rectangle { x: 1; y: 3; width: parent.width-2; height: parent.height-4; radius: 10; color: Theme.chassisDark; opacity: .16 }
            Rectangle { anchors.fill: parent; anchors.bottomMargin: 3; radius: 10; color: Qt.tint(Theme.paper,Theme.surfaceColor("#297eb9ad")); border.color: root.active && root.flow.focus==="lobbies"?Theme.focus:Theme.rim; border.width: root.active && root.flow.focus==="lobbies"?2:1 }
            MenuGlyph { x: 9; anchors.verticalCenter: parent.verticalCenter; width: 25; height: 25; glyph: "game-controller" }
            Text { x: 43; y: 7; width: parent.width-66; text: root.shell.social.homeLobby.title || (root.shell.social.account.state==="connected" ? "Create lobby" : "Play together"); font.family: Theme.displayFamily; font.pixelSize: 16; color: Theme.ink; elide: Text.ElideRight; textFormat: Text.PlainText }
            Text { x: 43; y: 30; width: parent.width-66; text: root.shell.social.homeLobby.id ? "My Lobbies · "+root.shell.social.homeLobby.count : root.shell.social.account.state==="connected" ? "Get together and play" : "Local network or Fluxer sign-in"; font.pixelSize: 11; color: Theme.muted }
            Text { anchors.right: parent.right; anchors.rightMargin: 8; anchors.verticalCenter: parent.verticalCenter; text: "›"; color: Theme.ink; font.pixelSize: 23 }
            MouseArea { anchors.fill: parent; onClicked: root.shell.activateDashboard("lobbies") }
        }
        ListView {
            id: chatRow; objectName: "home-people"
            y: lobbyCard.height + 6 * root.unit; width: parent.width; height: 80 * root.unit
            orientation: ListView.Horizontal; clip: true; spacing: 8 * root.unit
            model: root.flow.people
            currentIndex: { for(let i=0;i<model.length;i++)if(model[i].key===root.flow.focus)return i;return -1 }
            onCurrentIndexChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain)
            delegate: Item {
                    required property var modelData
                    required property int index
                    objectName: "home-person-"+index
                    width: (chatRow.width-3*chatRow.spacing)/4; height: chatRow.height
                    readonly property real diameter: Math.min(46,width-4)
                    Rectangle { x: (parent.width-width)/2; y: 3; width: parent.diameter; height: width; radius: width / 2; color: Theme.surfaceColor("#88998d") }
                    Rectangle {
                        x: (parent.width-width)/2; width: parent.diameter; height: width; radius: width / 2
                        color: [Theme.blue,Theme.pink,Theme.green,Theme.yellow][index%4]
                        border.color: root.active && root.flow.focus === modelData.key ? Theme.focus : Theme.surfaceColor("#f8fff1")
                        border.width: root.active && root.flow.focus === modelData.key ? 3 : 2
                        Image { id: avatar; anchors.fill: parent; anchors.margins: 5; source: modelData.avatar || ""; asynchronous: true; sourceSize: Qt.size(96,96); fillMode: Image.PreserveAspectFit; visible: status === Image.Ready }
                        Text { anchors.centerIn: parent; visible: avatar.status !== Image.Ready; text: (modelData.name || "?").substring(0,1); color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 25 * root.unit }
                        Rectangle { anchors.right: parent.right; anchors.top: parent.top; width: 11 * root.unit; height: width; radius: width / 2; color: Theme.yellow; border.width: 2; border.color: Theme.paper; visible: modelData.unread > 0 }
                    }
                    Text { objectName: "home-person-name"; y: parent.diameter+7; width: parent.width; text: modelData.name || "?"; color: Theme.ink; font.pixelSize: 12; horizontalAlignment: Text.AlignHCenter; elide: Text.ElideRight; maximumLineCount: 1 }
                    MouseArea { anchors.fill: parent; onClicked: root.shell.activateDashboard(modelData.key) }
                    Accessible.role: Accessible.Button; Accessible.name: modelData.name
                    Accessible.onPressAction: root.shell.activateDashboard(modelData.key)
            }
        }
        Item {
            id: emptySocial
            readonly property bool compact: height < 100
            visible: root.flow.people.length === 0
            x: 3*root.unit; y: lobbyCard.height+16*root.unit; width: parent.width; height: chatRow.height-10
            Rectangle {
                visible: !emptySocial.compact
                x: 3; y: 9*root.unit; width: 67*root.unit; height: 55*root.unit; radius: 17*root.unit
                color: Theme.surfaceColor("#b484a5"); rotation: -10; border.color: Theme.surfaceColor("#edd3d9"); border.width: 2
            }
            Rectangle {
                visible: !emptySocial.compact
                x: 17*root.unit; y: 2*root.unit; width: 65*root.unit; height: 55*root.unit; radius: 17*root.unit
                color: Theme.blue; rotation: 7; border.color: Theme.surfaceColor("#e8faff"); border.width: 2
                Image { anchors.centerIn: parent; width: 36*root.unit; height: width; source: "qrc:/social-icons/users.svg" }
            }
            Column {
                x: emptySocial.compact ? 0 : 98*root.unit; y: emptySocial.compact ? 0 : 8*root.unit; width: parent.width-x; spacing: 5*root.unit
                Text { width: parent.width; text: "Better together"; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: emptySocial.compact ? 16 : 19; wrapMode: Text.WordWrap; maximumLineCount: emptySocial.compact ? 1 : 2; elide: Text.ElideRight }
                Text { width: parent.width; visible: emptySocial.height>48; text: "Friends, messages and invitations"; color: Theme.muted; font.pixelSize: emptySocial.compact ? 11 : 13; wrapMode: Text.WordWrap; maximumLineCount: 2; elide: Text.ElideRight }
            }
        }
        HomeWidgetSlot {
            presentationActive: root.active
            shell: root.shell; selected: root.active && root.flow.focus==="widget"
            y: chatRow.y+chatRow.height+12; width: parent.width
            height: Math.min(208,Math.max(0,parent.height-y))
        }
    }
    Item {
        id: awards
        objectName: "home-awards"
        readonly property bool compact: !root.generic || showcase.height < 330
        parent: showcase
        x: 20
        y: root.generic ? parent.height-height-13 : showcase.footerTop
        width: root.generic ? parent.width-play.width-60 : (play.x-44)*.52
        height: root.generic ? (compact ? 128 : 148) : showcase.footerHeight
        Text { y: 6; width: parent.width; elide: Text.ElideRight; text: "Recent achievements"; color: Theme.textColor("#fff4ce"); font.family: Theme.displayFamily; font.pixelSize: root.generic ? 19 : 14 }
        ListView {
            id: trophies; objectName: "home-achievements"
            y: root.generic ? (awards.compact ? 29 : 34) : 26; width: parent.width; height: root.generic ? (awards.compact ? 84 : 103) : 48
            orientation: ListView.Horizontal; clip: true; spacing: root.generic ? 6 : 10; model: root.flow.achievements
            currentIndex: { for(let i=0;i<model.length;i++)if(model[i].key===root.flow.focus)return i;return -1 }
            onCurrentIndexChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain)
            delegate: Item {
                required property var modelData
                required property int index
                objectName: "home-award-"+index
                width: root.generic ? (trophies.width-4*trophies.spacing)/5 : 40; height: trophies.height
                Rectangle {
                    id: medallion
                    x: root.generic ? (parent.width-width)/2 : 2; y: 5; width: root.generic ? Math.min(parent.width-6,awards.compact ? 46 : 58) : 34; height: width; radius: width/2
                    color: Theme.surfaceColor("#234b46"); border.color: Theme.surfaceColor("#769f87"); border.width: 2
                    Rectangle {
                        anchors.fill: parent; anchors.margins: 4; radius: width/2
                        gradient: Gradient { GradientStop { position: 0; color: Theme.surfaceColor("#ffe1a0") } GradientStop { position: 1; color: Theme.surfaceColor("#ae773f") } }
                        border.color: Theme.surfaceColor("#f3cf85"); border.width: 2
                        Image {
                            id: badge; anchors.fill: parent; anchors.margins: 7
                            source: root.visible ? modelData.icon || "" : ""
                            asynchronous: true; cache: true; sourceSize: Qt.size(96,96); fillMode: Image.PreserveAspectFit
                        }
                        Text { anchors.centerIn: parent; visible: badge.status !== Image.Ready; text: "★"; font.pixelSize: 26*root.unit; color: Theme.textColor("#80542e") }
                    }
                    Rectangle { anchors.fill: parent; anchors.margins: -2; radius: width/2; color: "transparent"; border.color: Theme.focus; border.width: 3; visible: root.active && root.flow.focus===modelData.key }
                }
                Text {
                    objectName: "home-achievement-caption"
                    visible: root.generic; y: medallion.y+medallion.height+6; width: parent.width
                    text: modelData.name; color: Theme.textColor("#fff4ce"); font.pixelSize: 11
                    horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap
                    maximumLineCount: 2; elide: Text.ElideRight
                }
                MouseArea { anchors.fill: parent; onClicked: root.shell.activateDashboard(modelData.key) }
                Accessible.role: Accessible.Button; Accessible.name: modelData.name + ", " + modelData.game
                Accessible.onPressAction: root.shell.activateDashboard(modelData.key)
            }
            Row {
                visible: !trophies.count; spacing: root.generic ? trophies.spacing : 8; y: 5
                Repeater {
                    model: root.generic ? 5 : 3
                    Item {
                        width: root.generic ? (trophies.width-4*trophies.spacing)/5 : 40; height: root.generic ? 80 : 40
                        Rectangle {
                            anchors.horizontalCenter: parent.horizontalCenter
                            width: root.generic ? Math.min(parent.width-6,awards.compact ? 46 : 58) : 34
                            height: width; radius: width/2; color: Theme.surfaceColor("#80244844"); border.color: Theme.surfaceColor("#9eae89"); border.width: 2
                            Rectangle { anchors.fill: parent; anchors.margins: 5; radius: width/2; color: "transparent"; border.color: Theme.surfaceColor("#7d916f") }
                            Text { anchors.centerIn: parent; text: "☆"; color: Theme.textColor("#b9c6a2"); font.pixelSize: 29*root.unit }
                        }
                    }
                }
            }
        }
        Text {
            visible: !root.generic || trophies.count === 0
            y: parent.height-18; width: parent.width
            text: {
                const rows = root.flow.achievements
                let chosen = rows.length ? rows[0] : null
                for (let i=0; i<rows.length; ++i) if(rows[i].key===root.flow.focus) chosen=rows[i]
                return chosen ? chosen.name + (chosen.offline ? " · Offline" : "") : "Your first achievements await"
            }
            color: Theme.textColor("#e1ebd4"); font.pixelSize: root.generic ? 12 : 11; elide: Text.ElideRight
        }
    }
    // A softly raised card: diffuse contact shadows, a darker lower edge,
    // and a lit top rim. Text and adapter presentation keep their own geometry.
    Repeater {
        model: 5
        Rectangle {
            required property int index
            x: showcase.x-6+index; y: showcase.y+5+index
            width: showcase.width+12-index*2; height: showcase.height+5-index
            radius: showcase.radius+6-index
            color: [Theme.surfaceColor("#04142220"),Theme.surfaceColor("#07142220"),Theme.surfaceColor("#0b142220"),Theme.surfaceColor("#10142220"),Theme.surfaceColor("#17142220")][index]
        }
    }
    Rectangle { x: showcase.x; y: showcase.y+5; width: showcase.width; height: showcase.height; radius: showcase.radius; color: Theme.chassisFoot; border.color: Theme.edgeShadow; border.width: 1 }
    // The adapter owns the showcase; the shell keeps a single compact launch control.
    Rectangle {
        id: showcase; objectName: "home-game-card"
        readonly property real footerHeight: 92
        readonly property real footerTop: height-footerHeight-16
        x: root.split + 8; y: 11 * root.unit
        width: parent.width-x-(root.showcaseOnly ? 0 : 19*root.unit); height: parent.height-y-(root.showcaseOnly ? 5 : 19*root.unit)
        radius: 18 * root.unit; border.color: Theme.edgeLight; border.width: 1
        gradient: Gradient { GradientStop { position: 0; color: Qt.lighter(Theme.rim,1.16) } GradientStop { position: .14; color: Theme.chassisTop } GradientStop { position: 1; color: Theme.chassisDark } }
        HomeCardBackdrop {
            objectName: "home-card-illustration"
            anchors.fill: parent; anchors.margins: 4
        }
        Rectangle { anchors.fill: parent; anchors.margins: 4; radius: parent.radius-4; color: "transparent"; border.color: Theme.edgeLight; opacity: .38 }
        Item {
            objectName: "home-description"
            x: root.generic ? 14 : 20; y: 14
            width: root.generic ? parent.width*.54-24 : parent.width-40
            height: root.generic ? Math.max(0,metadata.y-y-8) : Math.max(0,showcase.footerTop-y-12)
            clip: true; enabled: root.generic
            ExperienceHost { anchors.fill: parent; shell: root.shell; showcase: true }
        }
        HomeMetadataChips {
            id: metadata
            objectName: "home-metadata"
            visible: root.generic && !!root.shell.homeGame.id
            x: 20; y: awards.y-height-12; width: parent.width*.54-28
            compact: awards.compact
            game: root.shell.homeGame
        }
        Rectangle { visible: root.generic; x: 20; y: awards.y; width: parent.width-play.width-50; height: 1; color: Theme.surfaceColor("#70c6d6b6") }
        Rectangle { visible: !root.generic; x: 20; y: showcase.footerTop-6; width: parent.width-40; height: 1; color: "#40bfd6bf" }
        AdventureButton {
            id: play
            anchors { right: parent.right; bottom: parent.bottom; rightMargin: 16*root.unit; bottomMargin: root.generic ? 29*root.unit : 16 }
            width: root.generic ? (awards.compact ? 116 : 132) : showcase.footerHeight; height: width
            showGlyph: !root.generic
            shell: root.shell; selected: root.active && root.flow.focus === "play"
        }
        HomeScreensCollage {
            objectName: "home-screens"
            x: root.generic ? parent.width*.55 : awards.x+awards.width+12
            y: root.generic ? 18 : showcase.footerTop
            width: root.generic ? parent.width*.45-22 : play.x-x-12
            height: root.generic ? awards.y-36 : showcase.footerHeight
            balanced: true
            source: {
                if (!root.visible) return ""
                const home = root.shell.home
                return home.exitPreviewLabel ? home.exitPreview : ""
            }
            selected: root.active && root.flow.focus === "screens"
            onActivated: root.shell.activateDashboard("screens")
        }
    }
}
