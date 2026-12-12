import QtQuick
import QtQuick.Controls

Item {
    id: root
    required property var shell
    readonly property var catalogue: shell.bazaar
    readonly property bool takesFocus: visible && shell.pairedNavigationAvailable && !shell.notificationsOpen
    readonly property bool desktop: Theme.desktopLayout && height>=415
    readonly property var account:shell.social.account
    readonly property bool guest:desktop && account.state!=="connected"
    Binding { target: root.catalogue; property: "galleryColumns"; value: root.desktop && root.visible ? grid.columns : 1 }
    readonly property bool compact: width<850
    objectName: "bazaar-page"
    property var pointerTarget: null
    function showOptions(id,position) {
        catalogue.focus(id)
        if (catalogue.selection!==id || catalogue.dialog) return
        shell.openContext()
        if (Theme.desktopLayout && catalogue.dialog==="menu") pointerTarget={id:id,origin:position}
    }
    Connections {
        target: root.catalogue
        function onChanged() { if (root.catalogue.dialog!=="menu") root.pointerTarget=null }
    }
    function restoreScroll() {
        grid.contentY=grid.originY+Math.max(0,Math.min(root.catalogue.scroll,grid.contentHeight-grid.height))
    }
    onDesktopChanged: Qt.callLater(restoreScroll)
    onVisibleChanged: { if(visible)Qt.callLater(restoreScroll) }
    Item {
        id: directory
        anchors.fill: parent; anchors.margins: 12
        enabled: root.takesFocus
        BazaarCard {
            parent: root.desktop && grid.headerItem ? grid.headerItem : directory
            id: official; objectName: "bazaar-official"
            x: 0; y: 4; width: root.desktop ? directory.width : Math.floor(directory.width*.43)
            height: root.desktop ? Math.min(235,directory.height*.35) : directory.height-8
            banner: root.desktop
            official: true; compact: root.compact
            entry: ({title:"Festival Park",cover:"qrc:/bazaar/official.png",walkthrough:root.catalogue.walkthroughAvailable})
            selected: root.takesFocus && root.catalogue.selection==="official"
            onActivated: root.catalogue.activate("official")
            TapHandler { acceptedButtons: Qt.RightButton; onTapped: point => root.showOptions("official",point.scenePosition) }
        }
        Item {
            id: players; x: root.desktop ? 0 : official.width+16; y: root.desktop ? 0 : 4
            width: parent.width-x; height: parent.height-y-(root.desktop ? 17 : 4)
            Rectangle {
                id:guestCard; objectName:"bazaar-guest"
                parent: root.desktop && grid.headerItem ? grid.headerItem : players
                visible:root.guest; width:players.width-10; height:visible ? 56 : 0
                y:official.height+14; radius:12; color:Theme.selection
                AccountAvatar {x:12; y:8; width:38; name:"?"}
                Text {
                    x:64; anchors.verticalCenter:parent.verticalCenter; width:parent.width-x-185
                    font.pixelSize:15; color:Theme.ink; elide:Text.ElideRight; textFormat:Text.PlainText
                    text:root.account.state==="authorizing" ? (root.account.status || "Connect to Fluxer")+"  "+(root.account.code || "")
                        : "Sign in to explore player bazaars. You can preview the worlds below."
                }
                CapButton {
                    objectName:"bazaar-sign-in"; width:148; height:32; anchors.right:parent.right; anchors.rightMargin:12; y:10
                    enabled:!!root.account.available && !["connecting","restoring","authorizing"].includes(root.account.state)
                    label:enabled ? "Sign in" : root.account.available ? "Connecting…" : "Choose a profile"
                    textSize:13; centered:true; claimsFocus:false; tint:Theme.yellow
                    onActivated:root.shell.social.login()
                }
            }
            Row {
                parent: root.desktop && grid.headerItem ? grid.headerItem : players
                y: root.desktop ? official.height+20+guestCard.height : 0
                id: toolbar; width: parent.width; height: 32; spacing: 7
                CapButton {
                    objectName: "bazaar-search"; width: parent.width-filter.width-create.width-14; height: 29
                    label: root.catalogue.search || "Search bazaars…"; textSize: root.compact ? 11 : 12
                    tint: Theme.blue; claimsFocus: false; flat: true; contentInset: 7
                    selected: root.takesFocus && root.catalogue.selection==="search"
                    onActivated: root.catalogue.editSearch()
                }
                CapButton {
                    id: filter; objectName: "bazaar-filter"; width: root.compact ? 90 : 100; height: 29
                    label: root.catalogue.favoritesOnly ? "★ Favorites" : "All bazaars"; textSize: root.compact ? 10 : 11
                    tint: Theme.green; claimsFocus: false; flat: true; contentInset: 6
                    selected: root.takesFocus && root.catalogue.selection==="filter"
                    onActivated: root.catalogue.activate("filter")
                }
                CapButton {
                    id: create; objectName: "bazaar-create"; width: root.compact ? 97 : 110; height: 29
                    label: !root.catalogue.account.paymentsAvailable ? "Preview" : root.catalogue.account.owned && root.catalogue.account.owned.id ? "My bazaar" : root.catalogue.account.licensed ? "+ Create" : "Buy bazaar"; textSize: 12; tint: Theme.yellow; claimsFocus: false; contentInset: 8
                    selected: root.takesFocus && root.catalogue.selection==="create"
                    onActivated: root.catalogue.activate("create")
                }
            }
            GridView {
                id: grid; objectName: "bazaar-player-grid"
                header: Item {
                    width:grid.width
                    height:root.desktop ? toolbar.y+toolbar.height+10+(grid.count ? 0 : 118) : 0
                }
                y: root.desktop ? 0 : toolbar.height+10; width: parent.width; height: parent.height-y-directoryStatus.height
                clip: true; boundsBehavior: Flickable.StopAtBounds
                model: root.catalogue.rooms
                readonly property int columns: root.desktop ? Math.max(2,Math.min(4,Math.floor(width/470))) : 1
                cellWidth: width/columns
                cellHeight: root.desktop ? Math.max(176,Math.min(230,height)) : Math.max(root.compact ? 158 : 172,Math.floor(height/2))
                currentIndex: root.catalogue.selectedIndex
                cacheBuffer: cellHeight
                ScrollBar.vertical: ScrollBar {
                    policy: grid.contentHeight>grid.height ? ScrollBar.AsNeeded : ScrollBar.AlwaysOff
                    onPressedChanged: { if(!pressed)root.catalogue.scroll=Math.max(0,grid.contentY-grid.originY) }
                }
                onMovementEnded: { root.catalogue.scroll=Math.max(0,contentY-originY); if(root.catalogue.more && contentY-originY+height>=contentHeight-50)root.catalogue.refresh(true) }
                delegate: Item {
                    required property var modelData
                    required property int index
                    width: grid.cellWidth; height: grid.cellHeight
                    BazaarCard {
                        objectName: "bazaar-room-"+modelData.id
                        width: parent.width-10; height: parent.height-10
                        entry: modelData; compact: root.compact || (root.desktop && width<530); horizontal: true
                        selected: root.takesFocus && root.catalogue.selection==="room:"+modelData.id
                        onActivated: root.catalogue.activate("room:"+modelData.id)
                        TapHandler { acceptedButtons: Qt.RightButton; onTapped: point => root.showOptions("room:"+modelData.id, point.scenePosition) }
                        onFavoriteRequested: root.catalogue.toggleFavorite(modelData.id)
                    }
                }
                Connections {
                    target: root.catalogue
                    property string previousSelection: ""
                    function onChanged() {
                        if(root.desktop && previousSelection===root.catalogue.selection)return
                        previousSelection=root.catalogue.selection
                        if(!root.visible || !root.takesFocus)return
                        if(root.catalogue.selectedIndex<0) {
                            if(root.desktop) {
                                grid.positionViewAtBeginning()
                                root.catalogue.scroll=0
                            }
                            return
                        }
                        grid.positionViewAtIndex(root.catalogue.selectedIndex,GridView.Contain)
                        root.catalogue.scroll=Math.max(0,grid.contentY-grid.originY)
                    }
                    function onRowsChanged() { Qt.callLater(root.restoreScroll) }
                }
            }
            Text {
                id: directoryStatus; objectName: "bazaar-directory-status"
                anchors.bottom: parent.bottom; width: parent.width
                text: root.guest && root.catalogue.status.startsWith("Sign in to") ? "" : root.catalogue.status; textFormat: Text.PlainText
                height: text.length ? implicitHeight+5 : 0; color: Theme.muted; font.pixelSize: 12; wrapMode: Text.WordWrap
            }
            Column {
                objectName: "bazaar-empty"; visible: root.catalogue.rooms.length===0
                parent: root.desktop && grid.headerItem ? grid.headerItem : players
                x: 20; y: root.desktop ? toolbar.y+toolbar.height+24 : grid.y+36; width: parent.width-40; spacing: 10
                Text { width:parent.width; text: root.catalogue.busy ? "Loading bazaars…" : root.catalogue.search || root.catalogue.favoritesOnly ? "No matching bazaars" : "Player bazaars"; color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:24; wrapMode:Text.WordWrap }
                Text { objectName:"bazaar-status"; width:parent.width; text:root.catalogue.favoritesOnly?"Save a bazaar with the star to find it here.":root.catalogue.search?"Try another name or clear the search.":""; color:Theme.muted;font.pixelSize:14;wrapMode:Text.WordWrap }
            }
        }
    }
    Rectangle {
        objectName: "bazaar-dialog"; anchors.fill: parent; visible: root.catalogue.dialog==="realms"
        color: "#880c2526"; z: 2
        enabled: !root.shell.menuOpen && !root.shell.serviceOpen && !root.shell.keyboard.open && !root.shell.notificationsOpen
        MouseArea { anchors.fill: parent }
        Rectangle {
            anchors.centerIn: parent; width: Math.min(440,parent.width-48); height: Math.min(parent.height-20,root.catalogue.dialog==="realms" && root.catalogue.realms.length ? 315 : 205)
            color: Theme.paper; radius: 13; border.color: Theme.divider
            Text { x: 18; y: 17; width: parent.width-60; text: root.catalogue.dialog==="realms" ? "Choose a realm" : "Create a bazaar"; font.family: Theme.displayFamily; font.pixelSize: 23; color: Theme.ink }
            CapButton { objectName: "bazaar-dialog-close"; anchors.right: parent.right; anchors.rightMargin: 9; y: 12; width: 34; height: 30; label: "×"; textSize: 22; centered: true; flat: true; claimsFocus: false; contentInset: 0; onActivated: root.catalogue.closeDialog() }
            Text {
                x: 20; y: 72; width: parent.width-40; font.pixelSize: 14; color: Theme.muted; wrapMode: Text.WordWrap
                visible: root.catalogue.dialog!=="realms" || !root.catalogue.realms.length
                text: root.catalogue.dialog==="realms" ? "The first official Bazaar is being prepared.\nNo realms are open yet." : "Your own place to meet and trade.\nCreation for Sparks will be available soon."
            }
            ListView {
                objectName: "bazaar-realms"; x: 18; y: 62; width: parent.width-36; height: parent.height-y-35; clip: true
                visible: root.catalogue.dialog==="realms" && root.catalogue.realms.length>0
                model: root.catalogue.realms; currentIndex: root.catalogue.realmIndex
                onCurrentIndexChanged: positionViewAtIndex(currentIndex,ListView.Contain)
                delegate: Rectangle {
                    required property var modelData
                    required property int index
                    objectName: "bazaar-realm-"+index
                    width: ListView.view.width; height: 45; radius: 7
                    color: index===root.catalogue.realmIndex ? Theme.selection : "transparent"
                    border.width: index===root.catalogue.realmIndex ? 2 : 0; border.color: Theme.focusGlow
                    readonly property real load: modelData.capacity>0 ? modelData.visitors/modelData.capacity : 1
                    Rectangle { x: 12; anchors.verticalCenter: parent.verticalCenter; width: 9; height: 9; radius: 5; color: parent.load>=1 ? "#c45561" : parent.load>=.8 ? "#d49b29" : "#459774" }
                    Text { x: 33; anchors.verticalCenter: parent.verticalCenter; width: parent.width-125; text: modelData.name; textFormat: Text.PlainText; color: Theme.ink; font.pixelSize: 16; elide: Text.ElideRight }
                    Text { anchors.right: parent.right; anchors.rightMargin: 12; anchors.verticalCenter: parent.verticalCenter; text: modelData.visitors+"/"+modelData.capacity; font.pixelSize: 14; color: Theme.ink }
                    MouseArea { anchors.fill: parent; onClicked: root.catalogue.chooseRealm(index) }
                    Accessible.role: Accessible.Button; Accessible.name: modelData.name+", "+modelData.visitors+" of "+modelData.capacity
                    Accessible.onPressAction: root.catalogue.chooseRealm(index)
                }
            }
            Text { x: 20; anchors.bottom: parent.bottom; anchors.bottomMargin: 12; text: "B  Back"; color: Theme.muted; font.pixelSize: 12 }
        }
    }
    BazaarDialog { pointerTarget: root.pointerTarget; anchors.fill: parent; shell: root.shell }

}
