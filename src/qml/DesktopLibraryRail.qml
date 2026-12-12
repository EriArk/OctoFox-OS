import QtQuick
import QtQuick.Controls as C
import "PlatformThemes.js" as Platforms

Rectangle {
    id:rail
    required property var shell
    required property bool folded
    signal toggleFold()
    property int cursor: -1
    readonly property var links: cursor<0 ? [foldButton] : [foldButton].concat(
        Array.from(items.children).filter(c=>c instanceof Link),
        Array.from(actions.children).filter(c=>c instanceof Link))
    readonly property var focusedLink: cursor<0 ? null : links[Math.min(links.length-1,cursor)]
    function step(direction) {
        cursor=Math.max(0,Math.min(links.length-1,cursor+direction))
        const item=focusedLink
        if (!item || item.parent!==items) return
        const bottom=item.y+item.height
        scroll.contentY=Math.max(0,Math.min(item.y,Math.max(scroll.contentY,bottom-scroll.height)))
    }
    readonly property var library:shell.multiverse
    radius:12; color:Theme.surface; border.color:Theme.divider

    component Section: Text {
        x:10; width:parent.width-20; height:rail.folded ? 6 : 28; visible:!rail.folded; verticalAlignment:Text.AlignBottom
        font.pixelSize:13; font.weight:Font.DemiBold; color:Theme.muted
    }
    component Link: Rectangle {
        id:link
        required property string title
        required property string glyph
        property string art:""
        property string count:""
        property bool chosen:false
        signal activated()
        function run() { activated() }
        border.color:rail.focusedLink===link ? Theme.focusGlow : "transparent"
        border.width:2
        width:parent.width; height:34; radius:7
        color:chosen ? Theme.selection : hover.hovered ? Qt.alpha(Theme.accent,.08) : "transparent"
        HoverHandler {id:hover; cursorShape:Qt.PointingHandCursor}
        C.ToolTip.visible: rail.folded && hover.hovered
        C.ToolTip.text: title
        C.ToolTip.delay: 300
        MenuGlyph { x:10; anchors.verticalCenter:parent.verticalCenter; width:18; height:18; glyph:link.glyph; visible:artIcon.status!==Image.Ready }
        Image {id:artIcon; x:7; anchors.verticalCenter:parent.verticalCenter; width:24; height:24; source:link.art; fillMode:Image.PreserveAspectFit}
        Text { visible:!rail.folded; x:36; width:Math.max(0,parent.width-x-counter.width-15); anchors.verticalCenter:parent.verticalCenter; text:link.title
            font.family:Theme.displayFamily; font.pixelSize:15; color:Theme.ink; elide:Text.ElideRight }
        Text { id:counter; visible:!rail.folded; anchors.right:parent.right; anchors.rightMargin:9; anchors.verticalCenter:parent.verticalCenter
            text:link.count; font.pixelSize:12; color:Theme.muted }
        Accessible.role:Accessible.Button; Accessible.name:title; Accessible.onPressAction:activated()
        TapHandler {onTapped:link.activated()}
    }
    Rectangle {
        id:foldButton; objectName:"desktop-library-fold"
        function run() { rail.toggleFold() }
        border.color:rail.focusedLink===foldButton ? Theme.focusGlow : "transparent"; border.width:2
        anchors.right:parent.right; anchors.rightMargin:10; y:8; width:36; height:32; radius:9
        color: foldHover.hovered ? Theme.selection : Theme.paper
        Text { anchors.centerIn:parent; text:rail.folded ? "›" : "‹"; color:Theme.ink; font.pixelSize:24 }
        HoverHandler {id:foldHover; cursorShape:Qt.PointingHandCursor}
        TapHandler {onTapped:rail.toggleFold()}
        Accessible.role:Accessible.Button; Accessible.name:rail.folded ? "Expand library" : "Collapse library"
        Accessible.onPressAction:rail.toggleFold()
    }
    Text { visible:!rail.folded; x:17; y:13; text:"Library"; font.family:Theme.displayFamily; font.pixelSize:23; color:Theme.ink }
    Flickable {
        id:scroll; x:8; y:48; width:parent.width-16; height:Math.max(30,actions.y-y-8)
        clip:true; contentHeight:items.height; boundsBehavior:Flickable.StopAtBounds; C.ScrollBar.vertical:C.ScrollBar{}
        Column {
            id:items; width:scroll.width; spacing:2
            Link {title:"All games"; glyph:"game-controller"; chosen:rail.library.collection==="multiverse" && rail.library.systemId==="_all"; onActivated:rail.shell.openGamesRootItem("library","_all")}
            Section {text:"Collections"}
            Repeater { model:rail.shell.gamesCollections
                Link { required property var modelData; title:modelData.name; art:modelData.art || ""; glyph:"folder"; count:String(modelData.count)
                    objectName: "library-collection-"+modelData.id
                    DesktopShortcut {
                        controller: modelData.id.startsWith("user:") && !modelData.dynamic ? rail.shell.collectionManager : null
                        itemId: modelData.id; collection: true
                    }
                    chosen:rail.library.collection===modelData.id; onActivated:rail.shell.openGamesRootItem("collections",modelData.id) }
            }
            Link {title:"New collection"; glyph:"plus"; onActivated:rail.shell.openGamesRootItem("collections","_create")}
            Section {text:"Platforms"}
            Repeater { model:rail.shell.gamesPlatforms
                Link {required property var modelData; title:modelData.name; art:Platforms.photo(modelData.id); glyph:"desktop"; count:String(modelData.count)
                    chosen:rail.library.collection==="multiverse" && rail.library.systemId===modelData.id; onActivated:rail.shell.openGamesRootItem("platforms",modelData.id) }
            }
        }
    }
    Column {
        id:actions; anchors.bottom:parent.bottom; anchors.bottomMargin:7; x:8; width:parent.width-16; spacing:2
        Rectangle {width:parent.width; height:1; color:Theme.divider}
        Link {title:"Emulators"; glyph:"game-controller"; onActivated:rail.shell.openEmulators()}
        Link {title:"Import ROM"; glyph:"download"; onActivated:{rail.shell.openGamesRootItem("library","_all"); rail.shell.importRom()} }
    }
}
