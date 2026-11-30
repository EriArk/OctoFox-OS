import QtQuick

Item {
    id: root
    required property var shell
    readonly property bool boarding: shell.shipSignInOpen
    readonly property var fluxer: shell.social.account
    readonly property bool connectingProfile: fluxer.state === "connected"
    readonly property bool boardingBusy: connectingProfile
        ? ["restoring","connecting","refreshing","claiming","opening","waiting","signing_out"].includes(shell.backendAccount.loginState)
        : ["authorizing","restoring"].includes(fluxer.state)
    visible: shell.menuOpen || shell.notice.length > 0
    Rectangle {
        anchors.fill: parent
        anchors.topMargin: -Theme.screenBounds.y
        anchors.leftMargin: -Theme.screenBounds.x
        color: Theme.surfaceColor("#70102927")
        visible: !root.shell.downloads.open && !root.shell.scraper.open
    }
    ControlsPanel { anchors.centerIn: parent; width: Math.min(implicitWidth,parent.width-32); height: Math.min(implicitHeight,parent.height-24); shell: root.shell; visible: root.shell.menuOpen && !root.shell.powerMenu && !root.shell.notice.length }
    Rectangle {
        id: powerPopup; objectName: "power-popup"
        visible: root.shell.powerMenu && !root.shell.notice.length
        anchors.centerIn: parent
        width: Math.min(420,parent.width-32)
        height: Math.min(parent.height-24,100+root.shell.menuItems.length*52+(powerError.visible?40:0))
        radius: 18; color: Theme.paper; border.color: Theme.divider
        Text { x:24; y:20; text:"Power"; font.family:Theme.displayFamily; font.pixelSize:26; color:Theme.ink }
        SocialIconButton { anchors.right:parent.right; anchors.rightMargin:18; y:18; glyph:"close"; label:"Back"; onClicked:root.shell.activate(4) }
        Text { x:24; y:56; width:parent.width-48; text:root.shell.powerControl.busy?"Preparing sleep…":"Sleep, restart or shut down"; color:Theme.muted; font.pixelSize:12 }
        ListView {
            id: powerActions; x:20; y:82; width:parent.width-40; height:parent.height-y-(powerError.visible?50:18)
            model:root.shell.menuItems; currentIndex:root.shell.focusIndex; clip:true; keyNavigationEnabled:false
            onCurrentIndexChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,ListView.Contain)
            delegate: ActivityRow {
                required property int index; required property string modelData
                objectName:"menu-"+index; width:powerActions.width; height:52
                flat:true; drillDown:false
                label:index===1?"Keep awake · "+(root.shell.powerControl.keepAwake?"On":"Off"):modelData
                detail:index===1?"Keep downloads running with the lid closed":""
                glyph:["power","sun","power","power","back","close"][index]||"power"
                selected:root.shell.focusIndex===index
                enabled:index>1 || (root.shell.powerControl.available&&!root.shell.powerControl.busy)
                onActivated:root.shell.activate(index)
            }
        }
        Text { id:powerError; x:24; anchors.bottom:parent.bottom; anchors.bottomMargin:14; width:parent.width-48; height:32; visible:text.length>0; text:root.shell.powerControl.error; wrapMode:Text.WordWrap; maximumLineCount:2; elide:Text.ElideRight; font.pixelSize:12; color:Theme.ink }
    }
    // Existing guarded confirmations keep their own surface.
    Rectangle {
        anchors { top: parent.top; right: parent.right; bottom: parent.bottom }
        visible: root.shell.notice.length > 0
        width: root.shell.notice.length > 0 || root.shell.powerMenu ? 376 : 420; color: Theme.chassis
        Panel {
            anchors.fill: parent; anchors.margins: 8
            PageHeader {
                y: 4; compact: true
                title: root.boarding ? "Board your ship" : root.shell.modeConfirmation ? "Before you go" : root.shell.notice.length > 0 ? "OctoFox OS" : root.shell.powerMenu ? "Power" : "System menu"
            }
            MountedPanel {
                x: 9; y: root.shell.powerMenu ? 65 : 48; width: parent.width - 18; height: parent.height - y - 9
                color: Theme.surfaceColor("#d1e0d6")
                visible: root.shell.notice.length === 0
                Column { x: 18; y: 25; width: parent.width-36; spacing: 13
                    Repeater { model: root.shell.powerMenu ? root.shell.menuItems : []
                        CapButton { required property int index; required property string modelData
                            objectName: "menu-"+index; width: parent.width; height: 43; textSize: 18
                            label: modelData; warning: index<2; tint: index<2?Theme.pink:Theme.green
                            selected: root.shell.focusIndex===index; onActivated: root.shell.activate(index)
                        }
                    }
                }
            }

            Text {
                x: 28; y: 88; width: parent.width - 56; visible: root.shell.notice.length > 0 && !root.boarding
                height: parent.height - y - 95
                text: root.shell.notice; wrapMode: Text.WordWrap; color: Theme.ink; font.pixelSize: 19; lineHeight: 1.2
            }
            Column {
                x: 24; y: 62; width: parent.width-48; spacing: 10; visible: root.boarding
                Text { width: parent.width; text: root.shell.notice; wrapMode: Text.WordWrap; font.pixelSize: 16; color: Theme.ink }
                Text {
                    width: parent.width; textFormat: Text.PlainText; wrapMode: Text.WordWrap; color: Theme.muted; font.pixelSize: 14
                    text: root.connectingProfile ? root.shell.backendAccount.detail : root.fluxer.status || ""
                }
                Text { visible: !!root.fluxer.code; text: root.fluxer.code || ""; font.pixelSize: 24; font.bold: true; color: Theme.ink }
                Row {
                    visible: !root.connectingProfile && !root.fluxer.code; spacing: 12
                    Image { width: 76; height: width; source: root.boarding ? "qrc:/setup-qr/social.png" : ""; smooth: false }
                    Text { width: 185; anchors.verticalCenter: parent.verticalCenter; wrapMode: Text.WordWrap; text: "New to Fluxer? Scan to create your account on your phone."; font.pixelSize: 14; color: Theme.ink }
                }
            }
            MountedPanel {
                anchors { bottom: parent.bottom; left: parent.left; right: parent.right; margins: 9 }
                height: 74; color: Theme.surfaceColor("#ccdcd0"); visible: root.shell.notice.length > 0
                CapButton {
                    objectName: "notice-close"
                    x: 18; y: 15; width: root.boarding ? 186 : 160; height: 42
                    enabled: !root.boarding || !root.boardingBusy
                    label: root.boarding ? (root.boardingBusy ? "Connecting…" : root.connectingProfile ? "Retry connection" : "Sign in with Fluxer") : root.shell.modeConfirmation ? "Continue" : "Got it"
                    selected: root.shell.notice.length > 0
                    onActivated: root.shell.activate(0)
                }
                CapButton {
                    anchors.right: parent.right; anchors.rightMargin: 14; y: 15; width: 92; height: 42
                    visible: root.boarding; label: "Back"; onActivated: root.shell.pressButton("B")
                }
            }
        }
    }
    MouseArea { anchors.fill: parent; z: -1 } // Block pointer activation beneath the modal.
}
