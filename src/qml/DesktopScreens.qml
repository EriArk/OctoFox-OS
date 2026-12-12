import QtQuick
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    required property var shell
    readonly property var album: shell.album
    readonly property bool compact: width<920
    property bool sheet: false
    readonly property bool active: shell.profileContentActive && !album.expanded && !album.busy && !album.filtering
    readonly property int columns: Math.max(2,Math.max(3,Math.floor((width-8)/235)))
    readonly property var photos: album.items
    readonly property var rows: {
        const result=[]
        for(let i=0;i<photos.length;++i) {
            const day=photos[i].day||"Date unknown"
            const previous=result[result.length-1]
            if(!previous || previous.day!==day || previous.size===columns)
                result.push({day:day,first:!previous || previous.day!==day,start:i,size:1})
            else previous.size++
        }
        return result
    }
    readonly property int selectedRow: rows.findIndex(row=>album.index>=row.start && album.index<row.start+row.size)
    function kindName(kind) {
        return ({"achievement":"Achievement","photo":"Photo","exit":"Exit"})[kind]||kind
    }
    function reveal() {
        if(sheet && selectedRow>=0)contact.positionViewAtIndex(selectedRow,ListView.Contain)
    }
    onSheetChanged: if(sheet)Qt.callLater(reveal)
    onSelectedRowChanged: Qt.callLater(reveal)
    Connections {
        target: root.shell
        enabled: root.visible
        function onJournalNavigate(command) {
            if(command==="open"){root.album.expanded=true;return}
            if(command==="left" || command==="right") {
                root.album.select(root.album.index+(command==="left"?-1:1));return
            }
            if(!root.sheet || root.album.expanded || root.selectedRow<0)return
            const next=root.rows[root.selectedRow+(command==="up"?-1:1)]
            if(next)root.album.select(next.start+Math.min(next.size-1,root.album.index-root.rows[root.selectedRow].start))
        }
    }
    Row {
        id: bar; width: parent.width; height: 34; spacing: 6; enabled: root.active
        JournalTool { text: "Recent"; tint: Theme.green; width: root.compact?70:92; selected: !root.album.favoritesView; onClicked: if(!selected)root.album.switchLibrary() }
        JournalTool { text: "★ Favorites"; tint: Theme.pink; width: root.compact?100:120; selected: root.album.favoritesView; onClicked: if(!selected)root.album.switchLibrary() }
        JournalFilter {
            objectName:"screens-game"; width: Math.max(75,bar.width-(root.compact?560:740))
            model: root.album.filters; selectedId: root.album.filterId
            onActivated: index=>root.album.chooseFilter(index)
        }
        JournalFilter {
            objectName:"screens-kind"; width: root.compact?115:152
            model: [{id:"",label:"All types"}].concat(root.album.kinds.map(k=>({id:k,label:root.kindName(k)})))
            selectedId: root.album.kind; onActivated: index=>root.album.chooseKind(model[index].id)
        }
        Item { width: root.compact?5:24; height: 1 }
        JournalTool { text:"Album"; width:root.compact?68:88; selected: !root.sheet; onClicked: root.sheet=false }
        JournalTool { objectName:"screens-grid"; text:"Grid"; width:root.compact?54:76; selected: root.sheet; onClicked: root.sheet=true }
        JournalTool {
            tint:Theme.yellow; text:root.album.current.favorite?"★":"☆"; width:38; enabled: !!root.album.count
            Accessible.name: root.album.current.favorite?"Remove favorite":"Add favorite"
            onClicked: root.album.toggleFavorite()
        }
        JournalTool {
            objectName:"screens-full"; tint:Theme.green; text:root.compact?"View":"Full screen"; width:root.compact?62:102
            enabled: !!root.album.count; onClicked: root.album.expanded=true
        }
    }
    Text {
        id: storyLink
        visible: root.shell.profileFocus===5 && !root.shell.achievementPhotoReturn
        anchors.right: parent.right; anchors.rightMargin: 5; y: 40
        font.family: Theme.brandFamily; font.pixelSize: 15; color: Theme.accent
        text: "My Story  ›"
        MouseArea { anchors.fill: parent; anchors.margins: -4; enabled: root.active; onClicked: root.shell.showOverview("summary") }
    }
    Text {
        x: 4; y: 43; width: parent.width-8-(storyLink.visible?storyLink.width+12:0); elide: Text.ElideRight; font.pixelSize: 13; color: Theme.muted
        text: root.album.error || (root.album.busy?"Saving…":root.album.count?
            (root.album.index+1)+" / "+root.album.count+"    ·    "+root.album.current.caption:
            root.album.favoritesView?"Favorites":"Recent photos  ·  Last 100")
        textFormat: Text.PlainText
    }
    Rectangle {
        visible: !root.sheet && root.album.count>0
        y: 66; width: parent.width; height: Math.max(0,parent.height-y-85); radius: 16
        color: Qt.tint(Theme.paper,Qt.alpha(Theme.rim,.10))
        border.color: Qt.alpha(Theme.rim,.27)
        Repeater {
            model: 5
            Rectangle {
                required property int index
                anchors.centerIn: parent; width: Math.max(0,parent.height-93+index*22); height: width; radius: width/2
                color:"transparent"; border.color: Qt.alpha(Theme.rim,.16)
            }
        }
    }
    ScreensAlbum {
        y: 67; width: parent.width; height: parent.height-y; shell: root.shell; embedded: true
        active: (root.active && !root.sheet) || root.album.filtering; visible: !root.sheet || root.album.filtering; z: 2
    }
    ListView {
        id: contact; objectName:"screens-contact-sheet"
        y: 67; width: parent.width; height: parent.height-y; clip: true
        visible: root.sheet; enabled: root.active
        model: root.sheet ? root.rows : []; currentIndex: root.selectedRow
        highlightMoveDuration: 0; boundsBehavior: Flickable.StopAtBounds
        Basic.ScrollBar.vertical: Basic.ScrollBar {}
        delegate: Item {
            id: line; required property var modelData
            width: contact.width-10; height: tiles.y+tiles.height+10
            Text { visible: line.modelData.first; y: 3; text: line.modelData.day; color: Theme.ink; font.pixelSize: 15; font.bold: true }
            Row {
                id: tiles; y: line.modelData.first?29:0; spacing: 9
                Repeater {
                    model: line.modelData.size
                    Rectangle {
                        id: tile; required property int index
                        readonly property int number: line.modelData.start+index
                        readonly property var photo: root.photos[number]||({})
                        width: (line.width+9)/root.columns-9; height: width*.55+35; radius: 9
                        color: number===root.album.index?Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.38)):Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.09))
                        border.width: number===root.album.index?2:1
                        border.color: number===root.album.index?Theme.focusGlow:mouse.containsMouse?Theme.focusGlow:Theme.divider
                        Image {
                            id: thumb; x: 6; y: 6; width: parent.width-12; height: parent.height-35
                            fillMode: Image.PreserveAspectFit; source: tile.photo.source||""; asynchronous: true; sourceSize: Qt.size(480,300)
                            Text { anchors.centerIn: parent; visible: thumb.status===Image.Error; text: "Picture unavailable"; color: Theme.muted }
                        }
                        Text {
                            x: 9; y: parent.height-24; width: parent.width-63; font.pixelSize: 13; color: Theme.ink
                            text: (tile.photo.favorite?"★  ":"")+(tile.photo.game||""); elide: Text.ElideRight; textFormat: Text.PlainText
                        }
                        Text { anchors.right: parent.right; anchors.rightMargin: 9; y: parent.height-23; text: tile.photo.clock||""; font.pixelSize: 12; color: Theme.muted }
                        MouseArea {
                            id: mouse; anchors.fill: parent; hoverEnabled: true
                            onClicked: root.album.select(tile.number)
                            onDoubleClicked: { root.album.select(tile.number);root.album.expanded=true }
                        }
                    }
                }
            }
        }
    }
    Text {
        visible: !root.album.count && !root.album.busy; anchors.centerIn: parent; color: Theme.muted; font.pixelSize: 16
        text: root.album.kind || root.album.filterId?"No photos match these filters.":root.album.favoritesView?
            "Star a photo to keep it here.":"Your captured moments will appear here."
    }
}
