import QtQuick
import QtQuick.Controls

Item {
    id: root
    objectName: "profile-inventory-page"
    required property var shell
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
        height: 29; radius: 5
        color: root.view.control === action ? Theme.selection : Theme.surface
        border.color: root.view.control === action ? Theme.focus : Theme.divider
        opacity: enabled ? 1 : .45
        Text { x: 9; width: parent.width - 18; anchors.verticalCenter: parent.verticalCenter; text: parent.label; textFormat: Text.PlainText; elide: Text.ElideRight; color: Theme.ink; font.pixelSize: 12 }
        MouseArea { anchors.fill: parent; onClicked: root.inventory.control(parent.action) }
        Accessible.role: Accessible.Button; Accessible.name: label
        Accessible.onPressAction: root.inventory.control(action)
    }
    Row {
        id: toolbar; width: parent.width; height: 30; spacing: 7
        Text { width: 90; height: 29; verticalAlignment: Text.AlignVCenter; text: "Inventory"; font.family: Theme.displayFamily; font.pixelSize: 21; color: Theme.ink }
        Tool { objectName: "inventory-search"; width: Theme.desktopLayout ? Math.min(460, Math.max(100, root.width - 421)) : Math.max(100, root.width - 421); action: 0; label: root.view.search || "Search…  R3" }
        Tool { objectName: "inventory-filter"; width: 76; action: 1; label: root.view.filter + " ↻" }
        Tool { objectName: "inventory-sort"; width: 82; action: 2; label: root.view.sort + " ↻" }
        Tool { objectName: "inventory-more"; width: 100; action: 3; label: root.view.loaded + " / " + root.view.total + (root.view.hasMore ? " ↓" : ""); enabled: root.view.hasMore && !root.view.busy; Accessible.name: "Load more items" }
        Tool { objectName: "inventory-refresh"; width: 38; action: 4; label: "↻"; enabled: root.view.connected && !root.view.busy && !root.view.preview; Accessible.name: "Refresh inventory" }
    }
    Item {
        id: sections
        objectName: "inventory-tabs"
        y: toolbar.height + 2; width: grid.width; height: 28

        component Shoulder: Text {
            required property int step
            width: 26; height: parent.height; color: Theme.muted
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
                        width: Math.ceil(label.implicitWidth) + 24; height: sections.height
                        objectName: "inventory-category-" + index
                        Text {
                            id: label; anchors.centerIn: parent; text: parent.modelData
                            color: parent.chosen ? root.accent : Theme.muted
                            font.bold: parent.chosen; font.pixelSize: 13
                        }
                        Rectangle { anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; width: parent.width - 10; height: 2; color: root.accent; visible: parent.chosen }
                        MouseArea { anchors.fill: parent; onClicked: root.inventory.selectCategory(parent.index) }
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
    GridView {
        id: grid; objectName: "inventory-grid"
        y: sections.y + sections.height + 5; width: Theme.desktopLayout ? root.width - Math.min(410, Math.ceil(root.width * .39)) : Math.floor(root.width * .61); height: root.height - y - 42; clip: true
        readonly property int columns: Theme.desktopLayout ? Math.max(6, Theme.fittedColumns(width - 9, 88)) : 6
        readonly property int visibleRows: Theme.desktopLayout ? Math.max(5, Math.floor(height / 74)) : 5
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
        HoverHandler {
            id: gridHover
            readonly property point pointerScenePosition: point.scenePosition
            onPointerScenePositionChanged: {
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
            width: grid.cellWidth - 4; height: grid.cellHeight - 4; radius: 5
            color: chosen ? Theme.selection : Theme.surface
            border.width: chosen ? 2 : 1; border.color: chosen ? Theme.focus : Theme.divider
            Image { anchors.centerIn: parent; width: Math.min(parent.width - 8, parent.height - 4); height: width; source: slot.record.image || ""; fillMode: Image.PreserveAspectFit }
            MenuGlyph { anchors.centerIn: parent; width: Math.min(parent.width - 18, parent.height - 16); height: width; visible: slot.occupied && !slot.record.image; glyph: slot.record.kind === "garment" ? "shirt" : slot.record.icon === "inventory" ? "boxes" : slot.record.icon === "gamepad" ? "game-controller" : slot.record.icon === "map" ? "journey" : slot.record.icon || "boxes"; ink: slot.record.swatch || root.accent }
            Text { anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.margins: 4; text: slot.record.subtitle || ""; textFormat: Text.PlainText; font.pixelSize: 10; color: Theme.ink; style: Text.Outline; styleColor: slot.color }
            Rectangle {
                visible: slot.record.state === "listed"; x: 4; y: 4; width: 16; height: 16; radius: 4; color: Theme.yellow
                MenuGlyph { anchors.centerIn: parent; width: 12; height: 12; glyph: "shop"; ink: "#203c38" }
            }
            MouseArea {
                anchors.fill: parent; enabled: slot.occupied
                onClicked: root.inventory.activate(slot.index)
            }
            Accessible.role: Accessible.Button
            Accessible.name: occupied ? record.title + ", " + record.subtitle + (record.state === "listed" ? ", on sale" : "") : "Empty slot"
            Accessible.onPressAction: if (occupied) root.inventory.activate(index)
        }
    }
    Rectangle { x: grid.width + 5; y: grid.y; width: 1; height: grid.height; color: Theme.divider }
    Item {
        id: inspector; objectName: "inventory-inspector"
        x: grid.width + 17; y: grid.y; width: parent.width - x; height: grid.height
        Column {
            id: empty; objectName: "inventory-empty"; visible: !root.selected.id
            width: parent.width - 8; spacing: 12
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
                Column {
                    width: parent.width; spacing: 3
                    Text { objectName: "inventory-selected-name"; width: parent.width; text: root.selected.title || ""; textFormat: Text.PlainText; font.family: Theme.displayFamily; font.pixelSize: 23; color: Theme.ink; wrapMode: Text.Wrap }
                    Text { width: parent.width; text: (root.selected.game || "") + (root.selected.state === "listed" ? " · On sale" : ""); textFormat: Text.PlainText; font.pixelSize: 11; color: root.accent; elide: Text.ElideRight }
                }
                Flow {
                    width: parent.width; spacing: 5
                    Repeater {
                        model: root.selected.facts || []
                        delegate: Column {
                            required property var modelData
                            width: (detailBody.width - 5) / 2; height: 32; spacing: 2
                            Text { width: parent.width; text: modelData.label; textFormat: Text.PlainText; font.pixelSize: 10; color: Theme.muted; elide: Text.ElideRight }
                            Text { width: parent.width; text: modelData.value; textFormat: Text.PlainText; font.pixelSize: 13; color: Theme.ink; elide: Text.ElideRight }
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
        anchors.bottom: parent.bottom; anchors.bottomMargin: 18; width: parent.width; font.pixelSize: 11; color: root.accent; elide: Text.ElideRight
        text: root.statusText; textFormat: Text.PlainText
    }
    Text {
        anchors.bottom: parent.bottom; width: parent.width; font.pixelSize: 10; color: Theme.muted; elide: Text.ElideRight
        text: (root.view.preview ? "SAMPLE ITEMS · " : "") + "↑↓←→ Select · R3 Search · Select Controls · RS Read · B Profile     |     Transfers / trading unavailable"
    }
}
