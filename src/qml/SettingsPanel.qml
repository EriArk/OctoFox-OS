import QtQuick
import QtQuick.Controls
import QtQuick.Window
Item {
    id: root
    // Keep page changes opaque on the software renderer, including Shape damage.
    layer.enabled: visible && GraphicsInfo.api === GraphicsInfo.Software
    layer.textureSize: Qt.size(Math.ceil(width*Theme.uiScale),Math.ceil(height*Theme.uiScale))
    layer.smooth: true
    readonly property bool desktop: Theme.desktopLayout
    readonly property int sidebar: desktop ? 244 : 181
    Rectangle { anchors.fill: parent; color: root.desktop ? Theme.paper : Theme.surface; radius: root.desktop ? 18 : 0; z: -1 }
    required property var shell
    readonly property var settings: shell.settings
    readonly property bool takesFocus: visible && !shell.menuOpen && !shell.notice.length && !shell.keyboard.open && !shell.libraryTools.open && !shell.scraper.open && !shell.downloads.open
    readonly property string localError: settings.category===4 && shell.trainer.editing ? shell.trainer.error
        : (settings.category===0 || settings.category===6 || settings.category===8 || settings.category===9) && settings.error.length ? settings.error
        : [0,1,5,10].includes(settings.category) ? shell.device.error : ""
    readonly property string statusText: settings.categoryId==="game-input" ? settings.gameInput.title+" / "+(settings.gameInput.status || "Choose a PC or native game. Home is reserved.") : settings.category===4 && shell.trainer.saving || settings.saving ? "Saving..."
        : settings.categoryId==="online-services" ? settings.onlineServiceStatus : localError || (shell.hall.account.open ? shell.hall.account.status : settings.category===8 ? settings.libraryStatus : "")

    Item {
        anchors.fill: parent; anchors.margins: root.desktop ? 18 : 12
        SocialIconButton {
            visible: root.desktop; anchors.right: parent.right; y: 1
            glyph: "back"; label: "Back"; tint: Theme.selection
            onClicked: root.shell.backFromSettings()
        }
        TextField {
            id: pageSearch; objectName: "settings-search"
            topPadding: 5; bottomPadding: 5
            leftPadding: root.desktop ? 36 : 8
            color: Theme.ink; placeholderTextColor: Theme.muted
            background: Rectangle { radius: 10; color: Theme.surface; border.color: pageSearch.activeFocus?Theme.accent:Theme.divider }
            MenuGlyph { x:10; y:8; width:18; height:18; glyph:"search"; ink:Theme.muted; visible: root.desktop }
            visible: Theme.desktopProfile; z:3; anchors.right: parent.right; anchors.rightMargin: root.desktop?46:0; width: Math.min(240,parent.width/3); height:34
            placeholderText:"Search settings"; selectByMouse:true
            onAccepted: if (results.count) { root.settings.selectPage(results.model[0].id); clear(); focus=false }
            Keys.onEscapePressed: { clear(); focus=false }
        }
        Rectangle {
            z:4; anchors.top:pageSearch.bottom; anchors.right:pageSearch.right; width:pageSearch.width
            visible:pageSearch.visible && pageSearch.activeFocus && pageSearch.text.length>0; height:Math.min(240,Math.max(36,results.contentHeight)); color:Theme.paper; border.color:Theme.divider; radius:6
            ListView { id:results; anchors.fill:parent; clip:true; model:root.settings.searchPages(pageSearch.text)
                delegate:ItemDelegate { required property var modelData; width:ListView.view.width; height:36; text:modelData.title; onClicked:{ root.settings.selectPage(modelData.id); pageSearch.clear();pageSearch.focus=false } }
                Label { visible:results.count===0; anchors.centerIn:parent;text:"No matching settings";color:Theme.muted }
            }
        }
        PageHeader { id: heading; compact: true; title: "Settings"; height: root.desktop?50:40; visible: !root.desktop }
        Row { visible:root.desktop; spacing:10; x:8; y:1
            MenuGlyph { y:4; width:26; height:26; glyph:"settings"; ink:Theme.accent }
            Text { text:"Settings"; font.family:Theme.displayFamily; font.pixelSize:27; color:Theme.ink }
        }
        Rectangle {
            y: heading.height; width: parent.width; height: parent.height-y; color: root.desktop?Theme.paper:Theme.surface; radius: 8
            Rectangle { x: root.sidebar; y: 20; width: 1; height: parent.height-40; color: Theme.divider }
            Flickable {
                id: categoriesViewport; x: root.desktop ? 0 : 10; y: 10; width: root.desktop ? root.sidebar-10 : 168; height: parent.height-20; clip: true
                ScrollBar.vertical: SettingsScrollBar { visible: root.desktop && size<1 }
                contentHeight: categoriesColumn.height; boundsBehavior: Flickable.StopAtBounds
                function followFocus() {
                    const top = root.settings.sectionIndex*(root.desktop?60:49)
                    contentY = Math.max(0, Math.min(Math.max(0,contentHeight-height), top < contentY ? top : top+(root.desktop?56:45) > contentY+height ? top+(root.desktop?56:45)-height : contentY))
                }
                onHeightChanged: Qt.callLater(followFocus)
                Connections { target: root.settings; function onChanged() { Qt.callLater(categoriesViewport.followFocus) } }
                Column { id: categoriesColumn; x: 3; spacing: 4
                Repeater { model: root.settings.sections
                    Rectangle {
                        required property int index; required property var modelData
                        objectName: "settings-section-"+modelData.id
                        width: categoriesViewport.width-8; height: root.desktop?56:45; radius: 9
                        readonly property bool selected: root.takesFocus && !root.settings.controlsFocused && root.settings.sectionIndex===index
                        readonly property bool current: root.settings.sectionIndex===index
                        color: selected || (root.desktop && current) ? Theme.selection : sectionHover.hovered ? Qt.alpha(Theme.accent,.08) : "transparent"
                        border.color: root.desktop && selected ? Qt.alpha(Theme.accent,.42) : "transparent"
                        HoverHandler { id: sectionHover; enabled: root.desktop; cursorShape: Qt.PointingHandCursor }
                        Rectangle {
                            visible: root.desktop; x: 10; anchors.verticalCenter: parent.verticalCenter
                            width: 35; height: 35; radius: 12
                            color: [Theme.yellow,Theme.blue,Theme.pink,Theme.green][index%4]
                            MenuGlyph { anchors.centerIn: parent; width: 21; height: 21
                                glyph: ({personalization:"sun",device:"speaker",accounts:"group",games:"game-controller",
                                         software:"boxes",system:"settings",desktop:"desktop"})[modelData.id] || "settings"
                            }
                        }
                        Rectangle { x: 1; y: 13; width: 3; height: 22; radius: 1; color: Theme.accent; visible: root.settings.sectionIndex===index }
                        onSelectedChanged: if(selected && visible) forceActiveFocus(Qt.OtherFocusReason)
                        onVisibleChanged: if(selected && visible) forceActiveFocus(Qt.OtherFocusReason)
                        Component.onCompleted: if(selected && visible) forceActiveFocus(Qt.OtherFocusReason)
                        Text { x: root.desktop?55:14; anchors.verticalCenter: parent.verticalCenter; text: modelData.title; width: parent.width-x-(root.desktop?6:14); wrapMode: Text.WordWrap; color: root.settings.sectionIndex===index ? Theme.ink : Theme.muted; font.pixelSize: 15; font.bold: root.settings.sectionIndex===index }
                        TapHandler { enabled: !root.shell.trainer.editing && !root.shell.hall.account.open && !root.settings.storage.busy && !root.settings.updates.confirming && !root.settings.updates.transitionPending; onTapped: root.settings.selectSection(index) }
                    }
                }
            }
            }
            Item { x: root.sidebar+14; y: root.desktop?52:43; width: parent.width-x-16; height: parent.height-y-8
                Row { y: root.desktop?-50:-39; spacing: 6
                    Repeater { model: root.settings.pages
                        Item { required property var modelData; width: Math.max(64,(root.desktop?parent.parent.width:root.width-243)/Math.max(1,root.settings.pages.length)-6); height: root.desktop ? 44 : 36
                            HoverHandler { id: pageHover; enabled: root.desktop; cursorShape: Qt.PointingHandCursor }
                            Rectangle { anchors.fill:parent; radius: 10; visible:root.desktop
                                color: root.settings.categoryId===modelData.id?Theme.selection:pageHover.hovered?Qt.alpha(Theme.accent,.08):"transparent" }
                            Text { anchors.centerIn: parent; text: modelData.title; width:parent.width; horizontalAlignment:Text.AlignHCenter; wrapMode:root.desktop?Text.Wrap:Text.NoWrap; font.pixelSize: root.desktop?14:13; color: root.settings.categoryId===modelData.id ? Theme.ink : Theme.muted; font.weight: root.settings.categoryId===modelData.id ? Font.DemiBold : Font.Normal }
                            Rectangle { anchors.bottom: parent.bottom; width: parent.width; height: 2; color: Theme.accent; visible: root.settings.categoryId===modelData.id }
                            TapHandler { enabled: !root.shell.trainer.editing && !root.shell.hall.account.open && !root.settings.storage.busy && !root.settings.updates.confirming && !root.settings.updates.transitionPending; onTapped: root.settings.selectPage(modelData.id) }
                        }
                    }
                }
                Connections {
                    target:root.settings
                    function onFormKey(key) { if(root.takesFocus) root.Window.window.navigateForm(root.settings.category>=21 ? linuxForm : desktopForm,key) }
                }
                DesktopSettings { id:desktopForm; anchors.fill:parent; apps:root.shell.apps; page:root.settings.categoryId; visible:root.settings.category>=18 && root.settings.category<=20 }
                LinuxSettings { id:linuxForm; anchors.fill:parent; apps:root.shell.apps; page:root.settings.categoryId; visible:root.settings.category>=21 }
                SystemSettingsPane { anchors.fill: parent; shell: root.shell; visible: root.settings.category===5 && !root.settings.updatesOpen; takesFocus: root.takesFocus && root.settings.controlsFocused }
                UpdatesPane { anchors.fill: parent; flow: root.settings.updates; visible: root.settings.updatesOpen; takesFocus: root.takesFocus && root.settings.controlsFocused }
                GameInputPane { anchors.fill: parent; flow: root.settings.gameInput; takesFocus: visible && root.takesFocus && root.settings.controlsFocused; visible: root.settings.categoryId==="game-input" }
                ControllerSettingsPane { anchors.fill: parent; settings: root.settings; takesFocus: visible && root.takesFocus && root.settings.controlsFocused; visible: root.settings.categoryId==="controller" }
                ScrapeSettingsPane { flat: true; anchors.fill: parent; flow: root.shell.scraper; visible: root.settings.category===14; takesFocus: root.takesFocus && root.settings.controlsFocused }
                CommunicationPane { flat: true; anchors.fill: parent; flow: root.settings.communication; visible: root.settings.category===13; takesFocus: root.takesFocus && root.settings.controlsFocused }
                ClockPane { flat: true; anchors.fill: parent; clock: root.settings.clock; visible: root.settings.category===11; takesFocus: root.takesFocus && root.settings.controlsFocused }
                ConnectionsPane { flat: true; anchors.fill: parent; shell: root.shell; visible: root.settings.category===10 }
                Item {
                    anchors.fill: parent; visible: root.settings.storage.open
                    Text { x: 5; y: 13; text: "Game storage"; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 25 }
                    Text { x: 5; y: 48; width: parent.width-10; text: "Choose where to look for games. Existing files stay in place."; color: Theme.muted; font.pixelSize: 13; wrapMode: Text.WordWrap }
                    StorageChoices { x: 0; y: 75; width: parent.width; height: parent.height-y-43; compact: true; flat: true; flow: root.settings.storage; takesFocus: root.takesFocus && root.settings.controlsFocused }
                    Text { x: 5; y: parent.height-37; width: parent.width-10; height: 33; text: root.settings.storage.busy ? "Preparing your library…" : root.settings.storage.error || root.settings.storage.rows[root.settings.storage.focusIndex]?.path || ""; textFormat: Text.PlainText; color: root.settings.storage.error.length ? Theme.textColor("#853b24") : Theme.muted; font.pixelSize: 12; wrapMode: Text.WrapAnywhere; maximumLineCount: 2; elide: Text.ElideMiddle }
                }
                Flickable {
                    ScrollBar.vertical: SettingsScrollBar {}
                    id: controlsViewport; visible: root.settings.category<18 && !root.settings.updatesOpen && root.settings.category!==5 && root.settings.categoryId!=="controller" && root.settings.categoryId!=="game-input" && root.settings.category!==6 && root.settings.category!==10 && root.settings.category!==11 && root.settings.category!==13 && root.settings.category!==14 && !root.settings.storage.open; x: 0; y: 10
                    width: parent.width; height: Math.max(0,parent.height-y-(root.statusText.length?64:10)); clip: true
                    contentHeight: controlsColumn.height+8; boundsBehavior: Flickable.StopAtBounds
                    function followFocus() {
                        if (!root.settings.controlsFocused) return
                        const index=root.shell.hall.account.open ? root.shell.hall.account.focusIndex : root.shell.trainer.editing ? root.shell.trainer.focusIndex : root.settings.rowFocus
                        const item=controlsRepeater.itemAt(index)
                        if (!item) return
                        const top=item.y, bottom=top+item.height+8
                        contentY=Math.max(0,Math.min(Math.max(0,contentHeight-height),top<contentY?top:bottom>contentY+height?bottom-height:contentY))
                    }
                    onHeightChanged: Qt.callLater(followFocus)
                    onContentHeightChanged: Qt.callLater(followFocus)
                    Connections { target: root.settings; function onChanged() { Qt.callLater(controlsViewport.followFocus) } }
                    Rectangle { x: controlsColumn.x; y: controlsColumn.y; width: controlsColumn.width; height: controlsColumn.height
                        visible: root.desktop && controlsColumn.visible; radius: 13; color:Theme.surface; border.color:Theme.divider }
                    Column { id: controlsColumn; x: 4; y: 4; width: parent.width-12; spacing: 0; visible: root.settings.categoryId!=="controller" && root.settings.categoryId!=="game-input" && root.settings.category!==6 && root.settings.category!==10 && root.settings.category!==11 && root.settings.category!==13 && root.settings.category!==14 && !root.settings.storage.open
                    // Rebuilt delegates have y=0 until the positioner's polish
                    // pass. Follow the controller's row after final geometry.
                    onPositioningComplete: controlsViewport.followFocus()
                    Repeater { id: controlsRepeater; model: root.shell.hall.account.open ? root.shell.hall.account.rows.map(r => ({title: r.label, detail: r.detail, kind: r.enabled ? "action" : "unavailable"})) : root.shell.trainer.editing ? root.shell.trainer.editRows : root.settings.controls
                        onItemAdded: Qt.callLater(controlsViewport.followFocus)
                        SettingsRow {
                            grouped: root.desktop
                            required property int index; required property var modelData
                            objectName: (root.shell.hall.account.open ? "achievement-account-" : "settings-control-")+index; width: parent.width; height: implicitHeight
                            title: root.settings.category===4 && !root.shell.trainer.editing && !root.shell.hall.account.open && index===0 ? (root.shell.trainer.exists ? "Edit Trainer" : "Create Trainer") : root.settings.category===4 && !root.shell.trainer.editing && !root.shell.hall.account.open && index===2 && root.shell.sampleLibrary ? "Preview registration & PIN" : modelData.title
                            detail: root.settings.category===0 && index===3 && root.settings.displayProfile==="auto"
                                ? "Auto · " + ({tv:"TV",handheld:"Handheld",desktop:"Desktop"})[Theme.effectiveDisplayProfile]
                                : root.settings.category===0 && index===4 ? modelData.detail + (root.shell.settings.displayDensity(Screen.width,Screen.height,100000,100000,Theme.effectiveDisplayProfile,root.settings.interfaceScale) > Theme.uiScale+.001 ? " · Limited by window" : "") : root.settings.category===4 && !root.shell.trainer.editing && !root.shell.hall.account.open && index===0 ? (root.shell.trainer.profile.name || "Give your journey a name") : root.settings.category===4 && !root.shell.trainer.editing && !root.shell.hall.account.open && index===2 && root.shell.sampleLibrary ? "Development preview only" : modelData.detail || ""
                            kind: root.settings.category===4 && !root.shell.trainer.editing && !root.shell.hall.account.open && index===2 && root.shell.sampleLibrary ? "action" : modelData.kind
                            checked: modelData.checked !== undefined ? !!modelData.checked : root.settings.category===9 ? root.settings.readOnlySaves : root.settings.category===8 ? root.settings.worldEditing : root.settings.category===2 ? root.settings.videoPreviews : root.settings.reducedMotion
                            level: kind==="volume" ? root.shell.device.rows[0].level : kind==="brightness" ? root.shell.device.rows[1].level : -1
                            muted: kind==="volume" && root.shell.device.rows[0].muted
                            selected: root.takesFocus && root.settings.controlsFocused && (root.shell.hall.account.open ? root.shell.hall.account.focusIndex : root.shell.trainer.editing ? root.shell.trainer.focusIndex : root.settings.rowFocus)===index
                            onActivated: { if(root.shell.trainer.editing || root.shell.hall.account.open) root.shell.activate(index); else root.settings.activateRow(index) }
                            onAdjustmentRequested: direction => { if(root.settings.category===0 && index===0) root.settings.cycleAppearance(direction); else root.settings.adjustDisplay(index,direction) }
                            onLevelRequested: value => root.shell.device.setQuickLevel(kind==="volume"?0:1,value)
                        }
                    }
                }
                }
                Item { anchors.fill: parent; visible: root.settings.category===6
                Flickable { id: creditsViewport; x: 4; y: 8; width: parent.width-8; height: Math.max(0,parent.height-y-(root.statusText.length?64:8)); contentHeight: creditsText.height; clip: true; boundsBehavior: Flickable.StopAtBounds
                ScrollBar.vertical: SettingsScrollBar {}
                function followFocus() {
                    if (!root.settings.controlsFocused || root.settings.category!==6) return
                    const item=communityLinks.itemAt(root.settings.rowFocus)
                    if (!item) return
                    contentY=Math.max(0,Math.min(Math.max(0,contentHeight-height),item.y<contentY?item.y:item.y+item.height>contentY+height?item.y+item.height-height:contentY))
                }
                onHeightChanged: Qt.callLater(followFocus)
                Connections { target: root.settings; function onChanged() { Qt.callLater(creditsViewport.followFocus) } }
                Column { id: creditsText; spacing: 12; width: parent.width
                    onPositioningComplete: creditsViewport.followFocus()
                    Repeater { id: communityLinks; model: root.settings.category===6?root.settings.controls:[]
                        SettingsRow { required property int index; required property var modelData
                            objectName: index===0?"credits-website":"credits-discord"
                            width: parent.width; title: modelData.title; detail: modelData.detail
                            selected: root.takesFocus && root.settings.controlsFocused && root.settings.rowFocus===index
                            onActivated: root.settings.activateRow(index)
                        }
                    }
                    Text { width: parent.width; wrapMode: Text.WordWrap; text: "Original creature and achievement art"; color: Theme.ink; font.pixelSize: 18; font.bold: true }
                    Text { text: "OctoFox OS contributors"; color: Theme.ink; font.pixelSize: 18 }
                    Text { text: "GNU General Public License 3.0 or later"; color: Theme.muted; font.pixelSize: 14 }
                    Text { width: parent.width; text: "Cuboid creatures, animations and abstract league medallions are drawn from original geometry. Game names and progress identities remain separate from their artwork."; color: Theme.muted; font.pixelSize: 14; wrapMode: Text.WordWrap; lineHeight: 1.2 }
                }
                }

                }
                Text {
                    objectName: "settings-status"
                    visible: !root.settings.updatesOpen && root.settings.category!==5 && root.settings.categoryId!=="controller" && root.settings.categoryId!=="game-input" && root.settings.category!==10 && root.settings.category!==11 && root.settings.category!==13 && root.settings.category!==14 && !root.settings.storage.open
                    x: 5; y: parent.height-58; width: parent.width-10; height: 52
                    text: root.statusText; textFormat: Text.PlainText
                    font.pixelSize: 14; color: root.localError.length ? Theme.textColor("#853b24") : Theme.muted
                    wrapMode: Text.WordWrap; maximumLineCount: 3; elide: Text.ElideRight
                }
            }
        }
    }
}
