import QtQuick
import QtQuick.Controls

Item {
    id: root
    required property var flow
    readonly property bool desktop: Theme.desktopLayout
    readonly property var project: flow.project
    readonly property var releases: project.releases || []
    readonly property var release: releases[0] || ({})
    readonly property var screenshots: project.screenshots || []
    readonly property string selectedImage: screenshots[flow.screenshotIndex] || project.hero || ""
    readonly property color accent: flow.current.color || Theme.rim
    function compatibilityText() {
        return release.compatibility === "supported" ? "Supported" : release.compatibility === "incompatible" ? "Not compatible" : "Not tested"
    }
    function sizeText(bytes) { return bytes < 0 || bytes === undefined ? "" : bytes < 1048576 ? Math.ceil(bytes/1024)+" KB" : (bytes/1048576).toFixed(bytes<104857600 ? 1 : 0)+" MB" }
    property var pointerTarget: null
    signal showFull()
    readonly property bool compact: Theme.desktopLayout && !!pointerTarget && !flow.actionsOpen && flow.detailOpen
    readonly property bool wrongProject: compact && project.id!==pointerTarget.id
    onWrongProjectChanged: if (wrongProject) Qt.callLater(function() {
        if (root.wrongProject) root.flow.closeDetail()
    })
    PointerCard {
        visible: root.compact && !root.wrongProject
        origin: visible ? mapFromItem(null,root.pointerTarget.origin.x,root.pointerTarget.origin.y) : Qt.point(0,0)
        title: root.project.title || "Crates"; subtitle: [root.project.creator,root.project.installedVersion].filter(Boolean).join(" · ")
        artwork: root.project.hero || root.screenshots[0] || ""; glyph: "boxes"; tint: Theme.blue
        actions: {
            if (!visible) return []
            const actions=[{id:"details",label:"Project details",glyph:"info"}]
            if (root.flow.primaryEnabled) actions.unshift({id:"primary",label:root.flow.primaryLabel,
                glyph:root.project.installedVersion && !root.project.updateAvailable?"play":"download"})
            if (root.flow.canRemove) actions.push({id:"manage",label:"Manage installation",glyph:"settings"})
            return actions
        }
        onDismissed: root.flow.closeDetail()
        onChosen: action => {
            if (!root.compact || root.project.id!==root.pointerTarget.id) { root.flow.closeDetail(); return }
            root.showFull()
            if (action.id==="primary" && root.flow.primaryEnabled) root.flow.primary()
            if (action.id==="manage" && root.flow.canRemove) root.flow.showActions()
        }
    }
    Rectangle { anchors.fill: parent; visible: !root.compact; color: Qt.alpha(Theme.ink,.36) }
    // Leave the shared L1/R1 and L2/R2 touch targets reachable while browsing details.
    MouseArea { visible: !root.compact; x: 0; y: Theme.contentTopInset-4; width: parent.width; height: parent.height-y; onClicked: root.flow.closeDetail() }
    Item {
        id: card; visible: !root.compact; objectName: "crates-project-popup"
        anchors.horizontalCenter: parent.horizontalCenter
        width: root.desktop ? Math.min(1190,parent.width*.87) : Math.min(770,parent.width*.88)
        height: root.desktop ? Math.min(695,parent.height-Theme.contentTopInset-Theme.adventureTabHeight-18) : Math.min(374,parent.height-Theme.contentTopInset-18)
        y: root.desktop ? Math.max(12,(parent.height-height+Theme.contentTopInset-Theme.adventureTabHeight)/2)
                        : Math.max(Theme.contentTopInset+4,(parent.height-height)/2)
        Rectangle { x: 3; y: 6; width: parent.width; height: parent.height; radius: 19; color: Theme.surfaceColor("#50302232") }
        Rectangle { anchors.fill: parent; radius: 18; color: Theme.chassis; border.color: Theme.rim; border.width: 2 }
        Rectangle {
            anchors.fill: parent; anchors.margins: 7; radius: 12; border.color: Theme.surfaceColor("#b0ffffff")
            gradient: Gradient { GradientStop { position: 0; color: Theme.paper } GradientStop { position: 1; color: Qt.tint(Theme.paper,Qt.alpha(root.accent,.13)) } }
        }
        MouseArea { anchors.fill: parent }
        Text {
            id: desktopTitle; visible: root.desktop; x: 25; y: 16; width: parent.width-80
            text: root.project.title || ""; font.family: Theme.displayFamily; font.pixelSize: 26
            color: Theme.ink; textFormat: Text.PlainText; elide: Text.ElideRight
        }
        Rectangle {
            id: footer; visible: root.desktop
            x: 20; y: parent.height-87; width: parent.width-40; height: 66; radius: 11
            color: Theme.surface; border.color: Theme.divider
            Row {
                x: 15; anchors.verticalCenter: parent.verticalCenter
                width: parent.width-(info.width+20)
                Repeater {
                    model: [
                        {name:root.project.busy ? "Progress" : "Latest package",
                         value:root.project.busy ? root.project.job.detail : root.release.version || "No package yet"},
                        {name:"Architecture", value:root.release.architecture || "—"},
                        {name:"Compatibility",value:root.release.version ? root.compatibilityText() : "Not verified"},
                        {name:"Size",value:root.sizeText(root.release.sizeBytes) || "—"}
                    ]
                    Column {
                        required property var modelData
                        required property int index
                        width: parent.width*[.32,.24,.27,.17][index]; spacing: 4
                        Text { width: parent.width-5; text: modelData.name; font.pixelSize: 12; color: Theme.muted; elide: Text.ElideRight }
                        Text { width: parent.width-5; text: modelData.value || "…"; textFormat: Text.PlainText
                            font.pixelSize: 14; color: Theme.ink; elide: Text.ElideRight }
                    }
                }
            }
            ProgressBar {
                x: 14; y: parent.height-10; width: parent.width-28
                visible: !!root.project.busy
                indeterminate: !!root.project.busy && root.project.job.progress===undefined
                value: root.project.job?.progress || 0
            }
        }
        Text {
            objectName: "crates-project-close"; x: parent.width-38; y: 9; width: 25; height: 28
            text: "×"; font.pixelSize: 27; horizontalAlignment: Text.AlignHCenter; color: Theme.ink
            MouseArea { anchors.fill: parent; onClicked: root.flow.closeDetail(); cursorShape: Qt.PointingHandCursor }
        }
        Item {
            id: gallery; x: 22; y: root.desktop ? 58 : 27
            width: (card.width-65)*(root.desktop ? .56 : .52)
            height: root.desktop ? footer.y-y-14 : card.height-52
            Rectangle { id: photo; width: parent.width; height: root.screenshots.length>1 ? (root.desktop ? parent.height-Math.min(95,parent.height*.24) : parent.height*.71) : parent.height
                radius: 9; color: Theme.paper; border.color: Qt.alpha(Theme.rim,.65)
                CratesProjectArt { anchors.fill: parent; anchors.margins: 5; source: root.selectedImage; kind: root.project.kind || "game"; accent: root.accent; crop: false }
                MouseArea {
                    objectName: "desktop-crate-image"
                    visible: root.desktop && !!root.selectedImage
                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                    onClicked: root.flow.expanded=true
                    Accessible.role: Accessible.Button; Accessible.name: "View fullscreen"
                    Accessible.onPressAction: root.flow.expanded=true
                    Rectangle {
                        anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.margins: 14
                        width: 32; height: 32; radius: 8; color: Theme.paper
                        Text { anchors.centerIn: parent; text: "⛶"; color: Theme.ink; font.pixelSize: 22 }
                    }
                }
                Text { anchors.horizontalCenter: parent.horizontalCenter; anchors.bottom: parent.bottom; anchors.bottomMargin: 16; visible: !root.selectedImage
                    text: "No screenshots yet"; color: Theme.muted; font.pixelSize: 12 }
            }
            ListView {
                id: strip; x: 0; y: photo.height+9; width: parent.width; height: parent.height-y
                visible: root.screenshots.length>1; orientation: ListView.Horizontal; spacing: 8; clip: true
                boundsBehavior: Flickable.StopAtBounds; model: root.screenshots
                currentIndex: root.flow.screenshotIndex
                onCurrentIndexChanged: positionViewAtIndex(currentIndex,ListView.Contain)
                delegate: Rectangle {
                    required property string modelData; required property int index
                    width: root.desktop ? Math.min(strip.width/3-7,strip.height*1.75) : (strip.width-8)/2; height: strip.height-2; radius: 6; color: Theme.paper
                    border.width: 2; border.color: index===root.flow.screenshotIndex ? Theme.focusGlow : Qt.alpha(Theme.rim,.6)
                    CratesProjectArt { anchors.fill: parent; anchors.margins: 4; source: modelData; accent: root.accent }
                    MouseArea { anchors.fill: parent; onClicked: root.flow.selectScreenshot(index) }
                }
            }
        }
        Item {
            id: info; x: gallery.x+gallery.width+21; y: root.desktop ? gallery.y : 30; width: card.width-x-(root.desktop ? 34 : 26); height: card.height-y-(root.desktop ? 35 : 24)
            Text { id: title; visible: !root.desktop; width: parent.width-17; height: Math.min(58,implicitHeight); text: root.project.title || ""; textFormat: Text.PlainText
                font.family: Theme.displayFamily; font.pixelSize: 24; maximumLineCount: 2; wrapMode: Text.WordWrap; elide: Text.ElideRight; color: Theme.ink }
            Text { id: creator; y: root.desktop ? 0 : title.height+3; width: parent.width; text: root.project.creator ? "by "+root.project.creator : ""; font.bold: root.desktop; textFormat: Text.PlainText; elide: Text.ElideRight; color: Theme.muted; font.pixelSize: 13 }
            Text { y: creator.y+22; width: parent.width; text: (root.project.kind === "module" ? "OctoFox OS module" : root.project.kind === "app" ? "Application" : "Game")+(root.project.license ? " · "+root.project.license : ""); elide: Text.ElideRight; color: Theme.muted; font.pixelSize: 12 }
            Flickable {
                id: description; y: creator.y+47; width: parent.width; height: root.desktop ? gallery.height-y : metadata.y-y-10; clip: true
                contentHeight: body.height; boundsBehavior: Flickable.StopAtBounds
                ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
                Column {
                    id: body; width: description.width-7; spacing: 12
                    Text { visible: root.desktop; text: "About the project"; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: 20 }
                    Text { width: parent.width; text: root.project.description || root.project.summary || ""; textFormat: Text.PlainText; wrapMode: Text.WordWrap; font.pixelSize: root.desktop ? 16 : 14; color: Theme.ink }
                    Text { visible: root.desktop && !!root.project.installedVersion; text: "Installed · "+root.project.installedVersion
                        width: parent.width; wrapMode: Text.Wrap; textFormat: Text.PlainText; color: Theme.muted }
                    Text { visible: root.desktop && !!text; text: root.release.notes || ""
                        width: parent.width; wrapMode: Text.Wrap; textFormat: Text.PlainText; color: Theme.muted }
                    Text { visible: text.length>0; width: parent.width; text: root.release.compatibilityNote || ""; textFormat: Text.PlainText; wrapMode: Text.WordWrap; color: Theme.muted; font.pixelSize: 12 }
                }
                Connections { target: root.flow; function onDetailScrollRequested(delta) { const target=description; target.contentY=Math.max(0,Math.min(target.contentHeight-target.height,target.contentY+delta)) } }
            }
            Column {
                id: metadata; visible: !root.desktop; anchors.bottom: parent.bottom; anchors.bottomMargin: 50; width: parent.width; spacing: 5
                Rectangle { width: parent.width; height: 1; color: Qt.alpha(Theme.rim,.5) }
                Text { width: parent.width; text: root.project.busy ? root.project.job.detail : root.project.installedVersion ? "Installed · "+root.project.installedVersion : root.release.version ? "Version "+root.release.version+(root.release.channel ? " · "+root.release.channel : "") : "No Crates package yet"; textFormat: Text.PlainText; elide: Text.ElideRight; color: Theme.ink; font.pixelSize: 13 }
                Text { width: parent.width; text: (root.release.architecture ? root.release.architecture+" · " : "")+root.compatibilityText(); textFormat: Text.PlainText; elide: Text.ElideRight; color: root.release.compatibility === "incompatible" ? Theme.textColor("#984b51") : Theme.muted; font.pixelSize: 13 }
                Text { visible: text.length>0; text: root.sizeText(root.release.sizeBytes); color: Theme.muted; font.pixelSize: 12 }
            }
            CapButton { objectName: "crates-primary"; anchors.left: parent.left; anchors.bottom: parent.bottom; width: parent.width-(root.project.installedVersion ? 44 : 0); height: 36
                label: root.flow.primaryLabel; enabled: root.flow.primaryEnabled && !root.flow.actionsOpen; textSize: 15; centered: true; claimsFocus: false; tint: Theme.green
                onActivated: root.flow.primary() }
            CapButton { objectName: "crates-remove"; anchors.right: parent.right; anchors.bottom: parent.bottom; width: 36; height: 36
                Accessible.name: "Remove"; claimsFocus: false; tint: "#da686d"
                visible: !!root.project.installedVersion; enabled: root.flow.canRemove; onActivated: root.flow.showActions()
                FilesIcon { anchors.centerIn: parent; width: 23; height: 23; kind: "user-trash" }
            }
            Rectangle {
                anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.bottomMargin: 45
                objectName: "crates-confirmation"
                width: Math.min(parent.width,280); height: 81+root.flow.actions.length*45
                visible: root.flow.actionsOpen; color: Theme.paper; radius: 10; border.width: 1; border.color: Theme.rim
                MouseArea { anchors.fill: parent }
                Text { x: 8; y: 6; text: root.flow.removePrompt ? "Remove this project?" : "Install anyway?"; font.family: Theme.displayFamily; font.pixelSize: 20; color: Theme.ink }
                Text { x: 8; y: 36; width: parent.width-16; text: root.flow.removePrompt ? "Your saves and data will be kept." : "This release is not tested on your device."; wrapMode: Text.WordWrap; font.pixelSize: 12; color: Theme.muted }
                Text { anchors.right: parent.right; anchors.rightMargin: 10; y: 8; text: "×"; font.pixelSize: 22; color: Theme.muted
                    MouseArea { anchors.fill: parent; anchors.margins: -4; onClicked: root.flow.showActions() } }
                Column { x: 8; y: 73; width: parent.width-16; spacing: 9
                    Repeater { model: root.flow.actions
                        CapButton { required property var modelData; required property int index
                            width: parent.width; height: 36; label: modelData.label; textSize: 13; claimsFocus: false
                            tint: modelData.id.indexOf("remove")>=0 ? Theme.pink : Theme.blue
                            selected: index===root.flow.actionIndex; onActivated: root.flow.activateAction(index)
                        }
                    }
                }
            }
        }
    }
    Loader {
        anchors.fill: parent; anchors.margins: 6
        anchors.topMargin: Theme.brandHeight+Theme.screenBevel-Theme.screenTop
        anchors.bottomMargin: Theme.adventureTabHeight+4
        active: root.desktop && root.flow.expanded
        sourceComponent: Rectangle {
            color: "#101c21"; radius: 12
            Image { anchors.fill: parent; anchors.margins: 10; source: root.selectedImage; fillMode: Image.PreserveAspectFit }
            MouseArea { anchors.fill: parent; onClicked: root.flow.expanded=false }
            Rectangle {
                anchors.right: parent.right; anchors.rightMargin: 12; y: 12
                width: 35; height: 35; radius: 18; color: Theme.paper
                SocialIconButton { anchors.centerIn: parent; icon: "x"; label: "Close image"
                    onClicked: root.flow.expanded=false }
            }
            Row {
                visible: root.screenshots.length>1; anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom; anchors.bottomMargin: 15; spacing: 8
                Repeater {
                    model: root.screenshots
                    Rectangle {
                        required property int index; required property string modelData
                        width: 80; height: 50; radius: 6; color: Theme.paper
                        border.color: root.flow.screenshotIndex===index ? Theme.focusGlow : Theme.divider; border.width: 2
                        Image { anchors.fill: parent; anchors.margins: 4; source: modelData; fillMode: Image.PreserveAspectFit }
                        TapHandler { onTapped: root.flow.selectScreenshot(index) }
                    }
                }
            }
        }
    }
}
