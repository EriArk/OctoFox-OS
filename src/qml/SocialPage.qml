import QtQuick
import TrainerOS 1.0

FocusScope {
    id: root
    required property var shell
    readonly property int faceIndex: ["chats","communities","friends","lobby","recent","groups","contacts"].indexOf(shell.socialSurface)
    readonly property bool groups: shell.socialSurface === "groups"
    readonly property bool friends: shell.socialSurface === "contacts"
    readonly property bool listSurface: faceIndex < 2 || groups || friends
    readonly property var social: shell.social
    readonly property var account: social.account
    readonly property bool connected: account.state === "connected" || account.state === "connecting"
    readonly property bool lobbySignIn: faceIndex === 3 && social.lobbyNeedsSignIn
    readonly property bool signingIn: account.state === "restoring" || account.state === "connecting"
    readonly property bool takesFocus: visible && !shell.chatNavigationFocused && !shell.serviceOpen && !shell.menuOpen && !shell.drawerOpen && !shell.quickAppsOpen && !shell.notificationsOpen && !shell.keyboard.open && shell.notice.length === 0
    readonly property bool gallery: Theme.desktopLayout && (friends || (faceIndex===1 && !social.communityOpen))
    Binding {
        target: root.social; property: "galleryColumns"
        value: !root.visible || !root.connected ? 1 : root.gallery ? galleryView.columns
            : Theme.desktopLayout && root.faceIndex===2 ? 2 : 1
    }
    readonly property var friendCards: visible && Theme.desktopLayout && (friends || details.visible) ? social.friendCards : ({})
    property var pointerTarget: null
    function pointerMenu(entry,point,message) {
        if (Theme.desktopLayout && social.menu.length && entry.id)
            pointerTarget={id:entry.id,kind:entry.kind,message:message,origin:point,channel:account.channel}
    }
    readonly property bool compactMenu: Theme.desktopLayout && !!pointerTarget && social.menu.length>0
        && !social.profileVisible && !social.emojiVisible && !social.mediaPreview
    readonly property var subject: !compactMenu ? null : pointerTarget.message
        ? (account.channel===pointerTarget.channel ? social.messages.find(row=>row.id===pointerTarget.id) : null)
        : social.rows.find(row=>row.id===pointerTarget.id && row.kind===pointerTarget.kind)
    Connections {
        target: root.social
        function onChanged() { if (!root.social.menu.length) root.pointerTarget=null }
    }
    onSubjectChanged: if (compactMenu && !subject) Qt.callLater(function(){
        if (root.compactMenu && !root.subject) root.social.back()
    })
    property point menuAnchor: Qt.point(width - 310, 44)
    function anchorMenu(item) { menuAnchor = item.mapToItem(root, 0, item.height) }
    objectName: "social-empty"
    onVisibleChanged: if (!visible && social.stream.active) social.streamAction("stop-watch")
    Component.onDestruction: if (social && social.stream.active) social.streamAction("stop-watch")
    Rectangle {
        anchors.fill: parent; z: 8; visible: root.social.stream.active
        color: Theme.surfaceColor("#182521")
        MouseArea { anchors.fill: parent }
        GameStreamView {
            id: streamVideo; objectName: "game-stream-view"; anchors.fill: parent; anchors.bottomMargin: 48
            Component.onCompleted: root.social.stream.setVideoSink(videoSink)
            Component.onDestruction: root.social.stream.setVideoSink(null)
        }
        Text {
            anchors.centerIn: streamVideo; visible: !root.social.stream.hasFrame
            text: "Connecting to stream…"; color: Theme.accentInk; font.pixelSize: 20
        }
        Row {
            anchors { left: parent.left; bottom: parent.bottom; margins: 6 }
            spacing: 8
            CapButton { width: 160; height: 36; textSize: 13; claimsFocus: false; label: "B · Stop watching"; tint: Theme.pink; onActivated: root.social.streamAction("stop-watch") }
            CapButton { width: 150; height: 36; textSize: 13; claimsFocus: false; label: "A · Streams"; tint: Theme.blue; onActivated: root.social.streamsMenu() }
        }
    }
    LobbyPane {
        anchors { top: heading.bottom; bottom: parent.bottom; left: parent.left; right: parent.right }
        visible: root.faceIndex === 3 && !root.lobbySignIn
        social: root.social; takesFocus: root.takesFocus && visible
        onMenuAnchored: item => root.anchorMenu(item)
    }
    RecentTogetherPane {
        anchors { top: heading.bottom; bottom: parent.bottom; left: parent.left; right: parent.right }
        visible: root.faceIndex === 4
        social: root.social; takesFocus: root.takesFocus && visible
    }
    onTakesFocusChanged: if (takesFocus) forceActiveFocus()
    Component.onCompleted: if (takesFocus) forceActiveFocus()
    PageHeader {
        id: heading
        visible: root.faceIndex !== 3 && (!root.connected || root.faceIndex === 4)
        height: visible ? implicitHeight : 0
        title: ["Messages", "Communities", "Search", "Lobby", "Recently together", "Groups", "Friends"][root.faceIndex]
        subtitle: root.connected ? (root.account.name || "") + " · " + (root.faceIndex === 1 && root.account.communityStatus ? root.account.communityStatus : root.account.status || "") : "A little closer, wherever you are."
        Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering;
            anchors { right: parent.right; rightMargin: Theme.pageMargin; bottom: parent.bottom }
            text: "Powered by Fluxer"; color: Theme.muted; font.pixelSize: 9
        }
    }
    Item {
        width: Theme.desktopLayout ? Math.min(770,parent.width) : parent.width
        height: Theme.desktopLayout ? Math.min(360,parent.height-heading.height) : parent.height-heading.height
        anchors.horizontalCenter: parent.horizontalCenter
        y: heading.height + (parent.height-heading.height-height)/2
        visible: root.lobbySignIn || (!root.connected && root.faceIndex !== 3 && root.faceIndex !== 4)
        Rectangle { anchors.fill: parent; color: Theme.surfaceColor("#edf2e4") }
        Rectangle { width: parent.width * 0.36; height: parent.height; color: Theme.surfaceColor("#d3e5dd"); border.color: Theme.surfaceColor("#b0c6b9") }
        Item {
            width: Theme.desktopLayout ? Math.min(260, parent.width * 0.36 - 52) : parent.width * 0.36 - 68; x: (parent.width * 0.36 - width) / 2; height: 194
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -Theme.adventureCutoutHeight / 2
            scale: Math.min(1, Math.max(0.5, (parent.height - Theme.adventureCutoutHeight - 8) / height))
            Rectangle { x: 4; y: 7; width: parent.width; height: 150; radius: 24; color: Theme.surfaceColor("#6684947b") }
            Rectangle {
                width: parent.width; height: 150; radius: 24; color: Theme.blue; border.color: Theme.surfaceColor("#668f9f"); border.width: 2
                Rectangle { x: 7; y: 7; width: parent.width - 14; height: parent.height - 14; radius: 19; color: Theme.surfaceColor("#bde3ec"); border.color: Theme.surfaceColor("#e9f6f4"); border.width: 2 }
                Rectangle { x: 18; y: 22; width: parent.width - 36; height: 97; radius: 12; color: Theme.surfaceColor("#587d76") }
                Rectangle { x: 24; y: 28; width: parent.width - 48; height: 84; radius: 9; color: Theme.surfaceColor("#e6f2c9"); border.color: Theme.surfaceColor("#7ba490"); border.width: 2
                    Row { anchors.centerIn: parent; spacing: 21
                        Rectangle { width: 8; height: 15; radius: 4; color: Theme.ink }
                        Rectangle { width: 8; height: 15; radius: 4; color: Theme.ink }
                    }
                    Rectangle { anchors.horizontalCenter: parent.horizontalCenter; y: 58; width: 19; height: 3; radius: 2; color: Theme.ink }
                    Rectangle { x: 21; y: 50; width: 16; height: 7; radius: 4; color: Theme.pink }
                    Rectangle { anchors.right: parent.right; anchors.rightMargin: 21; y: 50; width: 16; height: 7; radius: 4; color: Theme.pink }
                }
                Row { x: 22; y: 129; spacing: 5; Repeater { model: 4; Rectangle { width: 16; height: 3; radius: 1; color: Theme.surfaceColor("#719ea5") } } }
                Rectangle { anchors.right: parent.right; anchors.rightMargin: 22; y: 126; width: 10; height: 10; radius: 5; color: Theme.yellow; border.color: Theme.surfaceColor("#927e3f") }
            }
            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; y: 168; width: parent.width; text: "HELLO, FRIEND!"; horizontalAlignment: Text.AlignHCenter; font.family: Theme.brandFamily; font.pixelSize: 21; color: Theme.ink }
        }
        Flickable {
            id: signInPane
            width: Theme.desktopLayout ? Math.min(470, parent.width * 0.64 - 44) : parent.width * 0.64 - 64
            x: parent.width * 0.68 - width / 2; height: parent.height
            contentWidth: width; contentHeight: Math.max(height, signInBody.implicitHeight + 24)
            clip: true; boundsBehavior: Flickable.StopAtBounds
            function revealAction() {
                if (!visible || !root.takesFocus) return
                const item = localButton.selected ? localButton : signInButton
                if (!item.visible) return
                const top = signInBody.y + item.y
                contentY = Math.max(0, Math.min(contentHeight-height,
                    Math.min(top, Math.max(contentY, top+item.height-height))))
            }
            onVisibleChanged: Qt.callLater(revealAction)
            onHeightChanged: Qt.callLater(revealAction)
            Column {
                id: signInBody
                width: signInPane.width; y: Math.max(12, (signInPane.height-implicitHeight)/2)
                spacing: signInPane.height < 320 ? 8 : 14
                Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.account.state === "authorizing" ? "Let's get you connected" : root.lobbySignIn ? (root.signingIn ? "Connecting to Fluxer" : "Sign in to online lobbies") : "Your friends, along for the ride"; wrapMode: Text.WordWrap; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 26 }
                Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.account.state === "authorizing" ? (root.account.status || "Connecting...") : root.lobbySignIn ? "Use your Fluxer account to find online rooms and exchange invitations." : "Sign in to chat, call friends and send multiplayer invitations."; wrapMode: Text.WordWrap; color: Theme.muted; font.pixelSize: 16; textFormat: Text.PlainText }
                Rectangle { visible: (root.account.code || "").length > 0; width: parent.width; height: 60; radius: 10; color: Theme.surfaceColor("#fff4c6"); border.color: Theme.surfaceColor("#c5af66"); border.width: 2
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; anchors.centerIn: parent; text: root.account.code || ""; font.family: Theme.brandFamily; font.pixelSize: 27; color: Theme.ink; textFormat: Text.PlainText }
                }
                CapButton { id: signInButton; onSelectedChanged: if (selected) Qt.callLater(signInPane.revealAction); objectName: "social-sign-in"; visible: root.account.state !== "authorizing"; width: parent.width; height: 54; label: root.signingIn ? "Signing in..." : "Sign in"; tint: Theme.yellow; selected: root.takesFocus && (!root.lobbySignIn || !root.social.lobbyLocalSelected); enabled: !!root.account.available && !root.signingIn; claimsFocus: false; onActivated: root.social.login() }
                CapButton { id: localButton; onSelectedChanged: if (selected) Qt.callLater(signInPane.revealAction); objectName: "social-local-lobbies"; visible: root.lobbySignIn && root.account.state !== "authorizing"; width: parent.width; height: 40; label: "Local lobbies · same network"; selected: root.takesFocus && root.social.lobbyLocalSelected; tint: Theme.blue; claimsFocus: false; onActivated: root.social.setLobbyScope("local") }
                Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; visible: root.account.state !== "authorizing" && !!root.account.status && root.account.status !== "Sign in"; text: root.account.status || ""; color: Theme.muted; font.pixelSize: 13; wrapMode: Text.WordWrap; textFormat: Text.PlainText }
            }
        }
    }
    Item {
        id: conversationPage
        visible: root.connected && root.listSurface
        anchors { top: heading.bottom; bottom: parent.bottom; left: parent.left; right: parent.right }
        Rectangle { anchors.fill: parent; color: Theme.paper }
        Rectangle { visible: !root.gallery; x: people.x + people.width + 12; y: 12; width: 1; height: parent.height-28; color: Theme.chassis; opacity: .18 }
        SocialIconButton {
            x: 12; y: 6; visible: root.faceIndex===1 && root.social.communityOpen
            highlighted: root.social.focusIndex<0 && !root.social.reading
            icon: "arrow-left"; label: "Back to communities"; onClicked: root.social.communityBack()
        }
        Text { x: root.faceIndex===1 && root.social.communityOpen ? 49 : 20; y: 12; width: people.width-x-(Theme.desktopLayout && (root.faceIndex!==1 || root.gallery) ? 74 : 42)
            text: root.faceIndex===1 ? root.social.communityTitle : root.groups ? "Groups" : root.friends ? "Friends" : "Messages"
            font.family: Theme.displayFamily; font.pixelSize: 18; color: Theme.ink; elide: Text.ElideRight
            MouseArea { anchors.fill: parent; enabled: root.social.communityOpen; onClicked: {root.anchorMenu(parent);root.social.communityInfo()} }
        }
        SocialIconButton {
            x: people.x+people.width-30; y: 6; tint: Theme.blue
            highlighted: root.social.focusIndex<0 && !root.social.reading && !root.social.communityOpen
            objectName: "conversation-list-actions"; icon: root.friends && !Theme.desktopLayout ? "magnifying-glass" : root.social.communityOpen && root.faceIndex===1 ? "info" : "plus"
            label: root.friends ? "Find a friend" : root.groups ? "New group" : root.faceIndex===0 ? "New conversation" : root.social.communityOpen ? "Community info" : "Create community"
            onClicked: {
                root.anchorMenu(this)
                if (root.friends && Theme.desktopLayout) {
                    root.shell.selectChatFace("friends")
                    root.social.setSearchKind("people")
                    root.social.editSearch()
                } else if (root.faceIndex===1 && root.social.communityOpen) root.social.communityInfo()
                else root.social.collectionOptions()
            }
        }
        SocialIconButton {
            objectName: "desktop-conversation-search"
            visible: Theme.desktopLayout && (root.faceIndex!==1 || root.gallery)
            x: people.x+people.width-67; y: 6; icon: "magnifying-glass"; label: "Filter list"
            onClicked: root.social.filterPeople()
        }
        Item { id: filterChip; x: 20; y: 42; width: people.width-16; height: visible?29:0
            visible: (root.faceIndex!==1 || !root.social.communityOpen) && !!root.social.peopleFilter
            Text { width: parent.width-30; anchors.verticalCenter: parent.verticalCenter; text: "Filter: "+root.social.peopleFilter; color: Theme.muted; font.pixelSize: 12; elide: Text.ElideRight; textFormat: Text.PlainText }
            SocialIconButton { anchors.right: parent.right; width: 28; height: 28; icon: "x"; label: "Show all conversations"; onClicked: root.social.clearPeopleFilter() }
        }
        ListView {
            id: people; objectName: "social-people"
            x: 12; y: filterChip.visible ? 77 : 51; visible: !root.gallery
            width: root.gallery ? parent.width-24 : Math.max(200,Math.min(Theme.desktopLayout ? 350 : 310,parent.width*.32))
            height: parent.height-y-29
            clip: true; spacing: 2; model: root.gallery ? [] : root.social.rows; currentIndex: root.social.focusIndex
            onCurrentIndexChanged: positionViewAtIndex(currentIndex,ListView.Contain)
            section.property: "section"
            section.delegate: Item {
                required property string section; width: people.width; height: section ? 25 : 0
                Text { x: 9; anchors.verticalCenter: parent.verticalCenter; text: section; font.pixelSize: 11; font.bold: true; color: Theme.muted; font.letterSpacing: .7 }
            }
            delegate: Item {
                required property var modelData; required property int index
                objectName: "chat-contact-"+index
                width: people.width; height: 64
                TapHandler {
                    acceptedButtons: Qt.RightButton
                    onTapped: point => {
                        const entry=modelData
                        const origin=point.scenePosition
                        root.anchorMenu(parent)
                        root.social.contextRow(index)
                        root.pointerMenu(entry,origin,false)
                    }
                }
                readonly property bool opened: !!root.account.channel && (modelData.channel === root.account.channel || modelData.id === root.account.channel)
                Rectangle { anchors.fill: parent; anchors.margins: 2; radius: 10
                    color: parent.opened ? Theme.selection : mouse.containsMouse ? Theme.selection : "transparent"
                    border.width: root.takesFocus && index===people.currentIndex && !root.social.reading && !root.social.menu.length ? 2 : 0
                    border.color: Theme.focusGlow
                }
                Rectangle { x: 57; y: parent.height-1; width: parent.width-x-12; height: 1; color: Theme.chassis; opacity: .1 }
                MouseArea { id: mouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.social.activate(index) }
                AccountAvatar { x: 8; y: 9; width: 37; name: modelData.name; source: root.visible ? modelData.avatar || "" : ""; presence: modelData.presence || ""
                    MouseArea { anchors.fill: parent; enabled: modelData.kind==="person"; onClicked: root.social.profile(modelData.id) }
                }
                Text {
                    id: activityTime
                    anchors.right:parent.right; anchors.rightMargin:32; y:13
                    text: {
                        if (!Theme.desktopLayout || root.friends || !(modelData.lastInteraction>=1420070400000)) return ""
                        const when=new Date(Number(modelData.lastInteraction))
                        return when.toDateString()===new Date().toDateString() ? Qt.formatTime(when,"HH:mm") : Qt.formatDate(when,"d MMM")
                    }
                    font.pixelSize:11; color:Theme.muted
                }
                Column { x: 57; y: 11; width: parent.width-x-29; spacing: 4
                    Text { width: parent.width-(activityTime.text ? activityTime.width+10 : 0); text: (modelData.pinned ? "· " : "")+modelData.name; color: Theme.ink; font.pixelSize: 15; font.bold: !!modelData.unread; elide: Text.ElideRight; textFormat: Text.PlainText }
                    Text { width: parent.width; text: root.friends ? (modelData.marker || modelData.presence || "Friend") : (modelData.detail || (modelData.kind==="person" ? "Personal conversation" : modelData.kind==="groups" ? "Group conversation" : "")); color: Theme.muted; font.pixelSize: 11; elide: Text.ElideRight; textFormat: Text.PlainText }
                }
                SocialIconButton { anchors { right: parent.right; verticalCenter: parent.verticalCenter } width: 28; icon: "dots-three"; label: "Options for "+modelData.name
                    onClicked: {root.anchorMenu(this);root.social.contextRow(index)} }
            }
        }
        GridView {
            id: galleryView; objectName: "desktop-social-gallery"
            visible: root.gallery; clip: true; boundsBehavior: Flickable.StopAtBounds
            x: people.x; y: people.y; width: people.width; height: people.height
            readonly property int columns: Math.max(2,Math.min(5,Math.floor(width/294)))
            cellWidth: width/columns; cellHeight: root.friends ? 136 : 148
            model: visible ? root.social.rows : []
            currentIndex: root.social.focusIndex
            onCurrentIndexChanged: if (currentIndex>=0) positionViewAtIndex(currentIndex,GridView.Contain)
            delegate: Item {
                id: tile
                required property var modelData
                required property int index
                objectName: "chat-contact-"+index
                width: galleryView.cellWidth; height: galleryView.cellHeight
                readonly property bool selected: root.takesFocus && galleryView.currentIndex===index && !root.social.menu.length
                readonly property color accent: portrait.accent
                readonly property var friend: root.friends ? root.friendCards[modelData.id] : undefined
                readonly property bool offline: !!friend && modelData.presence==="offline" && !friend.joinable && !friend.game
                Rectangle {
                    anchors.fill: parent; anchors.margins: 6
                    anchors.bottomMargin:tile.offline ? 38 : 6; radius: 14
                    color: hit.containsMouse ? Theme.selection : Qt.tint(Theme.paper,Qt.rgba(tile.accent.r,tile.accent.g,tile.accent.b,.14))
                    border.width: tile.selected ? 2 : 1; border.color: tile.selected ? Theme.focusGlow : Theme.divider
                    MouseArea {
                        id: hit; anchors.fill: parent; hoverEnabled: true
                        onClicked: root.social.activate(tile.index)
                    }
                    TapHandler {
                        acceptedButtons: Qt.RightButton
                        onTapped: point => {
                            const entry=tile.modelData, origin=point.scenePosition
                            root.anchorMenu(tile)
                            root.social.contextRow(tile.index)
                            root.pointerMenu(entry,origin,false)
                        }
                    }
                    AccountAvatar {
                        id: portrait; x: 16; anchors.verticalCenterOffset:tile.offline ? -18 : root.friends ? -16 : 0; anchors.verticalCenter: parent.verticalCenter; width: tile.offline ? 36 : root.friends ? 54 : 66
                        name: tile.modelData.name || ""; source: tile.modelData.avatar || ""
                        presence: tile.modelData.presence || ""
                        MouseArea { anchors.fill: parent; enabled: root.friends && tile.modelData.kind==="person"
                            onClicked: root.social.profile(tile.modelData.id) }
                    }
                    Column {
                        x: portrait.x+portrait.width+16; anchors.verticalCenter: portrait.verticalCenter; width: parent.width-x-38; spacing: 6
                        Text {
                            width: parent.width; text: (tile.modelData.pinned ? "★  " : "")+(tile.modelData.name || "")
                            font.family: Theme.displayFamily; font.pixelSize: 18; color: Theme.ink
                            textFormat: Text.PlainText; elide: Text.ElideRight
                        }
                        Text {
                            width: parent.width; text: root.friends ? (tile.modelData.marker || (tile.friend && tile.friend.game) || tile.modelData.presence || tile.modelData.section || "Friend")
                                : (tile.modelData.unread ? tile.modelData.unread+" unread" : "View channels  ›")
                            color: Theme.muted; font.pixelSize: 13; textFormat: Text.PlainText; elide: Text.ElideRight
                        }
                    }
                    Row {
                        visible: root.friends; x:14; y:parent.height-40; spacing:6
                        CapButton {
                            objectName:"friend-action-"+tile.modelData.id
                            width:tile.friend && tile.friend.joinable ? 78 : tile.friend ? 88 : 124; height:28; textSize:12; centered:true; claimsFocus:false; contentInset:6
                            tint:tile.friend ? Theme.blue : Theme.yellow
                            label:tile.friend ? "Message" : tile.modelData.type===3 ? "Review request" : "View profile"
                            onActivated:tile.friend ? root.social.messageFriend(tile.modelData.id) : root.social.profile(tile.modelData.id,true)
                        }
                        CapButton {
                            visible:!!tile.friend && !!tile.friend.joinable
                            width:103; height:28; textSize:12; claimsFocus:false; contentInset:6; centered:true; tint:Theme.green
                            label:"Play together"; onActivated:root.social.joinFriend(tile.modelData.id)
                        }
                        CapButton {
                            objectName:"friend-invite-"+tile.modelData.id
                            visible:!!tile.friend && !!tile.friend.invite
                            width:tile.friend && tile.friend.joinable ? 57 : 113
                            height:28; textSize:12; claimsFocus:false; contentInset:4; centered:true; tint:Theme.yellow
                            label:width<100 ? "Invite" : "Invite to lobby"
                            onActivated:root.social.inviteFriend(tile.modelData.id)
                        }
                    }
                    SocialIconButton {
                        anchors.right: parent.right; anchors.rightMargin: 5; y: 6
                        icon: "dots-three"; label: "Options for "+tile.modelData.name
                        onClicked: {root.anchorMenu(this);root.social.contextRow(tile.index)}
                    }
                }
            }
        }
        Text { anchors.right: parent.right; anchors.rightMargin: 20; y: parent.height-12; text: "Powered by Fluxer"; font.pixelSize: 9; color: Theme.muted; opacity: .65 }
        Text { x: people.x+8; y: people.y+48; width: people.width-16; visible: !people.count && !galleryView.count
            text: filterChip.visible ? "No matches" : root.faceIndex===1 ? root.social.communityOpen ? "No text channels available." : "Your communities will appear here." : root.friends ? "Friends and requests will appear here. Find people in Search." : root.groups ? "No groups yet. Use + to bring friends together." : "No conversations yet. Use + to choose a friend."
            wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter; color: Theme.muted; font.pixelSize: 14 }
        ConversationPane {
            anchors { left: people.right; leftMargin: 29; right: parent.right; rightMargin: details.visible ? details.width+32 : 20; top: parent.top; topMargin: 6; bottom: parent.bottom; bottomMargin: 4 }
            onPointerMessage: (entry,point) => root.pointerMenu(entry,point,true)
            desktopThread: Theme.desktopLayout
            detailsAvailable: desktopThread && !root.social.conversationInfo.guild && !!details.members.length
            onDetailsRequested: details.opened=!details.opened
            onVisibleChanged: if(!visible) details.opened=false
            id: selectedConversation; objectName: "chats-conversation"; messageWidthLimit: Theme.desktopLayout ? 660 : width
            visible: !root.gallery && !root.friends && root.social.conversation && (root.faceIndex===1 ? root.social.communityOpen && !!root.social.conversationInfo.guild : !root.social.conversationInfo.guild && (root.social.conversationInfo.kind==="groups")===root.groups)
            social: root.social; active: root.takesFocus && root.connected && root.listSurface; showConnectionStatus: false
            onMenuAnchored: item => root.anchorMenu(item)
        }
        Rectangle {
            id: details; objectName:"conversation-side"
            property bool opened:false
            readonly property var chat: root.social.conversationInfo
            readonly property var members: chat.members || []
            readonly property string peer: visible && !root.groups && members.length===1 ? members[0].id || "" : ""
            readonly property string channel: chat.id || ""
            onChannelChanged: opened=false
            visible: opened && selectedConversation.visible && selectedConversation.detailsAvailable
            anchors.right:parent.right; anchors.rightMargin:12; y:9
            width:Math.min(238,parent.width*.22); height:parent.height-24; radius:15
            color:Qt.tint(Theme.paper,Qt.alpha(Theme.accent,.06)); border.color:Theme.divider
            Text {
                x:14; y:13; width:parent.width-58; text:root.groups ? "Participants" : "Contact"
                color:Theme.ink; font.family:Theme.displayFamily; font.pixelSize:18; elide:Text.ElideRight
            }
            SocialIconButton {
                objectName:"conversation-side-close"; anchors.right:parent.right; anchors.rightMargin:6; y:6
                icon:"x"; label:"Close details"; onClicked:details.opened=false
            }
            ListView {
                x:8; y:53; width:parent.width-16; height:Math.max(0,parent.height-y-56-(invitePeer.visible ? 40 : 0))
                clip:true; spacing:5; model:details.visible ? details.members : []
                delegate: Rectangle {
                    id:member
                    required property var modelData
                    readonly property var card:root.friendCards[modelData.id] || ({})
                    readonly property string title:card.name || modelData.global_name || modelData.username || modelData.name || "Member"
                    objectName:"conversation-member-"+modelData.id
                    width:ListView.view.width; height:60; radius:10
                    color:memberHover.hovered ? Theme.selection : Theme.surface
                    HoverHandler {id:memberHover; cursorShape:Qt.PointingHandCursor}
                    AccountAvatar {
                        x:8; y:11; width:36; name:member.title; source:member.card.avatar || (!root.groups && details.chat.avatar) || ""
                        presence:member.card.presence || ""
                    }
                    Column {
                        x:53; anchors.verticalCenter:parent.verticalCenter; width:parent.width-x-6; spacing:3
                        Text {width:parent.width; text:member.title; font.pixelSize:15; color:Theme.ink; elide:Text.ElideRight; textFormat:Text.PlainText}
                        Text {
                            width:parent.width; font.pixelSize:12; color:Theme.muted; elide:Text.ElideRight; textFormat:Text.PlainText
                            text:member.card.game || (member.modelData.id===details.chat.owner ? "Owner" : member.card.presence || "View profile")
                        }
                    }
                    Accessible.role:Accessible.Button; Accessible.name:"Profile · "+title
                    Accessible.onPressAction:root.social.profile(modelData.id,true)
                    TapHandler {onTapped:root.social.profile(member.modelData.id,true)}
                }
            }
            CapButton {
                id:invitePeer; visible:!!details.peer && !!root.friendCards[details.peer]?.invite
                x:12; y:parent.height-84; width:parent.width-24; height:32; textSize:13
                label:"Invite to lobby"; tint:Theme.yellow; centered:true; claimsFocus:false
                onActivated:root.social.inviteFriend(details.peer)
            }
            CapButton {
                x:12; y:parent.height-44; width:parent.width-24; height:32; textSize:13
                label:root.groups ? "Group options" : "View profile"; tint:Theme.blue; centered:true; claimsFocus:false
                onActivated: {root.anchorMenu(this);root.social.conversationProfile()}
            }
        }
        Column { visible: !root.gallery && !selectedConversation.visible; x: people.width + 50; width: parent.width - x - 30; anchors.verticalCenter: parent.verticalCenter; spacing: 12
            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.friends ? "Friends and requests" : root.faceIndex === 1 ? "Communities and channels" : root.groups ? "Your groups" : "Your conversations"; font.family: Theme.displayFamily; font.pixelSize: 25; color: Theme.ink; horizontalAlignment: Text.AlignHCenter }
            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.account.status && root.account.status!=="Connected" ? root.account.status : root.friends ? "Choose a person to message, view their profile or manage a friend request." : root.faceIndex===1 ? "Choose a community, then a channel." : "Choose a conversation on the left, or use + to start one."; font.pixelSize: 15; color: Theme.muted; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap }
        }
    }
    DiscoverPane {
        anchors { top: heading.bottom; bottom: parent.bottom; left: parent.left; right: parent.right }
        visible: root.connected && root.faceIndex === 2
        social: root.social; takesFocus: root.takesFocus && visible
    }
    PointerCard {
        visible: root.compactMenu; z:9
        origin: visible ? mapFromItem(null,root.pointerTarget.origin.x,root.pointerTarget.origin.y) : Qt.point(0,0)
        title: root.social.menuTitle || root.subject?.name || "Chats"
        subtitle: root.social.menuDetail || root.subject?.presence || root.subject?.detail || ""
        avatar:true; artwork:root.subject?.avatar || ""; tint:Theme.pink
        current: root.social.menuIndex
        actions: !visible ? [] : root.social.menu.map((label,index)=>({
            id:"social-"+index, index, label, danger:/^(Delete|Leave|Block|Remove)/.test(label),
            glyph:/^Profile/.test(label)?"profile":/^(Pin|Unpin)/.test(label)?"bookmark":/^(Mute|Unmute)/.test(label)?"speaker":"chat"
        }))
        onDismissed: root.social.back()
        onChosen: action => {
            if (!root.subject || root.social.menu[action.index]!==action.label) { root.social.back(); return }
            root.pointerTarget=null
            root.social.selectMenu(action.index)
        }
    }
    Rectangle {
        visible: !root.compactMenu && root.social.menu.length > 0; anchors.fill: parent; color: Theme.surfaceColor("#6630433b"); z: 9
        MouseArea { anchors.fill: parent; onClicked: root.social.back() }
        Rectangle {
            width: Math.min(root.social.profileVisible || root.social.mediaPreview ? 350 : 310, parent.width - 24)
            x: root.social.profileVisible || root.social.mediaPreview ? (parent.width-width)/2 : Math.max(12,Math.min(root.menuAnchor.x,parent.width-width-12))
            y: root.social.profileVisible || root.social.mediaPreview ? (parent.height-height)/2 : Math.max(8,Math.min(root.menuAnchor.y,parent.height-height-8))
            height: Math.min(parent.height - 24, menuHeading.height + (root.social.emojiVisible ? 78 : menuList.contentHeight) + 32)
            radius: 10; color: Theme.surfaceColor("#fffaf2"); border.color: Theme.surfaceColor("#c6b4d6"); border.width: 1
            MouseArea { anchors.fill: parent }
            SocialIconButton { anchors { right: parent.right; top: parent.top; margins: 5 } z: 2; icon: "x"; label: "Close"; onClicked: root.social.back() }
            Column {
                id: menuHeading; x: 14; y: 12; width: parent.width - 28; spacing: 6
                Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width - 38; text: root.social.menuTitle || "Social"; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 17; textFormat: Text.PlainText; elide: Text.ElideRight }
                Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; visible: text.length > 0; width: parent.width; text: root.social.menuDetail; color: Theme.muted; font.pixelSize: 13; wrapMode: Text.Wrap; maximumLineCount: root.social.fullMenuDetail ? 12 : 2; elide: Text.ElideRight; textFormat: Text.PlainText }
                Column { visible: root.social.profileVisible; width: parent.width; spacing: 7
                    readonly property var person: root.social.person
                    Row { spacing: 12; width: parent.width
                        Rectangle { width: 46; height: 46; radius: 13; color: Theme.pink
                            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; anchors.centerIn: parent; text: (root.social.person.name || "?").substring(0,1); color: Theme.ink; font.pixelSize: 24 }
                            Image { anchors.fill: parent; source: root.social.person.avatar || ""; sourceSize: Qt.size(92,92); asynchronous: true }
                        }
                        Column { width: parent.width - 58; spacing: 4
                            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.social.person.name || ""; color: Theme.ink; font.pixelSize: 18; elide: Text.ElideRight; textFormat: Text.PlainText }
                            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; width: parent.width; text: root.social.person.tag || ""; color: Theme.muted; font.pixelSize: 12; elide: Text.ElideRight; textFormat: Text.PlainText }
                        }
                    }
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; visible: !!text; width: parent.width; text: root.social.person.bio || ""; color: Theme.ink; font.pixelSize: 13; wrapMode: Text.Wrap; maximumLineCount: 5; elide: Text.ElideRight; textFormat: Text.PlainText }
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; visible: !!text; width: parent.width; text: root.social.person.status || ""; color: Theme.muted; font.pixelSize: 12; wrapMode: Text.Wrap; textFormat: Text.PlainText }
                }
                Image { visible: root.social.mediaPreview && root.social.media.picture.toString().length > 0; width: parent.width; height: visible ? 165 : 0; source: visible ? root.social.media.picture : ""; sourceSize: Qt.size(740,330); fillMode: Image.PreserveAspectFit; asynchronous: true }
                Rectangle { visible: root.social.mediaPreview && root.social.media.state === "recording"; width: parent.width; height: visible ? 52 : 0; radius: 10; color: Theme.surfaceColor("#f1c8c4")
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; anchors.centerIn: parent; text: "●  " + root.social.media.seconds + " s / 120 s"; font.family: Theme.displayFamily; font.pixelSize: 22; color: Theme.textColor("#9d3942") }
                }
                Item { visible: root.social.mediaPreview && root.social.media.state === "voice"; width: parent.width; height: visible ? 45 : 0
                    Row { anchors.centerIn: parent; spacing: 2
                        Repeater { model: root.social.media.levels
                            Rectangle { required property int modelData; required property int index; width: 3; height: 5 + modelData / 8; anchors.verticalCenter: parent.verticalCenter; radius: 2; color: index / Math.max(1,root.social.media.levels.length) <= root.social.media.progress ? Theme.surfaceColor("#ba8d16") : Theme.surfaceColor("#779fa7") }
                        }
                    }
                }
            }
            ListView {
                id: menuList; x: 15; y: menuHeading.y + menuHeading.height + 8
                visible: !root.social.emojiVisible
                width: parent.width - 30; height: parent.height - y - 8; clip: true; spacing: 1
                model: root.social.menu; currentIndex: root.social.menuIndex
                onCurrentIndexChanged: if (currentIndex >= 0) positionViewAtIndex(currentIndex, ListView.Contain)
                delegate: Rectangle {
                    required property string modelData; required property int index
                    objectName: "social-menu-action-" + index
                    width: menuList.width; height: Math.max(30, actionText.implicitHeight + 12); radius: 5
                    color: index === root.social.menuIndex ? Theme.surfaceColor("#fbe6a1") : actionMouse.containsMouse ? Theme.surfaceColor("#eee3f4") : "transparent"
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; id: actionText; x: 9; y: 6; width: parent.width - 18; text: modelData; font.pixelSize: 14; font.family: Theme.displayFamily; wrapMode: Text.Wrap; maximumLineCount: 2; elide: Text.ElideRight; textFormat: Text.PlainText
                        color: modelData.startsWith("Delete") || modelData.startsWith("Leave") || modelData.startsWith("Block") || modelData.startsWith("Remove") ? Theme.textColor("#983e45") : Theme.ink }
                    MouseArea { id: actionMouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.social.selectMenu(index) }
                }
            }
            Column { visible: root.social.emojiVisible; x: 15; y: menuHeading.y + menuHeading.height + 8; width: parent.width - 30; spacing: 4
                Row { width: parent.width
                    Repeater { model: root.social.emojiVisible ? root.social.menu.slice(0,5) : []
                        Rectangle { required property string modelData; required property int index
                            width: 56; height: 40; radius: 7; color: root.social.menuIndex === index ? Theme.surfaceColor("#fbe6a1") : "transparent"
                            Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; anchors.centerIn: parent; text: modelData; font.pixelSize: 22 }
                            MouseArea { anchors.fill: parent; onClicked: root.social.selectMenu(index) }
                        }
                    }
                }
                Rectangle { width: parent.width; height: 30; radius: 5; color: root.social.menuIndex === 5 ? Theme.surfaceColor("#fbe6a1") : "transparent"
                    Text { renderType: typeof Text.CurveRendering === "number" ? Text.CurveRendering : Text.QtRendering; x: 9; anchors.verticalCenter: parent.verticalCenter; text: "More emoji..."; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 14 }
                    MouseArea { anchors.fill: parent; onClicked: root.social.selectMenu(5) }
                }
            }
        }
    }
}
