import QtQuick
import QtQuick.Window
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var shell
    readonly property var controller: shell.outfits
    readonly property var view: controller.view
    readonly property bool focused: !shell.menuOpen && !shell.keyboard.open
    readonly property bool desktop: Theme.desktopProfile
    readonly property bool roomy: desktop && width >= 865 && height >= 450
    readonly property bool compact: height < 390
    readonly property var selected: view.selected || ({})
    readonly property var review: view.review || ({})
    readonly property color accent: Theme.dark ? "#b9cfa5" : "#527b59"
    property bool pendingAdmire: false
    objectName: "profile-outfits"
    Connections {
        target: root.controller
        function onAdmired() { root.pendingAdmire=true; admireTimer.restart() }
        function onRotateRequested(degrees) { if (portrait.item) portrait.item.yaw+=degrees }
    }
    Timer { id: admireTimer; interval: 180; repeat: true; onTriggered: {
        if (!root.view.previewBusy && portrait.item && portrait.item.ready) {
            if(root.pendingAdmire) portrait.item.admire()
            root.pendingAdmire=false;stop()
        }
    } }

    // Keep the lit frame behind the live preview, outside the 3D scene.
    component FittingMirror: Rectangle {
        id: mirror
        radius: 25; border.color: Theme.rim; border.width: 2
        gradient: Gradient {
            GradientStop { position: 0; color: Theme.chassisTop }
            GradientStop { position: 1; color: Theme.chassisDark }
        }
        Rectangle {
            anchors.fill: parent; anchors.margins: 6; radius: 20; color: "transparent"
            border.color: Qt.alpha(Theme.edgeLight,.38)
        }
        Rectangle {
            id: arch
            anchors.horizontalCenter: parent.horizontalCenter; y: 11
            width: parent.width*.76; height: parent.height-46; radius: Math.min(height*.4,width/2)
            border.width: 3; border.color: Theme.edgeLight
            gradient: Gradient {
                GradientStop { position: 0; color: Theme.dark?"#233f42":"#b7ded3" }
                GradientStop { position: .62; color: Theme.dark?"#37514b":"#f5f6df" }
                GradientStop { position: 1; color: Theme.dark?"#243936":"#e9d7aa" }
            }
            Rectangle {
                anchors.fill: parent; anchors.margins: 7; radius: arch.radius-6
                color: "transparent"; border.color: "#90fffbe4"; border.width: 2
            }
            Repeater {
                model: 6
                Rectangle {
                    required property int index
                    readonly property int row: Math.floor(index/2)
                    width: row===1?6:11; height: width; radius: 1.5; rotation: 45
                    x: arch.width*((index%2 ? .80:.20)+(index%2?1:-1)*(row===1 ? .046:0))-width/2
                    y: arch.height*(.28+row*.135)
                    color: Theme.dark?"#89c3ba":"#fffef4"
                }
            }
        }
        Repeater {
            model: 2
            Column {
                required property int index
                x: mirror.width*(index===0 ? .065:.935)-width/2
                anchors.verticalCenter: parent.verticalCenter
                spacing: Math.max(8,mirror.height*.13-20)
                Repeater {
                    model: 5
                    Rectangle {
                        width: Math.min(23,mirror.height*.084); height: width; radius: width/2
                        color: "#2affa948"
                        Rectangle {
                            anchors.fill: parent; anchors.margins: parent.width*.19; radius: width/2
                            color: Theme.dark?"#ebc885":"#fff6d5"; border.color: "#ecc57a"
                        }
                    }
                }
            }
        }
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter; y: parent.height-45
            width: Math.min(parent.width*.71,parent.width-96); height: 34; radius: 17; color: Theme.chassisFoot
            Rectangle {
                width: parent.width; height: 26; radius: 13; color: Theme.rim; border.color: Theme.edgeLight
                Rectangle { anchors.centerIn: parent; width: parent.width*.48; height: 10; radius: 5; color: Qt.alpha(Theme.chassis,.32) }
            }
        }
    }
    Item {
        id: stage
        width: Math.round(parent.width*(root.desktop ? .414 : .49)); height: parent.height
        ListView {
            id: sets; objectName: "wardrobe-sets"
            width: parent.width; height: 46; orientation: ListView.Horizontal; spacing: 5; clip: true
            Basic.ScrollBar.horizontal: Basic.ScrollBar { visible: root.desktop && sets.contentWidth>sets.width }
            model: root.view.rows.length; currentIndex: root.view.index
            onCurrentIndexChanged: positionViewAtIndex(currentIndex,ListView.Contain)
            delegate: Rectangle {
                required property int index
                readonly property var record: root.view.rows[index]
                width: record.buy ? 42 : root.desktop && root.view.rows.length===4
                    ? Math.min(126,Math.max(89,Math.floor((sets.width-57)/3))) : Math.min(126,sets.width*.44); height: 40; radius: 12
                color: root.desktop ? (index===root.view.index ? Theme.yellow : record.buy ? Theme.green : Theme.selection)
                    : index===root.view.index ? Theme.selection : Theme.surface
                border.width: index===root.view.index ? 2 : 0
                border.color: root.desktop ? (root.focused && root.view.focus===0 ? Theme.focusGlow : Qt.darker(Theme.yellow,1.12))
                    : root.focused && root.view.focus===0 ? Theme.focus : root.accent
                Text { anchors.fill: parent; anchors.margins: 8; text: parent.record.name; textFormat: Text.PlainText; font.bold: root.desktop && index===root.view.index; minimumPixelSize:11; fontSizeMode:root.desktop?Text.HorizontalFit:Text.FixedSize; font.pixelSize: parent.record.buy?23:root.desktop?14:12; color: Theme.ink; elide: Text.ElideRight; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                MouseArea { anchors.fill: parent; onClicked: root.controller.select(index) }
                Accessible.role: Accessible.PageTab; Accessible.name: record.buy?"Add a set":record.name; Accessible.selected: index===root.view.index
            }
        }
        Rectangle {
            x: 0; y: 50; width: parent.width; height: parent.height-y-39; radius: 28
            gradient: Gradient { GradientStop {position:0;color:Theme.dark?"#25332e":"#e7eee2"} GradientStop {position:1;color:Theme.dark?"#18231f":"#f4eee2"} }
            Rectangle { x: parent.width*.13; y: 15; width: parent.width*.74; height: parent.height-48; radius: width/2; color: Theme.dark?"#30443b":"#f8f7ec"; border.width: 3; border.color: Theme.dark?"#45594d":"#d4dec9" }
            Rectangle { width:parent.width*.68;height:24;radius:width/2;anchors.horizontalCenter:parent.horizontalCenter;anchors.bottom:parent.bottom;anchors.bottomMargin:14;color:Theme.dark?"#35493c":"#d2dcc5" }
            Loader { anchors.fill: parent; active: root.desktop; sourceComponent: FittingMirror {} }
            Loader {
                id: portrait; objectName: "wardrobe-preview"; anchors.fill: parent; anchors.topMargin: root.desktop ? 0 : -10; anchors.bottomMargin: root.desktop ? 26 : 10
                active: root.visible && (!root.Window.window || root.Window.window.visible) && !!root.view.preview && root.shell.trainer.avatarRendererAvailable
                source: active?"AvatarPreview3D.qml":""
                onLoaded: {
                    item.modelSource=Qt.binding(function(){return root.view.preview})
                    item.poseHost=root.controller
                    item.closeup=Qt.binding(function(){return root.view.categories[root.view.category].id==="headwear"})
                }
            }
            Text { anchors.centerIn: parent; width: parent.width-30; visible: !portrait.active || !!root.view.previewError; text:root.view.previewError?"Preview unavailable": "Preparing your look...";wrapMode:Text.WordWrap;horizontalAlignment:Text.AlignHCenter;font.pixelSize:12;color:Theme.muted }
            LoadingCover { anchors.fill: portrait; visible: root.view.previewBusy; caption: "Preparing outfit…" }
            Row { anchors.bottom: parent.bottom; anchors.bottomMargin: root.desktop ? 10 : 6; anchors.horizontalCenter:parent.horizontalCenter; spacing:root.desktop ? stage.width-88 : 12
                SocialIconButton { icon:"arrow-left";label:"Rotate left";tint:root.desktop?Theme.green:"transparent";onClicked:if(portrait.item)portrait.item.yaw-=30 }
                SocialIconButton { icon:"arrow-right";label:"Rotate right";tint:root.desktop?Theme.green:"transparent";onClicked:if(portrait.item)portrait.item.yaw+=30 }
            }
        }
        Loader {
            anchors.bottom: parent.bottom; width: parent.width; height: 33; active: root.desktop
            sourceComponent: Row {
                spacing: 6
                Repeater {
                    model: ["Rename","Sync","Admire"]
                    JournalTool {
                        required property string modelData
                        required property int index
                        width: (stage.width-12)/3; height: 33; text: modelData
                        tint: [Theme.blue,Theme.green,Theme.pink][index]
                        marked: root.focused && root.view.focus===5 && root.view.command===index
                        onClicked: root.controller.activate([2,1,3][index])
                    }
                }
            }
        }
        Row { visible: !root.desktop; anchors.bottom:parent.bottom; width:parent.width;spacing:4
            Repeater { model:["Rename","Sync","Admire"]
                delegate: Rectangle {
                    required property string modelData;required property int index
                    width:(stage.width-8)/3;height:32;radius:8;color:root.view.focus===5&&root.view.command===index?Theme.selection:"transparent"
                    border.width:root.focused&&root.view.focus===5&&root.view.command===index?2:0;border.color:Theme.focus
                    Text { anchors.centerIn:parent;text:modelData;font.pixelSize:11;color:root.accent }
                    MouseArea {anchors.fill:parent;onClicked:root.controller.activate(index===0?2:index===1?1:3)}
                }
            }
        }
    }
    Item {
        id: catalogue;x:stage.width+18;width:parent.width-x-categories.width-9;height:parent.height
        Text { id:title;y:2;text:root.view.categories[root.view.category].name;font.family:Theme.displayFamily;font.pixelSize:root.compact?23:28;color:Theme.ink }
        Text { anchors.right:parent.right;y:12;text:root.view.items.length+" items";font.pixelSize:root.desktop?14:11;color:Theme.muted }
        Rectangle {
            visible: root.desktop; y: 40; width: parent.width; height: 2; color: Theme.divider
            Rectangle { width: title.width; height: 3; color: Theme.yellow; radius: 1 }
        }
        GridView {
            id:grid;objectName:"wardrobe-grid";y:44;width:parent.width;height:parent.height-y-126;clip:true
            // The wardrobe controller moves by three items per row.
            cellWidth:width/3;cellHeight:root.desktop?Math.max(82,Math.min(178,Math.floor(height/Math.max(1,Math.min(Math.ceil(count/3),Math.floor(height/125)))))):height/3;
            Basic.ScrollBar.vertical: Basic.ScrollBar { visible: root.desktop && grid.contentHeight>grid.height }
            onCellHeightChanged: if(currentIndex>=0)positionViewAtIndex(currentIndex,GridView.Contain)
            model:root.view.items.length;currentIndex:root.view.item
            onCurrentIndexChanged:positionViewAtIndex(currentIndex,GridView.Contain)
            delegate:Item {
                id:tile;required property int index
                readonly property var record:root.view.items[index]
                objectName:"wardrobe-item-"+record.id
                width:grid.cellWidth;height:grid.cellHeight
                Rectangle {
                    anchors.fill:parent;anchors.margins:4;radius:14
                    color:root.desktop ? Qt.tint(Theme.surface,Qt.alpha(tile.record.equipped?Theme.green:Theme.yellow,tile.record.equipped ? .32:.10))
                        : tile.record.equipped?Theme.surfaceColor("#e1ecdc"):Theme.surfaceColor("#f2f0e7")
                    border.width:tile.index===root.view.item?2:1
                    border.color:tile.index===root.view.item?(root.desktop?Theme.focusGlow:root.focused&&root.view.focus===2?Theme.focus:root.accent):root.desktop&&itemMouse.containsMouse?Theme.rim:Theme.divider
                    Rectangle {
                        visible:root.desktop; anchors.bottom:parent.bottom; anchors.margins:3; anchors.horizontalCenter:parent.horizontalCenter
                        width:parent.width-6; height:23; radius:10
                        color:tile.record.equipped?Theme.green:Qt.alpha(Theme.rim,.16)
                    }
                    Image {anchors.fill:parent;anchors.margins:5;anchors.bottomMargin:root.desktop?24:19;source:tile.record.thumbnail;fillMode:Image.PreserveAspectFit;asynchronous:true}
                    Text {anchors.bottom:parent.bottom;anchors.bottomMargin:root.desktop?7:5;anchors.horizontalCenter:parent.horizontalCenter;width:parent.width-10;text:tile.record.name;textFormat:Text.PlainText;font.pixelSize:root.desktop?13:9;color:Theme.ink;horizontalAlignment:Text.AlignHCenter;elide:Text.ElideRight}
                    Rectangle {visible:tile.record.equipped;anchors.right:parent.right;anchors.top:parent.top;anchors.margins:6;width:19;height:19;radius:10;color:root.accent
                        Text {anchors.centerIn:parent;text:"\u2713";font.pixelSize:12;color:Theme.dark?"#16251b":"#ffffff"}
                    }
                }
                MouseArea {id:itemMouse;hoverEnabled:root.desktop;anchors.fill:parent;onClicked:root.controller.selectItem(index);onDoubleClicked:{root.controller.selectItem(index);root.controller.equip()}}
                Accessible.role:Accessible.ListItem;Accessible.name:record.name;Accessible.selected:record.equipped
            }
        }
        Item { id:wardrobePalette;objectName:"wardrobe-palette";y:grid.y+grid.height+7;width:parent.width;height:51
            Text {visible:!root.view.channel;text:root.view.equippedName==="None"?"Equip an item to choose its colour":root.view.equippedName+" \u00b7 colour";width:parent.width;elide:Text.ElideRight;font.pixelSize:root.desktop?13:10;color:Theme.muted}
            Text {visible:!!root.view.channel;text:root.view.equippedName+" · "+root.view.channel+"   ›   "+(root.view.painting?"Saving…":"Change channel")
                width:parent.width;elide:Text.ElideRight;font.pixelSize:root.desktop?13:11;color:Theme.ink
                MouseArea {anchors.fill:parent;onClicked:root.controller.nextDyeChannel()}
            }
            Row {y:root.desktop?19:16;spacing:2
                Repeater {model:root.view.colours.length
                    delegate:Item {
                        required property int index;readonly property string tone:root.view.colours[index]
                        objectName:"wardrobe-colour-"+index
                        width:Math.min(30,(wardrobePalette.width-2*(root.view.colours.length-1))/Math.max(1,root.view.colours.length));height:32
                        Rectangle {anchors.centerIn:parent;width:parent.width-2;height:width;radius:width/2;color:"transparent";border.width:root.view.colour===parent.tone||root.view.focus===3&&root.view.colourIndex===parent.index?2:0;border.color:root.focused&&root.view.focus===3&&root.view.colourIndex===parent.index?Theme.focus:root.accent}
                        Rectangle {anchors.centerIn:parent;width:parent.width-8;height:width;radius:width/2;color:parent.tone;border.width:1;border.color:Theme.divider}
                        MouseArea {anchors.fill:parent;onClicked:root.controller.chooseColour(index)}
                        Accessible.role:Accessible.RadioButton;Accessible.name:root.view.channel?root.view.dyes[index]:"Colour "+tone;Accessible.checked:root.view.colour===tone
                    }
                }
            }
        }
        Rectangle {
            id:equip
            objectName:"wardrobe-equip";y:wardrobePalette.y+wardrobePalette.height+2;width:parent.width;height:35;radius:12
            readonly property bool removable:root.view.chosen.equipped&&root.view.canRemove
            readonly property bool actionable:!root.view.chosen.equipped||removable
            color:root.desktop?"transparent":Theme.selection;border.width:root.desktop?0:root.focused&&root.view.focus===4?2:1;border.color:root.focused&&root.view.focus===4?Theme.focus:root.accent;opacity:actionable?1:.6
            Text {visible:!root.desktop;anchors.centerIn:parent;text:parent.removable?"Unequip":root.view.chosen.equipped?"Equipped":"Equip";font.pixelSize:13;color:Theme.ink}
            Accessible.role: Accessible.Button
            Accessible.name: removable ? "Unequip" : root.view.chosen.equipped ? "Equipped" : "Equip"
            Accessible.onPressAction: if(actionable)root.controller.equip()
            MouseArea {anchors.fill:parent;enabled:!root.desktop && parent.actionable;onClicked:root.controller.equip()}
            Loader {
                anchors.fill: parent; active: root.desktop
                sourceComponent: JournalTool {
                    text: equip.Accessible.name; tint: equip.actionable ? Theme.yellow : Theme.green
                    marked: root.focused && root.view.focus===4
                    Accessible.ignored:true
                    onClicked: if(equip.actionable)root.controller.equip()
                }
            }
        }
        Text {anchors.bottom:parent.bottom;width:parent.width;maximumLineCount:2;elide:Text.ElideRight;text:root.view.status||"Changes save automatically";textFormat:Text.PlainText;font.pixelSize:root.desktop?11:9;color:Theme.muted;wrapMode:Text.WordWrap}
    }
    Column {
        id:categories;objectName:"wardrobe-categories";anchors.right:parent.right;y:root.desktop?40:38;width:root.roomy?86:root.desktop?72:52;spacing:2
        Repeater {model:root.view.categories.length
            delegate:Rectangle {
                required property int index;readonly property var record:root.view.categories[index]
                objectName:"wardrobe-category-"+record.id
                width:categories.width;height:Math.min(root.desktop?85:46,(root.height-50)/root.view.categories.length-2);radius:12;color:root.desktop ? (root.view.category===index?Theme.green:Qt.alpha(Theme.rim,.10)) : root.view.category===index?Theme.selection:"transparent"
                border.width:root.focused&&root.view.focus===1&&root.view.category===index?2:0;border.color:Theme.focus
                Image {anchors.horizontalCenter:parent.horizontalCenter;y:1;width:root.desktop?54:28;height:Math.max(18,parent.height-(root.desktop?21:15));source:"qrc:/wardrobe/"+(["golf-cap","polo-short-sleeve","golf-shorts","crew-socks","golf-shoes-classic","sundress"])[parent.index]+".png";fillMode:Image.PreserveAspectFit}
                Text {anchors.bottom:parent.bottom;anchors.bottomMargin:2;anchors.horizontalCenter:parent.horizontalCenter;text:parent.record.name;font.pixelSize:root.desktop?12:8;color:Theme.ink}
                MouseArea {anchors.fill:parent;onClicked:root.controller.selectCategory(index)}
                Accessible.role:Accessible.PageTab;Accessible.name:record.name;Accessible.selected:root.view.category===index
            }
        }
    }
    Rectangle {
        anchors.fill:parent;radius:18;color:Theme.surface;visible:!!root.review.id||root.view.conflict;z:5
        MouseArea {anchors.fill:parent}
        Column {anchors.centerIn:parent;width:Math.min(400,parent.width-36);spacing:18
            Text {width:parent.width;text:root.view.conflict?"This set changed elsewhere":"One more favourite look";font.family:Theme.displayFamily;font.pixelSize:26;color:Theme.ink;wrapMode:Text.WordWrap}
            Text {width:parent.width;text:root.view.conflict?"Your changes are safe on this device. Which version would you like to keep?":"A permanent slot for a complete look. "+(root.review.price||0)+" Sparks. Saving and switching are free.";font.pixelSize:13;color:Theme.muted;wrapMode:Text.WordWrap}
            Row {width:parent.width;spacing:10
                Repeater {model:root.view.conflict?["Use synced set","Keep my changes"]:["Back","Buy slot"]
                    delegate:CapButton {required property string modelData;required property int index;width:(parent.width-10)/2;height:38;label:modelData;selected:root.view.command===index;onActivated:root.view.conflict?root.controller.conflict(index===1):root.controller.confirm(index===1)}
                }
            }
        }
    }
}
