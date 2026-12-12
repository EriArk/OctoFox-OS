import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic as Basic

Item {
    id: root
    objectName: "profile-inventory-page"
    required property var shell
    readonly property bool desktop: Theme.desktopProfile
    readonly property bool wide: desktop && width>=930
    readonly property var inventory: shell.inventory
    readonly property var view: inventory.view
    readonly property var selected: view.selected || ({})
    readonly property color accent: Theme.dark ? "#a6e0c9" : "#356f60"
    readonly property string statusText: view.preview ? "SAMPLE ITEMS" : view.busy ? "Loading inventory…" : view.message ||
        (view.state === "signed_out" ? "Sign in to OctoFox OS in Settings → Accounts to view your items." :
         view.state === "offline" ? "Reconnect your OctoFox OS account to load your inventory." :
         view.state === "ready" ? (view.hasMore ? "Search and filters apply to loaded items. Load more to see the rest." : "Inventory up to date.") : "Inventory is being prepared.")
    enabled: shell.profileContentActive

    component Tool: Rectangle {
        required property int action
        required property string label
        height: root.desktop ? 36 : 29; radius: 6
        color: root.view.control === action ? Theme.selection : Theme.surface
        border.color: root.view.control === action ? Theme.focus : Theme.divider
        opacity: enabled || (root.desktop && action===3) ? 1 : .45
        Text { x: 9; width: parent.width - 18; anchors.verticalCenter: parent.verticalCenter; text: parent.label; textFormat: Text.PlainText; elide: Text.ElideRight; color: Theme.ink; font.pixelSize: root.desktop ? 14 : 12; horizontalAlignment: root.desktop ? Text.AlignHCenter : Text.AlignLeft }
        MouseArea { anchors.fill: parent; onClicked: { if(root.desktop)root.forceActiveFocus();root.inventory.control(parent.action) } }
        Accessible.role: Accessible.Button; Accessible.name: label
        Accessible.onPressAction: root.inventory.control(action)
    }
    Shortcut {
        sequence: "Ctrl+F"; enabled: root.desktop && root.visible && root.enabled
        onActivated: { query.forceActiveFocus(); query.selectAll() }
    }
    Shortcut {
        sequence: "Escape"; enabled: root.desktop && query.activeFocus && root.visible && root.enabled
        onActivated: { root.inventory.clearSearch(); root.forceActiveFocus() }
    }
    Row {
        id: toolbar; width: parent.width; height: root.desktop ? 36 : 30; spacing: 7
        Text { visible: !root.desktop; width: 90; height: 29; verticalAlignment: Text.AlignVCenter; text: "Inventory"; font.family: Theme.displayFamily; font.pixelSize: 21; color: Theme.ink }
        Tool { visible: !root.desktop; objectName: "inventory-search"; width: Math.max(100, root.width - 421); action: 0; label: root.view.search || "Search…  R3" }
        Basic.TextField {
            id: query; visible: root.desktop; objectName: "inventory-search"
            width: Math.max(72,toolbar.width-condition.width-order.width-load.width-refresh.width-28); height: 36
            maximumLength: 64; selectByMouse: true; leftPadding: 35; rightPadding: 32
            placeholderText: root.view.hasMore ? "Search loaded items…" : "Search items…"
            color: Theme.ink; placeholderTextColor: Theme.muted; font.pixelSize: 14
            Accessible.name: placeholderText
            readonly property string search: root.view.search
            onSearchChanged: if(text!==search)text=search
            Component.onCompleted: text=search
            onTextEdited: root.inventory.filterText(text)
            Keys.onReturnPressed: event => { event.accepted=true; Qt.callLater(() => root.forceActiveFocus()) }
            Keys.onEnterPressed: event => { event.accepted=true; Qt.callLater(() => root.forceActiveFocus()) }
            background: Rectangle { radius: 7; color: Theme.surface; border.color: query.activeFocus ? root.accent : root.view.control===0 ? Theme.focusGlow : Theme.divider }
            MenuGlyph { x: 10; y: 9; width: 17; height: 17; glyph: "search"; ink: Theme.muted }
            MenuGlyph {
                anchors.right: parent.right; anchors.rightMargin: 9; y: 9; width: 18; height: 18
                visible: !!query.text; glyph: "close"; ink: Theme.muted
                Accessible.role: Accessible.Button; Accessible.name: "Clear search"
                Accessible.onPressAction: root.inventory.clearSearch()
                MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: root.inventory.clearSearch() }
            }
        }
        Tool { id: condition; objectName: "inventory-filter"; width: root.desktop ? (root.wide ? 138 : 96) : 76; action: 1; label: (root.wide && root.view.filter==="All" ? "All states" : root.view.filter) + " ↻" }
        Tool { id: order; objectName: "inventory-sort"; width: root.desktop ? (root.wide ? 169 : 108) : 82; action: 2; label: (root.wide && root.view.sort==="Recent" ? "Received order" : root.view.sort) + " ↻" }
        Tool { id: load; objectName: "inventory-more"; width: root.desktop ? (root.wide ? 203 : 125) : 100; action: 3; label: root.view.loaded + " / " + root.view.total + (root.view.hasMore ? (root.wide ? "   Load more ↓" : " ↓") : root.wide ? " items loaded" : ""); enabled: root.view.hasMore && !root.view.busy; Accessible.name: "Load more items" }
        Tool { id: refresh; objectName: "inventory-refresh"; width: 38; action: 4; label: "↻"; enabled: root.view.connected && !root.view.busy && !root.view.preview; Accessible.name: "Refresh inventory" }
    }
    Item {
        id: sections
        objectName: "inventory-tabs"
        y: toolbar.height + (root.desktop ? 8 : 2); width: root.desktop ? root.width : grid.width; height: root.desktop ? 35 : 28

        component Shoulder: Text {
            required property int step
            visible: !root.desktop || tabs.width>sections.width; width: visible ? 26 : 0; height: parent.height; color: Theme.muted
            text: step < 0 ? "L2" : "R2"
            horizontalAlignment: step < 0 ? Text.AlignLeft : Text.AlignRight
            verticalAlignment: Text.AlignVCenter; font.bold: true; font.pixelSize: 11
            function advance() {
                const count = root.view.categories.length
                root.inventory.selectCategory((root.view.category + step + count) % count)
            }
            MouseArea { anchors.fill: parent; onClicked: parent.advance() }
            Accessible.role: Accessible.Button
            Accessible.name: step < 0 ? "Previous category" : "Next category"
            Accessible.onPressAction: advance()
        }
        Shoulder { id: prevTab; anchors.left: parent.left; step: -1 }
        Shoulder { id: nextTab; anchors.right: parent.right; step: 1 }
        Flickable {
            id: strip
            anchors.left: prevTab.right; anchors.right: nextTab.left; height: parent.height
            contentWidth: tabs.width; contentHeight: height; clip: true
            boundsBehavior: Flickable.StopAtBounds; flickableDirection: Flickable.HorizontalFlick
            readonly property int category: root.view.category
            function reveal() {
                const item = labels.itemAt(category)
                if (!item || !width) return
                const margin = 20
                const end = item.x + item.width + margin - width
                contentX = Math.max(0, Math.min(contentWidth - width, Math.max(end, Math.min(contentX, item.x - margin))))
            }
            onCategoryChanged: Qt.callLater(reveal)
            onWidthChanged: Qt.callLater(reveal)
            onContentWidthChanged: Qt.callLater(reveal)
            Row {
                id: tabs; height: parent.height
                Repeater {
                    id: labels; model: root.view.categories
                    delegate: Item {
                        required property int index
                        required property string modelData
                        readonly property bool chosen: index === strip.category
                        width: Math.max(Math.ceil(label.implicitWidth)+24,root.desktop ? Math.floor(sections.width/root.view.categories.length) : 0); height: sections.height
                        id: tab
                        Loader {
                            active: root.desktop
                            width: parent.width-5; height: parent.height
                            sourceComponent: JournalTool {
                                text: tab.modelData; selected: tab.chosen
                                tint: Qt.tint(Theme.surface,Qt.alpha(Theme.rim,Theme.dark ? .70:.23))
                                labelSize: root.wide?14:13
                                Accessible.ignored: true
                                onClicked: {root.forceActiveFocus();root.inventory.selectCategory(tab.index)}
                            }
                        }
                        objectName: "inventory-category-" + index
                        Text {
                            id: label; visible: !root.desktop; anchors.centerIn: parent; text: parent.modelData
                            color: parent.chosen ? root.accent : Theme.muted
                            font.bold: parent.chosen; font.pixelSize: root.desktop ? 14 : 13
                        }
                        Rectangle { anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; width: parent.width - 10; height: 2; color: root.accent; visible: !root.desktop && parent.chosen }
                        MouseArea { anchors.fill: parent; enabled: !root.desktop; onClicked: root.inventory.selectCategory(parent.index) }
                        Accessible.role: Accessible.PageTab; Accessible.name: modelData; Accessible.selected: chosen
                        Accessible.onPressAction: root.inventory.selectCategory(index)
                    }
                }
            }
        }
        Rectangle {
            anchors.right: strip.right; width: 20; height: parent.height; visible: !strip.atXEnd
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Qt.alpha(Theme.paper, 0) }
                GradientStop { position: 1; color: Theme.paper }
            }
        }
        Rectangle {
            anchors.left: strip.left; width: 16; height: parent.height; visible: !strip.atXBeginning
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Theme.paper }
                GradientStop { position: 1; color: Qt.alpha(Theme.paper, 0) }
            }
        }
    }
    component Artwork: Item {
        id: art
        required property var record
            Image { id: image; anchors.centerIn: parent; width: Math.min(parent.width - 8, parent.height - 4); height: width; source: art.record.image || ""; fillMode: Image.PreserveAspectFit }
            MenuGlyph { anchors.centerIn: parent; width: Math.min(parent.width - 18, parent.height - 16); height: width; visible: !!art.record.id && (!art.record.image || (root.desktop && image.status===Image.Error)); glyph: art.record.kind === "garment" ? "shirt" : art.record.icon === "inventory" ? "boxes" : art.record.icon === "gamepad" ? "game-controller" : art.record.icon === "map" ? "journey" : art.record.icon || "boxes"; ink: art.record.swatch || root.accent }
    }
    GridView {
        id: grid; objectName: "inventory-grid"
        y: sections.y + sections.height + (root.desktop ? 12 : 5); width: root.wide ? root.width - Math.ceil(root.width * .34) : Math.floor(root.width * .61); height: root.height - y - (root.desktop ? 35 : 42); clip: true
        readonly property int columns: root.wide ? Math.max(7, Math.floor((width-9)/92)) : 6
        readonly property int visibleRows: root.wide ? Math.max(5, Math.floor(height / 82)) : 5
        Binding { target: root.inventory; property: "gridColumns"; value: grid.columns }
        model: Math.max(columns * visibleRows, root.view.items.length)
        cellWidth: (width - 9) / columns; cellHeight: height / visibleRows
        currentIndex: root.view.index
        boundsBehavior: Flickable.StopAtBounds
        ScrollBar.vertical: ScrollBar { policy: grid.contentHeight > grid.height + 1 ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff }
        function revealSelection() {
            if (visible && currentIndex >= 0) positionViewAtIndex(currentIndex, GridView.Contain)
        }
        onCurrentIndexChanged: revealSelection()
        onCountChanged: Qt.callLater(revealSelection)
        onCellWidthChanged: Qt.callLater(revealSelection)
        onCellHeightChanged: Qt.callLater(revealSelection)
        // A resize can synthesize a hover as the grid moves under a resting
        // pointer. Keep the inspected ID through the layout change.
        Timer { id: settling; interval: 120 }
        onWidthChanged: if(root.desktop)settling.restart()
        onHeightChanged: if(root.desktop)settling.restart()
        HoverHandler {
            id: gridHover
            readonly property point pointerScenePosition: point.scenePosition
            onPointerScenePositionChanged: {
                if (settling.running) return
                const position = grid.mapFromItem(null, pointerScenePosition.x, pointerScenePosition.y)
                if (position.x >= 0 && position.x < grid.width && position.y >= 0 && position.y < grid.height)
                    root.inventory.activate(grid.indexAt(position.x + grid.contentX, position.y + grid.contentY))
            }
        }
        delegate: Rectangle {
            id: slot
            required property int index
            readonly property var record: root.view.items[index] || ({})
            readonly property bool occupied: !!record.id
            readonly property bool chosen: occupied && index === root.view.index
            objectName: "inventory-slot-" + index
            width: grid.cellWidth - 4; height: grid.cellHeight - 4; radius: root.desktop ? 10 : 5
            color: root.desktop ? (chosen ? Qt.tint(Theme.paper,Qt.alpha(Theme.yellow,.42))
                : !occupied ? Qt.alpha(Theme.rim,.06)
                : Qt.tint(Theme.surface,Qt.alpha(Theme.rim,.10))) : chosen ? Theme.selection : Theme.surface
            border.width: chosen ? 2 : 1
            border.color: chosen ? (root.desktop?Theme.focusGlow:Theme.focus) : Theme.divider
            Rectangle {
                visible: root.desktop && slot.occupied
                anchors.horizontalCenter: parent.horizontalCenter; y: 3; width: parent.width-13; height: 2; radius: 1
                color: Qt.alpha(Theme.paper,.92)
            }
            Artwork {
                anchors.fill: parent; anchors.margins: root.desktop ? 3 : 0
                anchors.bottomMargin: root.desktop && slot.height>61 ? 11 : 0
                record: slot.record
            }
            Rectangle {
                visible: root.desktop && !!slot.record.equipped; width: 18; height: 18; radius: 9; x: parent.width-22; y: 4; color: root.accent
                Text { anchors.centerIn: parent; text: "✓"; color: Theme.paper }
            }
            Text { anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.margins: root.desktop ? 5 : 4; text: slot.record.subtitle || (root.desktop && slot.record.level ? "Lv. "+slot.record.level : ""); textFormat: Text.PlainText; width: root.desktop ? Math.min(implicitWidth,parent.width-9) : implicitWidth; elide:Text.ElideRight
                font.pixelSize: root.wide?11:10; color: Theme.ink; style: Text.Outline; styleColor: slot.color }
            Rectangle {
                visible: slot.record.state === "listed"; x: 4; y: 4; width: 16; height: 16; radius: 4; color: Theme.yellow
                MenuGlyph { anchors.centerIn: parent; width: 12; height: 12; glyph: "shop"; ink: "#203c38" }
            }
            MouseArea {
                anchors.fill: parent; enabled: slot.occupied
                onClicked: { if (root.desktop)root.forceActiveFocus(); root.inventory.activate(slot.index) }
            }
            Accessible.role: Accessible.Button
            Accessible.name: occupied ? record.title + ", " + record.subtitle + (record.state === "listed" ? ", on sale" : "") : "Empty slot"
            Accessible.onPressAction: if (occupied) root.inventory.activate(index)
        }
    }
    Rectangle {
        visible: root.desktop; x: grid.width+6; y: grid.y; width: parent.width-x; height: grid.height
        radius: 15; color: Qt.tint(Theme.surface,Qt.alpha(Theme.green,.14)); border.color: Theme.divider
    }
    Rectangle { visible: !root.desktop; x: grid.width + 5; y: grid.y; width: 1; height: grid.height; color: Theme.divider }
    Item {
        id: inspector; objectName: "inventory-inspector"
        x: grid.width + 17; y: grid.y+(root.desktop?12:0); width: parent.width - x-(root.desktop?9:0); height: grid.height-(root.desktop?23:0)
        Column {
            id: empty; objectName: "inventory-empty"; visible: !root.selected.id
            width: parent.width - 8; spacing: root.desktop && inspector.height<235 ? 5 : 12
            Text { width: parent.width; text: root.view.busy ? "Loading inventory" : root.view.loaded ? (root.view.category && !root.view.search && root.view.filter === "All" && !root.view.hasMore ? "No items in " + root.view.categories[root.view.category] : "No matches") : root.view.state === "ready" ? "Your inventory is empty" : root.view.state === "signed_out" ? "Your profile inventory" : "Inventory unavailable"; wrapMode: Text.WordWrap; font.family: Theme.displayFamily; font.pixelSize: 22; color: Theme.ink }
            Text { width: parent.width; text: root.view.busy || root.view.message ? root.statusText : root.view.loaded ? (root.view.search || root.view.filter !== "All" ? "Try another name or filter." : "Choose another tab to see your items.") : root.view.state === "ready" ? "Collectibles from supported games will appear here. You won't need your own bazaar." : root.statusText; textFormat: Text.PlainText; wrapMode: Text.WordWrap; font.pixelSize: 13; color: Theme.muted }
            CapButton { objectName: "inventory-clear-search"; visible: !!root.view.search; width: 150; height: 30; label: "Clear search"; textSize: 12; onActivated: root.inventory.clearSearch() }
        }
        Flickable {
            id: details; objectName: "inventory-details"; width: parent.width; height: parent.height - 43
            visible: !!root.selected.id; contentWidth: width; contentHeight: detailBody.height; clip: true
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar { policy: details.contentHeight > details.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff }
            Connections { target: root.inventory; function onScrollRequested(delta) { details.contentY = Math.max(0, Math.min(details.contentY + delta, details.contentHeight - details.height)) } }
            property string selectedId: root.selected.id || ""
            onSelectedIdChanged: contentY = 0
            Column {
                id: detailBody; width: parent.width - 10; spacing: 8
                Rectangle {
                    objectName: "inventory-selected-art"; visible: root.desktop
                    width: parent.width; height: Math.max(72, Math.min(155,details.height*.35)); radius: 10
                    gradient: Gradient {
                        GradientStop { position: 0; color: Qt.tint(Theme.selection,Qt.alpha(Theme.blue,.68)) }
                        GradientStop { position: 1; color: Qt.tint(Theme.paper,Qt.alpha(Theme.green,.55)) }
                    }
                    Rectangle {
                        anchors.fill: parent; anchors.margins: 4; radius: 8; color: "transparent"
                        border.color: Qt.alpha(Theme.paper,.65)
                    }
                    Repeater {
                        model: root.desktop ? 3 : 0
                        Rectangle {
                            required property int index
                            anchors.centerIn: parent; height: parent.height*(.64+index*.13); width: height
                            radius: width/2; color: index===0?Qt.alpha(Theme.paper,.45):"transparent"
                            border.color: Qt.alpha(Theme.accent,.17)
                        }
                    }
                    Repeater {
                        model: root.desktop ? 6 : 0
                        Rectangle {
                            required property int index
                            width: index%3===1?10:6; height: width; radius: 1; rotation: 45
                            x: (index<3 ? .17:.83)*parent.width+(index%3===1?0:index<3?13:-13)-width/2
                            y: (.28+index%3*.20)*parent.height
                            color: index%3===1?Theme.yellow:Theme.paper
                        }
                    }
                    Artwork { anchors.fill: parent; anchors.margins: 5; record: root.selected }
                }
                Column {
                    width: parent.width; spacing: 3
                    Text { objectName: "inventory-selected-name"; horizontalAlignment:root.desktop?Text.AlignHCenter:Text.AlignLeft; width: parent.width; text: root.selected.title || ""; textFormat: Text.PlainText; font.family: Theme.displayFamily; font.pixelSize: 23; color: Theme.ink; wrapMode: Text.Wrap }
                    Text { width: parent.width; horizontalAlignment:root.desktop?Text.AlignHCenter:Text.AlignLeft; text: (root.selected.game || "") + (root.selected.state === "listed" ? " · On sale" : root.desktop && root.selected.equipped ? " · Equipped" : root.desktop && root.selected.state==="stored" ? " · Stored" : ""); textFormat: Text.PlainText; font.pixelSize: root.desktop?13:11; color: root.accent; elide: Text.ElideRight }
                }
                Flow {
                    width: parent.width; spacing: root.wide ? 8 : 5
                    Repeater {
                        model: root.selected.facts || []
                        delegate: Column {
                            required property var modelData
                            width: (detailBody.width - (root.wide ? 8 : 5)) / 2; spacing: 2; height: root.desktop ? implicitHeight : 32
                            Text { width: parent.width; text: modelData.label; textFormat: Text.PlainText; font.pixelSize: root.wide?12:10; color: Theme.muted; elide: Text.ElideRight }
                            Text { width: parent.width; text: modelData.value; textFormat: Text.PlainText; wrapMode: root.desktop ? Text.Wrap : Text.NoWrap; font.pixelSize: root.wide?15:13; color: Theme.ink; elide: Text.ElideRight }
                        }
                    }
                }
                Text { text: "MOVES"; visible: (root.selected.moves || []).length > 0; font.pixelSize: 10; font.bold: true; color: root.accent }
                Flow {
                    width: parent.width; spacing: 5
                    Repeater { model: root.selected.moves || []; delegate: Text { required property string modelData; width: (detailBody.width - 5) / 2; text: modelData; textFormat: Text.PlainText; font.pixelSize: 12; color: Theme.ink; elide: Text.ElideRight } }
                }
            }
        }
        Row {
            visible: !!root.selected.id; anchors.bottom: parent.bottom; width: parent.width; height: 33; spacing: 6
            Repeater {
                model: ["To game", root.selected.state === "listed" ? "Withdraw" : "List for sale"]
                delegate: Rectangle {
                    required property string modelData
                    width: (inspector.width - 6) / 2; height: 30; radius: 5; color: Theme.surface; border.color: Theme.divider; opacity: .5
                    Text { anchors.centerIn: parent; text: modelData; font.pixelSize: 12; color: Theme.ink }
                    Accessible.role: Accessible.Button; Accessible.name: modelData + ", not available yet"; Accessible.ignored: false
                    enabled: false
                }
            }
        }
    }
    Text {
        anchors.bottom: parent.bottom; anchors.bottomMargin: root.desktop ? 6 : 18; width: parent.width-(root.desktop?203:0); font.pixelSize: root.desktop?12:11; color: root.accent; elide: Text.ElideRight
        text: root.statusText; textFormat: Text.PlainText
    }
    Text {
        anchors.bottom: parent.bottom; anchors.bottomMargin: root.desktop?6:0; width: parent.width; horizontalAlignment: root.desktop ? Text.AlignRight : Text.AlignLeft; font.pixelSize: root.desktop?11:10; color: Theme.muted; elide: Text.ElideRight
        text: root.desktop ? "Transfers / trading unavailable" : (root.view.preview ? "SAMPLE ITEMS · " : "") + "↑↓←→ Select · R3 Search · Select Controls · RS Read · B Profile     |     Transfers / trading unavailable"
    }
}
