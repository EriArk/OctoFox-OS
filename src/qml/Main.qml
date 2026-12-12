import QtQuick
import QtQuick.Window
import QtQuick.Controls as Controls
import QtQuick.Shapes

Window {
    id: window
    objectName: "trainer-window"
    width: 960; height: 540
    minimumWidth: 800; minimumHeight: 450
    visible: true
    title: "OctoFox OS"
    function navigateForm(panel, key) {
        if (!panel || !panel.visible) return
        const active = window.activeFocusItem
        function inside(item) {
            for (let p=item; p; p=p.parent) if (p===panel) return true
            return false
        }
        if (inside(active) && (active.popup && active.popup.visible || key!==Qt.Key_Down && key!==Qt.Key_Up)) {
            controllerInput.forwardControlKey(active,key)
            return
        }
        const forward = key!==Qt.Key_Up
        const start = inside(active) ? active : panel
        let firstFocus = null
        let next = start.nextItemInFocusChain(forward)
        while (next && next!==start) {
            if (inside(next) && next.activeFocusOnTab && next.visible && next.enabled) {
                next.forceActiveFocus(Qt.TabFocusReason)
                return
            }
            const after = next.nextItemInFocusChain(forward)
            if (after===next || next===panel && start!==panel) break
            // A panel need not itself be in the tab chain.
            if (next===firstFocus) break
            if (!firstFocus) firstFocus=next
            next=after
        }
    }
    property bool controllerHints: false
    property bool managingWindows: false
    readonly property bool inWorkspace: shell.primaryId === "apps" && shell.appsFace === "workspace"
    readonly property string desktopMode: shell.apps.workspace.mode || ""
    // Use the same resolved profile as the shell, including manual overrides and docking.
    readonly property string windowProfile: desktopMode && shell.apps.ready ? effectiveDisplayProfile : ""
    onWindowProfileChanged: {
        if (windowProfile) shell.apps.windowAction("profile", "", windowProfile)
    }
    onDesktopModeChanged: {
        if (desktopMode === "workspace" && effectiveDisplayProfile === "desktop" && !inWorkspace)
            shell.apps.windowAction("hide")
    }
    onInWorkspaceChanged: {
        managingWindows = false
        if (desktopSurface.available && shell.apps.workspace.mode === "workspace")
            shell.apps.windowAction(inWorkspace ? "restore" : "hide")
        Qt.callLater(updateDesktopSurface)
    }
    readonly property bool desktopRaised: !shell.apps.workspace.systemDialog && (trayPopup.visible || calendar.visible || shell.serviceOpen || shell.libraryTools.open || shell.menuOpen || shell.homeMenuOpen || shell.quickAppsOpen || shell.drawerOpen || shell.notice.length > 0 || managingWindows || shell.keyboard.open || shell.apps.menu.length > 0)
    // Match native edges to the same logical inset as the QML page viewport.
    readonly property int sideReservation: Theme.screenBounds.x + Theme.panelInset
    readonly property int bottomReservation: Theme.desktopProfile
        ? Theme.bottomEdge + Theme.adventureTabHeight + Theme.panelInset : Theme.footerHeight + 32
    readonly property int topReservation: Theme.screenTop + screen.pageTopInset + Theme.panelInset
        + (inWorkspace ? workspacePage.stripHeight : 0)
    onBottomReservationChanged: Qt.callLater(updateDesktopSurface)
    onTopReservationChanged: Qt.callLater(updateDesktopSurface)
    onSideReservationChanged: Qt.callLater(updateDesktopSurface)
    function updateDesktopSurface() {
        if (desktopSurface.available)
            desktopSurface.update(desktopRaised, Qt.size(Math.ceil(topReservation*uiScale),
                Math.ceil(bottomReservation*uiScale)), Math.ceil(sideReservation*uiScale))
    }
    onDesktopRaisedChanged: updateDesktopSurface()
    onUiScaleChanged: Qt.callLater(updateDesktopSurface)
    Component.onCompleted: updateDesktopSurface()
    color: Theme.chassisDark
    readonly property bool inventoryOpen: shell.service === "profile" && shell.profileRoute === "inventory"
    function openNotificationsAt(footer) { shell.openNotifications() }
    // Gamescope can mask the panel identity. Native Wayland exposes the current output.
    readonly property bool smallInternalPanel: /^(DSI|eDP|LVDS)/i.test(Screen.name)
        && Screen.pixelDensity > 0 && Math.hypot(Screen.width, Screen.height) / Screen.pixelDensity <= 235
    readonly property string effectiveDisplayProfile: {
        if (shell.settings.displayProfile !== "auto") return shell.settings.displayProfile
        if (sessionHandheldDisplay) {
            if (gamescopeOutput.external >= 0) return gamescopeOutput.external ? "tv" : "handheld"
            if (/^(HDMI|DP-|DisplayPort)/i.test(Screen.name)) return "tv"
            if (/^(DSI|eDP|LVDS)/i.test(Screen.name)) return "handheld"
            return sessionDockedAtBoot ? "tv" : "handheld"
        }
        return smallInternalPanel ? "handheld" : "desktop"
    }
    readonly property real uiScale: shell.settings.displayDensity(Screen.width, Screen.height,
        width, height, effectiveDisplayProfile, shell.settings.interfaceScale)
    Binding { target: controllerInput; property: "pointerMode"; value: !shell.social.incomingCall.id && (filesPane.takesFocus || browserPane.takesFocus) && (!adventureLaunch.active || adventureLaunch.minimized) && !sessionState.blocked }
    Binding { target: controllerInput; property: "nativeKeyboard"; value: (window.activeFocusItem && window.activeFocusItem.inputMethodComposing !== undefined && !shell.keyboard.live) || (!shell.social.incomingCall.id && !browserPane.popup && !browserPane.siteDialog && (browserPane.typing || (browserPane.takesFocus && !browserPane.toolsFocused))) }
    Binding { target: controllerInput; property: "browserMode"; value: !shell.social.incomingCall.id && browserPane.takesFocus }
    MarketCheckoutWindow { account: shell.backendAccount }
    RadialInputWindow { flow: shell.settings.gameInput; bridge: radialOverlay; permitted: adventureLaunch.active && !adventureLaunch.minimized && !sessionState.blocked && !adventureExitPresentation.visible }
    AppControlsWindow { id: appControls; flow: shell.apps; bridge: appsOverlay }
    ShipHomeWindow { flow: shell.apps; visible: appControls.aboard && shell.apps.controlsOpen }
    ExternalKeyboardWindow { keyboard: externalKeyboard; bridge: keyboardOverlay }
    AdventureExitWindow {
        presentation: adventureExitPresentation
        width: window.width; height: window.height
        x: window.x; y: window.y
    }
    InvitationBadge {
        bridge: invitationOverlay
        players: playerOverlay
        playing: adventureLaunch.active && !adventureLaunch.minimized
        permitted: !sessionState.blocked && !adventureExitPresentation.visible && !adventureExitPresentation.capturing
    }
    AchievementCelebrationWindow {
        celebration: achievementCelebration
        bridge: achievementOverlay
        permitted: adventureLaunch.active && !adventureLaunch.minimized && !sessionState.blocked
            && !adventureExitPresentation.visible && !adventureExitPresentation.capturing
    }
    Binding { target: Theme; property: "themeId"; value: shell.settings.theme }
    Binding { target: Theme; property: "controller"; value: controllerInput }
    Binding { target: Theme; property: "reducedMotion"; value: shell.settings.reducedMotion }
    Binding { target: Theme; property: "effectiveDisplayProfile"; value: window.effectiveDisplayProfile }
    Binding { target: Theme; property: "uiScale"; value: window.uiScale }
    Binding { target: Theme; property: "viewportWidth"; value: window.width / window.uiScale }
    Binding { target: Theme; property: "viewportHeight"; value: window.height / window.uiScale }
    Binding { target: shell.social; property: "surfaceAvailable"; value: !sessionState.blocked && ((window.active && (!adventureLaunch.active || adventureLaunch.minimized) && shell.unobstructed) || (playerOverlay.chatOpen && playerOverlay.conversationReady && adventureExitPresentation.ready)) }
    Binding { target: shell.social; property: "conversationVisible"; value: playerOverlay.chatOpen && playerOverlay.conversationReady || (shell.socialActive && !shell.serviceOpen
            && (shell.socialSurface === "chats" || shell.socialSurface === "communities" || shell.social.lobbyChatVisible)) }
    Binding { target: shell.social; property: "gameActive"; value: adventureLaunch.active }
    Connections {
        target: adventureLaunch
        function onChanged() {
            if (adventureLaunch.active && !adventureLaunch.minimized && shell.social.stream.active)
                shell.social.streamAction("stop-watch")
        }
    }
    onClosing: function(close) { close.accepted = false; sessionState.requestExit() }
    Connections {
        target: controllerInput
        function onObservedAction(action, fromController) { window.controllerHints=fromController }
        function onConfirmPressed() {
            const control = window.activeFocusItem;
            if (control && typeof control.pressFeedback === "function") control.pressFeedback();
        }
    }
    Item {
        id: viewport
        objectName: "viewport"
        anchors.centerIn: parent
        width: Theme.viewportWidth; height: Theme.viewportHeight
        // A live scene graph, rasterized at native resolution. Bounds change with
        // window/aspect/user density; there is no fixed canvas or offscreen layer.
        scale: window.uiScale
        clip: true
        Item {
        anchors.fill: parent
        visible: !sessionState.blocked
        enabled: !adventureLaunch.active || adventureLaunch.minimized
        PointHandler { acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad; onActiveChanged: if(active)window.controllerHints=false }
        ChassisFrame { anchors.fill: parent; endOfKeys: primaryTabs.x+primaryTabs.width-1 }
        Item {
            id: brand
            objectName: "brand-extension"
            width: Theme.brandWidth; height: Theme.brandHeight
            readonly property real accountTextWidth: Math.max(0,shipButton.x-headerName.x-7)
            z: 1
            AccountAvatar {
                id: headerAvatar
                x: 14; y: (parent.height-height)/2; width: 44
                name: shell.profileAccount.name
                source: shell.profileAccount.avatar
                presence: shell.profileAccount.presence
            }
            Text {
                id: headerName; objectName: "header-account-name"
                readonly property string fullName: shell.profileAccount.name
                x: headerAvatar.x+headerAvatar.width+14
                y: 8; width: Math.min(implicitWidth,Math.max(0,brand.accountTextWidth-headerLevel.width-7)); height: 27
                text: fullName
                color: "#fffef9"; font.family: Theme.displayFamily; font.pixelSize: 25
                minimumPixelSize: 16; fontSizeMode: Text.Fit
                maximumLineCount: 1
                elide: Text.ElideRight; textFormat: Text.PlainText; verticalAlignment: Text.AlignVCenter
            }
            MouseArea {
                objectName: "account-profile-toggle"; anchors.fill: parent; anchors.rightMargin: parent.width-shipButton.x
                enabled: shell.unobstructed && !shell.quickAppsOpen
                onClicked: shell.openProfile()
                Accessible.role: Accessible.Button; Accessible.name: "Your player profile"
                Accessible.onPressAction: shell.openProfile()
            }
            Item {
                id: shipButton
                objectName: "header-ship"; anchors.right: parent.right; anchors.rightMargin: (parent.height-height)/2
                anchors.verticalCenter: parent.verticalCenter; width: 44; height: 44
                readonly property bool selected: shell.primaryId === "home" && shell.unobstructed && shell.dashboard.focus === "ship"
                function pressAction() { shell.openShip() }
                Rectangle { anchors.fill: parent; radius: 12; color: shipButton.selected ? "#38ffffff" : "#18ffffff"; visible: shipPointer.containsMouse || shipButton.selected; border.width: shipButton.selected ? 2 : 0; border.color: Theme.yellow }
                MenuGlyph { anchors.centerIn: parent; width: 29; height: 29; glyph: "ship"; ink: "#fffef9" }
                MouseArea { id: shipPointer; anchors.fill: parent; hoverEnabled: true; enabled: shell.unobstructed && !shell.quickAppsOpen; onClicked: shipButton.pressAction() }
                Accessible.role: Accessible.Button; Accessible.name: "Enter your ship"; Accessible.description: "Open your personal ship, or return to it."
                Accessible.onPressAction: shipButton.pressAction()
            }
            Item {
                id: headerLevel
                objectName: "header-account-level"
                x: headerName.x+headerName.width+7; y: headerName.y
                width: Math.max(18,Math.min(42,levelNumber.implicitWidth)); height: headerName.height
                Text {
                    id: levelNumber; anchors.fill: parent; text: shell.profileAccount.levelText
                    color: "#f2d38b"; font.family: Theme.brandFamily; font.pixelSize: 21
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                    fontSizeMode: Text.HorizontalFit; minimumPixelSize: 14
                }
                Accessible.name: "Level " + shell.profileAccount.levelText
            }
            Row {
                objectName: "header-account-progress"
                x: headerName.x; y: 36; width: shell.liveGame.id ? Math.min(110,brand.accountTextWidth) : brand.accountTextWidth; spacing: 5
                SparkIcon { width: 18; height: 18 }
                Text { width: parent.width-23; height: 18; verticalAlignment: Text.AlignVCenter; text: shell.profileAccount.sparksText; color: "#f2d38b"; font.pixelSize: 14; elide: Text.ElideRight; Accessible.name: "Sparks: " + text }
            }
            Text {
                x: headerName.x+114; y: 39; width: Math.max(0,brand.accountTextWidth-114)
                visible: !!shell.liveGame.id; text: "Game running · Home"
                horizontalAlignment: Text.AlignRight; color: Theme.textColor("#ffe3a4"); font.pixelSize: 9
                fontSizeMode: Text.HorizontalFit; minimumPixelSize: 7
            }
        }
        Row {
            id: primaryTabs
            objectName: "primary-tabs"
            readonly property int keyCount: shell.primaryNames.filter(name => name.length > 0).length
            readonly property real availableKeyWidth: (viewport.width - x - 12 - spacing * (keyCount - 1)) / Math.max(1, keyCount)
            readonly property real keyWidth: Theme.desktopLayout ? Math.min(124, Math.floor((viewport.width - x - 328) / Math.max(1, keyCount)) - spacing) : availableKeyWidth
            x: Theme.brandWidth; y: 0; spacing: Theme.tabSpacing
            z: 1 // Individual chassis-mounted keys; modal surfaces stay above them.
            Repeater {
                model: shell.primaryNames
                delegate: Item {
                    id: tab
                    required property int index
                    required property string modelData
                    objectName: "primary-tab-" + index
                    visible: modelData.length > 0
                    width: visible ? primaryTabs.keyWidth : 0
                    height: Theme.tabBaseline + (shell.page === index ? Theme.activeTabOverlap : 0)
                    Behavior on height { NumberAnimation { duration: Theme.motion(130); easing.type: Easing.OutCubic } }
                    function outline(offset, spread) {
                        // The last key's shadow stops at its joint with the
                        // sidewall, keeping the chassis edge highlight intact.
                        const l = -spread, w = width + (index === shell.primaryNames.length - 1 ? 0 : spread), h = height + offset;
                        // Home keeps the same softened left diagonal as its peers.
                        const left = " H " + (l + 14) + " Q " + (l + 10) + " " + h + " " + (l + 7) + " " + (h - 3)
                            + " L " + (l + 3) + " " + (h - 7) + " Q " + l + " " + (h - 10) + " " + l + " " + (h - 14);
                        return "M " + l + " " + offset + " H " + w + " V " + (h - 17)
                            + " Q " + w + " " + (h - 13) + " " + (w - 3) + " " + (h - 10)
                            + " L " + (w - 10) + " " + (h - 3)
                            + " Q " + (w - 13) + " " + h + " " + (w - 17) + " " + h + left + " Z";
                    }
                    Shape {
                        anchors.fill: parent
                        // Local penumbra and contact shadow. Nothing spans the
                        // whole bank underneath the unchanged tab faces.
                        ShapePath {
                            strokeColor: "transparent"
                            fillColor: Theme.surfaceColor("#08101e1d")
                            PathSvg { path: tab.outline(10, 3) }
                        }
                        ShapePath {
                            strokeColor: "transparent"; fillColor: Theme.surfaceColor("#10101e1d")
                            PathSvg { path: tab.outline(8, 2.5) }
                        }
                        ShapePath {
                            strokeColor: "transparent"
                            fillColor: shell.page === index ? Theme.surfaceColor("#28101e1d") : Theme.surfaceColor("#1c101e1d")
                            PathSvg { path: tab.outline(6, 2) }
                        }
                        ShapePath {
                            strokeColor: "transparent"; fillColor: Theme.surfaceColor("#50101e1d")
                            PathSvg { path: tab.outline(4, 1) }
                        }
                        ShapePath {
                            strokeColor: "transparent"; fillColor: Theme.surfaceColor("#60101e1d")
                            PathSvg { path: tab.outline(2, 0.5) }
                        }
                        ShapePath {
                            strokeColor: Qt.darker(Theme.tabColors[index], 1.65); strokeWidth: 1
                            fillColor: shell.page === index ? Theme.tabColors[index] : Qt.darker(Theme.tabColors[index], 1.18)
                            PathSvg { path: tab.outline(0, 0) }
                        }
                    }
                    Rectangle {
                        visible: index === 0
                        x: -2; y: 0; width: 2; height: parent.height - Theme.tabBevel
                        gradient: Gradient {
                            GradientStop { position: 0; color: Theme.surfaceColor("#90101e1d") }
                            GradientStop { position: 0.7; color: Theme.surfaceColor("#70101e1d") }
                            GradientStop { position: 1; color: Theme.surfaceColor("#00101e1d") }
                        }
                    }
                    Rectangle {
                        // Deep seams between adjacent keys, and a small contact
                        // seam inside the final key, clear of the chassis slope.
                        x: parent.width - (index === shell.primaryNames.length - 1 ? 1 : 0); y: 0
                        width: index === shell.primaryNames.length - 1 ? 1 : Theme.tabSpacing
                        height: index === shell.primaryNames.length - 1 ? parent.height - Theme.tabBevel : Theme.tabBaseline
                        gradient: Gradient {
                            GradientStop { position: 0; color: Theme.surfaceColor("#a0101e1d") }
                            GradientStop { position: 0.6; color: Theme.surfaceColor("#90101e1d") }
                            GradientStop { position: 1; color: Theme.surfaceColor("#00101e1d") }
                        }
                    }
                    Rectangle { x: 2; y: 1; width: parent.width - 4; height: 2; color: Theme.surfaceColor("#90ffffff") }
                    Rectangle { x: 2; y: 3; width: 1; height: parent.height - 17; color: Theme.surfaceColor("#55ffffff") }
                    Text {
                        anchors.centerIn: parent; anchors.verticalCenterOffset: Theme.topRimHeight / 2
                        width: parent.width - 10; horizontalAlignment: Text.AlignHCenter; elide: Text.ElideRight
                        text: modelData; color: Theme.ink; font.family: Theme.displayFamily; font.pixelSize: shell.page === index ? 18 : 17; font.weight: Font.DemiBold
                    }
                    Rectangle { x: 18; y: parent.height - 8; width: parent.width - 36; height: 3; radius: 1.5; color: Theme.surfaceColor("#7a4a24"); visible: shell.page === index }
                    Rectangle {
                        visible: modelData === "Online" && (shell.social.account.unreadCount || 0) > 0
                        anchors.right: parent.right; anchors.rightMargin: 6; y: Theme.topRimHeight + 3
                        width: 23; height: 17; radius: 7; color: Theme.yellow; border.color: Theme.surfaceColor("#8e642e")
                        Text { anchors.centerIn: parent; text: Math.min(99, shell.social.account.unreadCount || 0); color: Theme.ink; font.bold: true; font.pixelSize: 11 }
                    }
                    MouseArea { anchors.fill: parent; onClicked: shell.goToPage(index) }
                    Accessible.role: Accessible.PageTab; Accessible.name: modelData; Accessible.selected: shell.page === index
                    Accessible.onPressAction: shell.goToPage(index)
                }
            }
        }
        ChassisTopRim { z: 1.5; endOfKeys: primaryTabs.x + primaryTabs.width - 1 }
        PassiveNotice {
            objectName: "passive-notification"
            notice: shell.passiveNotice
            onDismissed: shell.dismissPassiveNotice()
            visible: !!notice.title && !shell.social.incomingCall.id && window.active && !sessionState.blocked && !shell.homeMenuOpen && (!adventureLaunch.active || adventureLaunch.minimized)
            z: 30; x: parent.width - width - 14; y: Theme.footerTop - height - 8
        }
        Row {
            id: faceNavigation
            readonly property bool gameBrowser: shell.page === 1 && !shell.collectionsRoot
            readonly property bool adapter: shell.primaryId === "gamehub"
            readonly property bool compact: gameBrowser || adapter
            objectName: "navigation-chassis"
            readonly property bool tightApps: inHeader && shell.primaryId==="apps" && shell.faceNames.length>=5 && headerSpan<435
            readonly property int labelSize: tightApps ? (headerSpan<355 ? 14 : 16) : 18
            readonly property int stepWidth: inHeader && !window.controllerHints ? (tightApps || headerSpan < 380 ? 22 : 32) : 46
            readonly property bool inHeader: visible && Theme.desktopLayout
            readonly property real headerStart: primaryTabs.x + primaryTabs.width
            readonly property real headerEnd: Theme.screenBounds.x + Theme.screenBounds.width - Theme.screenBevel
            readonly property real headerSpan: headerEnd - headerStart
            readonly property int labelCount: compact ? (shell.faceNames.length > 1 ? 3 : 1) : Math.max(1, shell.faceNames.length)
            FontMetrics { id: faceMetrics; font.family: Theme.displayFamily; font.pixelSize: faceNavigation.compact ? 16 : faceNavigation.labelSize }
            FontMetrics { id: activeFaceMetrics; font.family: Theme.displayFamily; font.pixelSize: faceNavigation.labelSize; font.bold: true }
            readonly property real labelLimit: {
                if (!inHeader) return 0
                const names = shell.faceNames
                const shown = compact && names.length > 1
                    ? [-1, 0, 1].map(offset => names[(shell.faceIndex + offset + names.length) % names.length])
                    : names
                let remaining = headerSpan - 12 - (adapter ? 90 + spacing : 0)
                    - (names.length > 1 ? 2 * (stepWidth + spacing) : 0) - (labelCount - 1) * spacing
                // Short labels give their spare width to the longer ones.
                const activeLabel = compact && names.length > 1 ? 1 : shell.faceIndex
                const widths = shown.map((name, index) => Math.ceil(
                    (index === activeLabel ? activeFaceMetrics : faceMetrics).advanceWidth(name))).sort((a, b) => a - b)
                for (let i = 0; i < widths.length; ++i) {
                    const share = remaining / (widths.length - i)
                    if (widths[i] > share) return Math.max(1, share)
                    remaining -= widths[i]
                }
                return headerSpan
            }
            x: inHeader ? Math.round(headerStart + (headerSpan - width) / 2) : 28
            y: inHeader ? (Theme.topRimHeight + Theme.brandHeight - height) / 2 : Theme.brandHeight + Theme.screenBevel + 5
            spacing: tightApps ? 7 : inHeader ? Math.min(16, Math.max(10, Math.floor(headerSpan / 30))) : 12; z: 2
            visible: shell.faceNames.length > 0 && !browserPane.expanded && !(adapter && shell.adapterMenuOpen)
            Item {
                objectName: "adapter-home-button"; visible: faceNavigation.adapter; width: visible ? 90 : 0; height: 26
                MenuGlyph { x: 0; y: 6; width: 14; height: 14; glyph: "back" }
                Text { x: 20; height: 26; verticalAlignment: Text.AlignVCenter; text: "Spaces"; color: Theme.ink; font.pixelSize: 14 }
                Accessible.role: Accessible.Button; Accessible.name: "Adapter home"
                Accessible.onPressAction: if (shell.pairedNavigationAvailable) shell.showAdapterMenu()
                MouseArea { anchors.fill: parent; enabled: shell.pairedNavigationAvailable; onClicked: shell.showAdapterMenu() }
            }
            FaceStep { width: faceNavigation.stepWidth; desktop:faceNavigation.inHeader; showHint:!desktop || window.controllerHints; objectName: "face-previous"; visible: shell.faceNames.length>1; enabled: shell.pairedNavigationAvailable; onActivated: shell.pressButton("L2") }
            Row {
                visible: faceNavigation.compact
                spacing: faceNavigation.inHeader ? faceNavigation.spacing : 18
                Repeater {
                    model: faceNavigation.compact ? (shell.faceNames.length > 1 ? [-1,0,1] : [0]) : []
                    Text {
                        required property int modelData
                        readonly property int targetIndex: (shell.faceIndex + modelData + shell.faceNames.length) % Math.max(1,shell.faceNames.length)
                        objectName: modelData < 0 ? "browser-context-previous" : modelData > 0 ? "browser-context-next" : "browser-context-current"
                        text: shell.faceNames[targetIndex] || ""
                        width: Math.min(implicitWidth, faceNavigation.inHeader ? faceNavigation.labelLimit : Math.max(70,(Theme.screenBounds.width-(faceNavigation.adapter ? 290 : 180))/3))
                        height: faceNavigation.inHeader ? 36 : 26; verticalAlignment: Text.AlignVCenter; elide: Text.ElideRight
                        color: modelData === 0 ? Theme.ink : Theme.muted
                        opacity: modelData === 0 ? 1 : .72
                        font.family: Theme.displayFamily; font.pixelSize: (modelData === 0 ? 15 : 13) + (faceNavigation.inHeader ? 3 : 0)
                        font.bold: modelData === 0
                        Accessible.role: modelData === 0 ? Accessible.StaticText : Accessible.Button
                        Accessible.name: text
                        Accessible.onPressAction: if (shell.pairedNavigationAvailable && modelData !== 0) shell.selectFace(targetIndex)
                        Rectangle { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.bottomMargin: -2; height: 2; color: Theme.focusGlow; visible: modelData === 0 }
                        MouseArea { anchors.fill: parent; anchors.topMargin: -5; anchors.bottomMargin: -5; enabled: shell.pairedNavigationAvailable && modelData !== 0; onClicked: shell.selectFace(parent.targetIndex) }
                    }
                }
            }
            Repeater {model: faceNavigation.compact ? [] : shell.faceNames
                Text {
                    required property int index;required property string modelData
                    Accessible.role: Accessible.PageTab; Accessible.name: modelData; Accessible.selected: shell.faceIndex === index
                    Accessible.onPressAction: if (shell.pairedNavigationAvailable) shell.selectFace(index)
                    objectName: "face-tab-" + index
                    text:modelData;color:shell.faceIndex===index?Theme.ink:Theme.muted
                    height: faceNavigation.inHeader ? 36 : 26; verticalAlignment: Text.AlignVCenter
                    width: Math.min(implicitWidth, faceNavigation.inHeader ? faceNavigation.labelLimit : Math.max(65,(Theme.screenBounds.width-160)/Math.max(1,shell.faceNames.length)-12)); elide: Text.ElideRight
                    font.family:Theme.displayFamily;font.pixelSize:faceNavigation.inHeader ? faceNavigation.labelSize : 15;font.bold:shell.faceIndex===index
                    Rectangle {anchors.left:parent.left;anchors.right:parent.right;anchors.bottom:parent.bottom;anchors.bottomMargin:-3;height:2;color:Theme.focusGlow;visible:shell.faceIndex===index}
                    MouseArea { anchors.fill: parent; anchors.topMargin: -5; anchors.bottomMargin: -8; enabled: shell.pairedNavigationAvailable; onClicked: shell.selectFace(index) }
                }
            }
            FaceStep { width: faceNavigation.stepWidth; desktop:faceNavigation.inHeader; showHint:!desktop || window.controllerHints; objectName: "face-next"; forward: true; visible: shell.faceNames.length>1; enabled: shell.pairedNavigationAvailable; onActivated: shell.pressButton("R2") }
        }
        Text {
            id: headerInfo
            objectName: "header-context"
            readonly property real space: viewport.width - 32 - (faceNavigation.x + faceNavigation.width) - 22
            text: {
                if (!faceNavigation.inHeader || shell.serviceOpen) return ""
                if (shell.primaryId === "online" && shell.social.account.state === "connected" && shell.social.account.name)
                    return "Fluxer · " + shell.social.account.name
                if (shell.primaryId === "apps" && shell.appsFace === "apps" && shell.apps.ready) {
                    const count = shell.apps.rows.length
                    return count + (shell.apps.hiddenView ? " hidden" : "") + (count === 1 ? " app" : " apps")
                }
                return ""
            }
            visible: text.length > 0 && implicitWidth <= space
            anchors.right: parent.right; anchors.rightMargin: 32
            anchors.verticalCenter: faceNavigation.verticalCenter
            textFormat: Text.PlainText; color: Theme.muted; font.pixelSize: 14
        }
        Item {
            id: screen
            objectName: "primary-screen"
            readonly property bool contentAtTop: Theme.desktopLayout
                ? !faceNavigation.visible || faceNavigation.inHeader
                : shell.primaryId === "home" || (shell.page === 1 && shell.collectionsRoot)
                    || (shell.primaryId === "gamehub" && shell.adapterMenuOpen)
            readonly property real pageTopInset: contentAtTop
                ? Theme.brandHeight + Theme.screenBevel - Theme.screenTop : Theme.contentTopInset
            x: Theme.screenBounds.x; y: Theme.screenBounds.y
            width: Theme.screenBounds.width; height: Theme.screenBounds.height
            Item {
                objectName: "page-viewport"
                enabled: !shell.drawerOpen && !shell.quickAppsOpen && !shell.serviceOpen
                anchors.fill: parent; anchors.margins: Theme.panelInset
                anchors.topMargin: screen.pageTopInset
                clip: true
                anchors.bottomMargin: Theme.panelInset
                Loader {
                    id: consoleHome
                    anchors.fill: parent
                    active: !Theme.desktopProfile
                    visible: active && shell.primaryId === "home" && (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile")
                    sourceComponent: HomeDashboard { shell: shellController }
                }
                Loader {
                    anchors.fill: parent
                    active: Theme.desktopProfile && shell.primaryId === "home"
                    visible: active && !shell.serviceOpen
                    sourceComponent: DesktopHome { shell: shellController }
                }
                GameHubPage { id: gameHubPage; anchors.fill: parent; shell: shellController; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.primaryId === "gamehub" }
                AppsPage { anchors.fill: parent; quickOpen: Theme.desktopLayout && shell.quickAppsOpen; flow: shell.apps; dashboard: shell.dashboard; active: shell.primaryId === "apps" && shell.appsFace === "apps"; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && active }
                WorkspacePage {
                    id: workspacePage
                    Connections {
                        target: shell
                        function onWorkspaceKey(key) {
                            if (key===Qt.Key_Escape) {
                                if (!workspacePage.back()) shell.selectFace(0)
                            } else window.navigateForm(workspacePage,key)
                        }
                    }
                    anchors.fill: parent; visible: window.inWorkspace && !shell.serviceOpen
                    flow: shell.apps; managing: window.managingWindows
                    onManage: open => window.managingWindows = open
                }
                Binding { target: shell.files; property: "desktopPlaces"; value: Theme.desktopProfile }
                Loader {
                    id: filesPane
                    anchors.fill: parent
                    visible: !shell.serviceOpen && shell.primaryId === "apps" && shell.appsFace === "files"
                    active: visible || !Theme.desktopProfile
                    readonly property bool takesFocus: visible && !shell.notice.length && !shell.drawerOpen && !shell.quickAppsOpen && !shell.keyboard.open && !shell.menuOpen && !shell.homeMenuOpen && !shell.files.view.menuOpen && !Object.keys(shell.files.dialog).length
                    function point(px,py) { if(item) item.point(px,py) }
                    sourceComponent: Theme.desktopProfile ? pcFiles : consoleFiles
                    Component { id: consoleFiles; FilesPane { flow: shell.files; applicationStatus: shell.apps.status; takesFocus: filesPane.takesFocus } }
                    Component { id: pcFiles; DesktopFiles { onContextAt: point => filesPopup.anchor(point); flow: shell.files; takesFocus: filesPane.takesFocus } }
                }
                CratesPage {
                    id: cataloguePage
                    anchors.centerIn: parent; width: Theme.desktopLayout ? Math.min(1440, parent.width) : parent.width; height: Theme.desktopLayout ? Math.min(800, parent.height) : parent.height
                    visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.primaryId === "apps" && shell.appsFace === "crates"
                    flow: shell.crates
                    active: visible && !shell.serviceOpen && !shell.drawerOpen && !shell.quickAppsOpen && !shell.menuOpen && !shell.homeMenuOpen && !shell.keyboard.open && !shell.notice.length
                }
                OnlinePage {
                    id: onlinePage
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: !Theme.desktopLayout || shell.onlineFace === "bazaar" || shell.social.stream.active ? parent.width : Math.min(parent.width, 1320)
                    height: parent.height; shell: shellController; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.primaryId === "online" }
                Loader {
                    id: libraryRail
                    active: Theme.desktopProfile && shell.page === 1
                    visible: active && !shell.serviceOpen
                    property bool folded: false
                    x: 12; width: folded ? 56 : Math.min(248,parent.width*0.22); height: parent.height-Theme.adventureTabHeight
                    sourceComponent: DesktopLibraryRail {
                        shell: shellController; folded: libraryRail.folded
                        onToggleFold: libraryRail.folded = !libraryRail.folded
                    }
                    onLoaded: Qt.callLater(function() { if (libraryRail.active && shell.collectionsRoot && !shell.serviceOpen) shell.openGamesRootItem("library","_all") })
                }
                SeriesPage { anchors.fill: parent; anchors.leftMargin: libraryRail.active ? libraryRail.width+30 : 0; shell: shellController; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.page === 1 && shell.collectionsRoot }
                WorldsPage { anchors.fill: parent; shell: shellController; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.page === 1 && !shell.collectionsRoot && !shell.multiverseFace }
                MultiversePage { rail: libraryRail.item; anchors.fill: parent; anchors.leftMargin: libraryRail.active ? libraryRail.width+30 : 0; shell: shellController; visible: (!shell.serviceOpen || shell.service === "settings" || shell.service === "account-profile") && shell.page === 1 && !shell.collectionsRoot && shell.multiverseFace }
            }
        }
        BrowserPane {
            id: browserPane
            flow: shell.browser
            controlsRight: browserTab.x + browserTab.width - x
            controlsLeft: browserTab.x - x
            controlsTop: browserTab.y - y
            cursorParent: viewport
            active: !shell.serviceOpen && shell.primaryId === "apps" && shell.appsFace === "browser"
            foreground: active && window.visible && window.active
            gameRunning: adventureLaunch.active && !adventureLaunch.minimized
            mediaAllowed: active && window.active && (!adventureLaunch.active || adventureLaunch.minimized)
            visible: active
            takesFocus: foreground && !shell.notice.length && !shell.drawerOpen && !shell.quickAppsOpen && !shell.keyboard.open && !shell.menuOpen && !shell.homeMenuOpen && !shell.downloads.open && !sessionState.blocked && (!adventureLaunch.active || adventureLaunch.minimized)
            typing: foreground && !shell.notice.length && !shell.drawerOpen && !shell.quickAppsOpen && shell.keyboard.live && !shell.menuOpen && !shell.homeMenuOpen && !shell.downloads.open && !sessionState.blocked && (!adventureLaunch.active || adventureLaunch.minimized)
            x: expanded ? 0 : Theme.screenBounds.x + Theme.panelInset
            y: expanded ? 0 : Theme.screenBounds.y + screen.pageTopInset
            width: expanded ? parent.width : Theme.screenBounds.width - 2*Theme.panelInset
            height: shell.keyboard.open && shell.keyboard.live
                ? Math.max(80,keyboardPanel.y+keyboardPanel.height-keyboardPanel.occupiedHeight-y)
                : expanded ? parent.height : Theme.desktopProfile ? Theme.footerTop - Theme.adventureTabHeight - y
                : Theme.screenBounds.y+Theme.screenBounds.height-Theme.panelInset-y
            z: expanded ? 1.8 : .5
            Behavior on x { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
            Behavior on y { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
            Behavior on width { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
            Behavior on height { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
        }
        FilesControlTab {
            id: browserTab; objectName: "browser-tools-tab"
            flow: browserPane.toolFlow
            visible: browserPane.active && !Theme.desktopProfile
            x: browserPane.expanded ? (parent.width-width)/2 : Theme.screenBounds.x + 2*Theme.adventureTabWidth - Theme.drawerHandleOverlap + 8
            y: (browserPane.expanded ? parent.height : Theme.footerTop)-height
            width: browserPane.expanded ? Math.min(430,parent.width-30) : (Theme.desktopProfile ? statusHandle.x - 8 : Theme.screenBounds.x+Theme.screenBounds.width) - x
            z: browserPane.expanded ? 1.9 : 1
            takesFocus: browserPane.takesFocus
            recessed: !browserPane.takesFocus || shell.drawerOpen || shell.quickAppsOpen || (!!browserPane.popup && !browserPane.listPopover)
            Behavior on x { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
            Behavior on y { NumberAnimation {duration:Theme.motion(180);easing.type:Easing.InOutCubic} }
        }
        MouseArea {
            anchors.fill: parent; z: bazaarPreview.active || window.inventoryOpen ? 2.8 : browserPane.expanded ? 1.95 : 1
            enabled: (shell.drawerOpen || shell.quickAppsOpen) && !shell.apps.menu.length && !shell.menuOpen && !shell.keyboard.open && !shell.homeMenuOpen && !shell.notice.length
            onClicked: shell.closeDrawers()
        }
        QuickAppsDrawer {
            id: quickDrawer
            availableWidth: Math.max(248,statusHandle.x-Theme.screenBounds.x-8)
            x: Theme.screenBounds.x
            anchors.bottom: footer.top
            shell: shellController; z: 3
            visible: !shell.social.incomingCall.id && !shell.notificationsOpen && (!shell.serviceOpen || (window.inventoryOpen && shell.quickAppsOpen)) && (!bazaarPreview.active || shell.quickAppsOpen || shell.drawerOpen || panelVisible) && (!browserPane.expanded || shell.quickAppsOpen || shell.drawerOpen)
            handlesRecessed: shell.quickAppsOpen || shell.drawerOpen || panelVisible || drawer.panelVisible
            otherPanelVisible: drawer.panelVisible
        }
        ContinueDrawer {
            id: drawer
            objectName: "continue-drawer"
            x: Theme.screenBounds.x + (expandedWidth-width)/(expandedWidth-closedWidth)*(closedWidth-Theme.drawerHandleOverlap)
            anchors.bottom: footer.top; shell: shellController
            z: bazaarPreview.active || window.inventoryOpen ? 3 : 2
            visible: !shell.social.incomingCall.id && (!shell.serviceOpen || (window.inventoryOpen && shell.drawerOpen)) && (!bazaarPreview.active || shell.quickAppsOpen || shell.drawerOpen || panelVisible) && (shell.chooseAdventureAvailable || shell.drawerOpen || panelVisible) && (!browserPane.expanded || shell.quickAppsOpen || shell.drawerOpen)
            handlesRecessed: shell.quickAppsOpen || shell.drawerOpen || panelVisible || quickDrawer.panelVisible
            otherPanelVisible: quickDrawer.panelVisible
        }
        FilesControlTab {
            id: filesTab; objectName: "files-tools-tab"
            x: Theme.screenBounds.x + 2*Theme.adventureTabWidth - Theme.drawerHandleOverlap + 8
            width: (Theme.desktopProfile ? statusHandle.x - 8 : Theme.screenBounds.x + Theme.screenBounds.width) - x
            anchors.bottom: footer.top; flow: shell.files; z: 1
            visible: !Theme.desktopProfile && !shell.serviceOpen && shell.primaryId === "apps" && shell.appsFace === "files"
            takesFocus: filesPane.takesFocus
            recessed: shell.drawerOpen || shell.quickAppsOpen || drawer.panelVisible || quickDrawer.panelVisible
        }
        FilesPopup { id: filesPopup; anchors.fill: parent; z: 7; flow: shell.files }
        Item {
            id: filesPointer; z: 6; width: 14; height: 18; visible: pointerTimer.running && filesPane.takesFocus
            x: 500; y: 260
            Shape { anchors.fill: parent; ShapePath { strokeColor: Theme.paper; strokeWidth: 1; fillColor: Theme.ink; PathSvg { path: "M 1 1 L 1 16 L 5 12 L 8 18 L 11 16 L 8 10 L 14 10 Z" } } }
            Timer { id: pointerTimer; interval: 2500 }
            Connections { target: controllerInput; function onPointerMoved(dx,dy) {
                if(!filesPane.takesFocus)return
                filesPointer.x=Math.max(Theme.screenBounds.x+3,Math.min(Theme.screenBounds.x+Theme.screenBounds.width-12,filesPointer.x+dx))
                filesPointer.y=Math.max(Theme.screenBounds.y+screen.pageTopInset,Math.min(Theme.footerTop-12,filesPointer.y+dy))
                pointerTimer.restart()
                const point=filesPane.mapFromItem(filesPointer.parent,filesPointer.x,filesPointer.y)
                if(filesTab.visible && filesPointer.x >= filesTab.x && filesPointer.y >= filesTab.y) filesTab.point(filesPointer.x-filesTab.x,filesPointer.y-filesTab.y)
                else if(point.y>=0) filesPane.point(point.x,point.y)
            } }
        }
        Item {
            id: footer; objectName: "chassis-footer"
            visible: !adventureLaunch.preparing
            x: 0; y: Theme.footerTop; width: parent.width; height: Theme.footerHeight
            Item {
                id: statusHandle
                objectName: "desktop-status-handle"
                visible: Theme.desktopProfile
                readonly property int padding: 28
                x: footerStatus.x - padding
                y: -Theme.adventureTabHeight
                width: footerStatus.width + 2 * padding
                height: Theme.adventureTabHeight
                Item {
                    x: -8; y: -8; width: parent.width + 16; height: parent.height + 8
                    clip: true
                    ChassisHandle {
                        x: 8; y: 8; width: statusHandle.width; height: statusHandle.height
                        transform: Scale { origin.x: statusHandle.width / 2; xScale: -1 }
                    }
                }
            }
            Row {
                id: footerStatus; objectName: "footer-status"
                anchors { right: parent.right; rightMargin: Theme.desktopProfile ? Theme.screenBounds.x + statusHandle.padding : 14; verticalCenter: parent.verticalCenter; verticalCenterOffset: Theme.desktopProfile ? -(Theme.adventureTabHeight + Theme.footerHeight)/2 : 0 }
                spacing: 8
                Item {
                    visible:Theme.desktopProfile;width:30;height:27
                    Accessible.role:Accessible.Button;Accessible.name:"System menu";activeFocusOnTab:visible
                    Accessible.onPressAction:shell.pressButton("Start")
                    Keys.onReturnPressed:shell.pressButton("Start")
                    MenuGlyph {anchors.centerIn:parent;width:21;height:21;glyph:"settings";ink:"#b7c8c1"}
                    MouseArea {id:systemPointer;anchors.fill:parent;hoverEnabled:true;onClicked:shell.pressButton("Start")}
                    Controls.ToolTip.visible:systemPointer.containsMouse;Controls.ToolTip.text:"System menu"
                }
                Controls.ToolButton {
                    id:trayButton
                    readonly property var items:shell.apps.desktopStatus.tray || []
                    visible:Theme.desktopProfile && items.length>0; width:34; height:27
                    Accessible.name:"System tray"
                    contentItem: Text { text:"▴"; color:Theme.paper; horizontalAlignment:Text.AlignHCenter; verticalAlignment:Text.AlignVCenter }
                    onClicked:trayPopup.open()
                    Controls.Popup {
                        id:trayPopup; x:Math.min(0,trayButton.width-width); y:-height-4; width:240; padding:6
                        height:Math.min(260, trayItems.contentHeight+12)
                        property string expanded:""
                        onClosed:expanded=""
                        contentItem:ListView {
                            id:trayItems; clip:true
                            model:trayPopup.expanded?(shell.apps.desktopStatus.trayMenu || []):trayButton.items
                            delegate:Controls.ItemDelegate {
                                required property var modelData
                                width:ListView.view.width; height:36
                                text:modelData.name
                                icon.source:modelData.icon ? "image://desktop-app/"+encodeURIComponent(modelData.icon) : ""
                                icon.width:20; icon.height:20
                                contentItem: Row {
                                    spacing:8
                                    Image { visible:!!modelData.icon; width:visible?20:0; height:20; source:parent.parent.icon.source; anchors.verticalCenter:parent.verticalCenter }
                                    Text { width:parent.width-(modelData.icon?28:0); text:modelData.name; textFormat:Text.PlainText; elide:Text.ElideRight; color:Theme.ink; anchors.verticalCenter:parent.verticalCenter }
                                }
                                enabled:modelData.enabled!==false
                                onClicked:{
                                    if(trayPopup.expanded){shell.apps.windowAction("tray-entry",trayPopup.expanded,String(modelData.id));trayPopup.close()}
                                    else if(modelData.menuOnly){trayPopup.expanded=modelData.id;shell.apps.windowAction("tray-menu",modelData.id)}
                                    else {shell.apps.windowAction("tray",modelData.id);trayPopup.close()}
                                }
                                TapHandler { acceptedButtons:Qt.RightButton; onTapped:{trayPopup.expanded=modelData.id;shell.apps.windowAction("tray-menu",modelData.id)} }
                            }
                        }
                    }
                }
                Item {
                    id: footerNetwork; activeFocusOnTab: Theme.desktopProfile; Keys.onReturnPressed: pressAction(); objectName: "footer-network"; width: 22; height: 27
                    readonly property var connection: shell.network.connection
                    function pressAction() { shell.systemAction("footer-wifi") }
                    MenuGlyph { anchors.centerIn: parent; width: 20; height: 20; glyph: parent.connection.kind==="ethernet"?"desktop":parent.connection.kind==="bluetooth"?"bluetooth":"wifi"; ink: parent.connection.connected?"#b7c8c1":"#61716d" }
                    Rectangle { visible: parent.connection.known&&!parent.connection.connected; anchors.centerIn: parent; width: 24; height: 1.5; rotation: -45; color: "#b7c8c1" }
                    Text { visible: !parent.connection.known; anchors.right: parent.right; anchors.bottom: parent.bottom; text: "?"; color: "#b7c8c1"; font.pixelSize: 10 }
                    Accessible.role: Accessible.Button; Accessible.name: "Wi-Fi: "+connection.label
                    Accessible.onPressAction: pressAction()
                    MouseArea { anchors.centerIn: parent; width: 30; height: parent.height; onClicked: footerNetwork.pressAction() }
                }
                BatteryGauge { status: powerStatus; visible: !Theme.desktopProfile || powerStatus.available }
                Text {
                    id: footerClock; objectName: "footer-clock"; width: 43; height: 27
                    text: Qt.formatTime(new Date(),"hh:mm"); color: "#b7c8c1"
                    font.family: Theme.brandFamily; font.pixelSize: 16; verticalAlignment: Text.AlignVCenter
                    Timer { interval: 1000; repeat: true; triggeredOnStart: true; running: footer.visible && window.visible; onTriggered: footerClock.text=Qt.formatTime(new Date(),"hh:mm") }
                    function openClock() { if(calendar.opened)calendar.close();else calendar.open() }
                    Controls.Popup {
                        id:calendar
                        x: Math.min(-width/2,footer.width-footerStatus.x-footerClock.x-width-12)
                        y:-height-8;width:290;height:274;padding:12
                        onOpened:{const today=new Date();monthGrid.month=today.getMonth();monthGrid.year=today.getFullYear()}
                        contentItem:Column {
                            spacing:4
                            Row {
                                Controls.ToolButton {text:"‹";Accessible.name:"Previous month";onClicked:monthGrid.shift(-1)}
                                Text {width:170;height:38;verticalAlignment:Text.AlignVCenter;horizontalAlignment:Text.AlignHCenter;text:monthGrid.title;color:calendar.palette.windowText}
                                Controls.ToolButton {text:"›";Accessible.name:"Next month";onClicked:monthGrid.shift(1)}
                            }
                            Controls.DayOfWeekRow {width:parent.width;height:22;locale:monthGrid.locale}
                            Controls.MonthGrid {
                                id:monthGrid;width:parent.width;height:140
                                function shift(offset){const date=new Date(year,month+offset,1);year=date.getFullYear();month=date.getMonth()}
                            }
                            Controls.Button {text:"Date and time settings";onClicked:{calendar.close();shell.systemAction("settings");shell.settings.selectPage("clock",true)}}
                        }
                    }
                    Accessible.role: Theme.desktopProfile ? Accessible.Button : Accessible.StaticText
                    Accessible.name: Theme.desktopProfile ? "Date and time, " + text : text
                    Accessible.onPressAction: if (Theme.desktopProfile) openClock()
                    activeFocusOnTab: Theme.desktopProfile
                    Keys.onReturnPressed: if (Theme.desktopProfile) openClock()
                    MouseArea { anchors.fill: parent; enabled: Theme.desktopProfile; onClicked: footerClock.openClock() }
                }
                Item {
                    id: footerBell; activeFocusOnTab: Theme.desktopProfile; Keys.onReturnPressed: pressAction(); objectName: "footer-notification-bell"; width: 28; height: 27
                    function pressAction() { window.openNotificationsAt(true) }
                    enabled: shell.unobstructed || shell.notificationsOpen
                    Rectangle { anchors.fill: parent; radius: 7; color: "#18ffffff"; visible: footerBellPointer.containsMouse || shell.notificationsOpen }
                    MenuGlyph { anchors.centerIn: parent; width: 20; height: 20; glyph: "bell"; ink: "#b7c8c1" }
                    Rectangle { anchors.right: parent.right; y: 1; width: 5; height: width; radius: width/2; color: Theme.yellow; visible: shell.notifications.length>0 }
                    Accessible.role: Accessible.Button; Accessible.name: "Notifications, "+shell.notifications.length+" updates"
                    Accessible.onPressAction: pressAction()
                    MouseArea { id: footerBellPointer; anchors.fill: parent; hoverEnabled: true; onClicked: footerBell.pressAction() }
                }
            }
            Text {
                id: controllerWarning
                objectName: "controller-warning"
                anchors.right: footerStatus.left; anchors.rightMargin: 12
                y: 10; visible: !Theme.desktopProfile && !controllerInput.connected; text: "!  Connect a controller"
                color: Theme.textColor("#ffe29c"); font.pixelSize: 11
                Accessible.role: Accessible.AlertMessage; Accessible.name: text
            }
            function hint(button, label) { return {button:button, label:label} }
            readonly property var localActions: {
                const h = hint
                if (shell.social.incomingCall.id) return [h("A","Answer"),h("X","Decline"),h("B","Hide")]
                if (shell.social.lobbyCreateOpen || shell.social.lobbyPickerOpen || shell.social.lobbyVoteOpen) return [h("↑↓","Choose"),h("A","Select"),h("B","Close")]
                if (shell.social.myLobbiesOpen) return [h("\u2191\u2193","Choose"),h("A","Open"),h("B","Back")]
                if (shell.social.online.open) return shell.social.online.incoming ? [h("A","Accept"),h("B","Decline")] : [h("B","Cancel")]
                if (shell.moduleInvitation.open) return shell.moduleInvitation.incoming ? [h("A","Accept"),h("B","Decline")] : [h("B","Cancel")]
                if (shell.homeMenuOpen) {
                    const selectedNotice = shell.notifications[shell.notificationFocus] || {}
                    const noticeHints = [h("↑↓","Choose"),h("A",selectedNotice.ringing ? "Answer" : "Open")]
                    if (!selectedNotice.pending) noticeHints.push(h("X",selectedNotice.ringing ? "Decline" : "Remove"))
                    return noticeHints.concat([h("Select","Clear updates"),h("B","Back")])
                }
                if (shell.notice.length) return [h("A", shell.shipSignInOpen ? "Sign in" : shell.modeConfirmation ? "Continue" : "OK"), h("B","Cancel")]
                if (shell.downloads.open) return [h("↑↓","Choose"),h("←→","Actions"),h("A","Select"),h("B","Close")]
                if (shell.menuOpen) return shell.powerMenu ? [h("A","Select"),h("B","Back")] : [] // Controls owns its contextual hints.
                if (shell.keyboard.open) return shell.keyboard.optionsOpen ? [h("↑↓","Option"),h("A",shell.keyboard.optionIndex===0?"Layout":"On / Off"),h("B","Back")] : [h("X","Case"),h("Y",shell.keyboard.nextLayout),h("A","Type"),h("Select",shell.keyboard.submitLabel),h("B",shell.keyboard.live ? "Hide" : shell.keyboard.submitLabel === "Send" ? "Keep draft" : "Cancel")]
                if (shell.scraper.open) return shell.scraper.selectingSystems&&!shell.scraper.overview ? [h("↑↓","Systems"),h("←→","Actions"),h("A","Select"),h("B","Back")] : [h("A","Select"),h("B",shell.scraper.busy&&!shell.scraper.choosingMatch&&!shell.scraper.overview?"Stop":"Back")]
                if (shell.libraryTools.open) {
                    if(shell.libraryTools.route==="reviews")return shell.libraryTools.reviewReportAvailable
                        ? [h("A","Reveal"),h("← →","Read"),h("Select","Report"),h("B","Back")]
                        : [h("A","Select"),h("← →","Read"),h("B","Back")]
                    return [h("A","Select"),h("B","Back")]
                }
                if (shell.drawerOpen) return [h("A","Choose"),h("B","Close")]
                if (shell.hall.account.open) return [h("A","Select"),h("B","Back")]
                if (shell.service === "trainer-setup") {
                    let result = [h("A",shell.trainerSetup.keypad ? "Enter" : "Select"),h("B","Back")]
                    if (shell.trainerSetup.canRemove) result.unshift(h("X","Remove Trainer"))
                    return result
                }
                if (shell.controlsNetworkOpen || (shell.service === "settings" && shell.settings.category===10 && shell.settings.controlsFocused)) {
                    if(shell.network.prompt.length) return shell.network.confirmLabel==="Wait" ? [h("B","Cancel")] : [h("A",shell.network.confirmLabel),h("B","Cancel")]
                    if(shell.network.busy) return [h("B","Cancel")]
                    if(shell.network.detailsOpen) return [h("\u2191\u2193","Select"),h("A","Choose"),h("B","Networks")]
                    if(!shell.network.bluetooth) return [h("\u2191\u2193","Networks"),h("A",shell.network.actionLabel),h("Select","Details"),h("Y","Search"),h("B",shell.controlsNetworkOpen?"Close":"Categories")]
                    let controls = [h("←→","Wi-Fi / Bluetooth"),h("X","Radio"),h("Y","Search")]
                    if(shell.network.bluetooth && shell.network.canForget) controls.push(h("Select","Forget"))
                    if(shell.network.rows.length) controls.push(h("A",shell.network.actionLabel))
                    controls.push(h("B","Categories")); return controls
                }
                if (shell.service === "settings" && shell.settings.category===11 && shell.settings.controlsFocused) return shell.settings.clock.busy ? [] : [h("←→",shell.settings.clock.mode==="zones" ? "Region" : "Adjust"),h("A",shell.settings.clock.mode==="manual" ? (shell.settings.clock.focusIndex===5 ? "Save" : "Next") : "Select"),h("B",shell.settings.clock.mode==="main" ? "Categories" : "Cancel")]
                if (shell.service === "settings" && shell.settings.storage.open) return shell.settings.storage.busy ? [] : [h("A","Use storage"),h("B","Library")]
                if (shell.service === "settings" && shell.settings.category===13 && shell.settings.controlsFocused) {
                    const flow = shell.settings.communication
                    return [h("←→","Adjust"),h("A","Select"),h("B",flow.choosingAvatar ? "Cancel" : "Categories")]
                }
                if (shell.service === "settings" && shell.settings.updatesOpen) return [h("↑↓",shell.settings.updates.notesOpen ? "Read" : "Choose"),h("A","Select"),h("B",shell.settings.updates.notesOpen ? "Updates" : "System")]
                if (shell.service === "settings" && shell.settings.categoryId==="game-input" && shell.settings.controlsFocused) return [h("↑↓","Choose"),h("L2/R2","Tabs"),h("A","Select"),h("B",shell.settings.gameInput.choosing?"Cancel":"Back")]
                if (shell.service === "settings") return [h(shell.settings.controlsFocused?"←→":"↑↓",shell.settings.controlsFocused?"Adjust":"Section"),h("A",shell.settings.controlsFocused ? "Select" : "Open"),h("B",shell.settings.controlsFocused ? "Categories" : "Back")]
                if (shell.service === "device") return [h("←→","Adjust"),h("Y","Refresh"),h("A","Select"),h("B","Back")]
                if (shell.service === "emulators") return shell.gamePreparation.emulators.length ? [h("↔↕","Choose"),h("A",shell.gamePreparation.setupRunning?"Return":"Open"),h("B","Back")] : [h("B","Back")]
                if (shell.service === "game-preparation") return [h("A","Select"),h("L3",shell.gamePreparation.setupRunning?"Return to emulator":"Open emulator"),h("B","Back")]
                if (shell.serviceOpen) return [h("A","Select"),h("B","Back")]
                if (shell.gamePerformance.open) return [h("A","Adjust"),h("B","Close")]
                if (shell.pcGames.open) return [h("A","Choose"),h("B",shell.pcGames.picker.open ? "Back" : shell.pcGames.busy ? "Hide" : "Close")]
                if(shell.collectionManager.open) return [h("A","Choose"),h("B","Back")]
                if (shell.page === 1 && shell.collectionsRoot) return shell.gamesRootZone === "collections" ? [h("A","Open"),h("R3","Import ROM"),h("L3","Emulators"),h("Select","Collection actions"),h("B","Home")] : [h("A","Open platform"),h("R3","Import ROM"),h("L3","Emulators"),h("B","Home")]
                if (shell.page === 1) {
                    if(shell.multiverseFace && shell.multiverse.systemId === "pc" && (shell.pcAddFocused || !shell.multiverse.games.length)) return [h("A","Add game"),h("B","Games")]
                    const list = shell.multiverseFace ? shell.multiverse.route === "games" : shell.worlds.route === "adventures"
                    let result = list ? [h("X","Search"),h("Y","Filter"),h("A","Play"),h("B","Games")] : [h("A","Open"),h("B","Back")]
                    if(list && shell.multiverseFace) { result.push(h("L3","Favorite")); result.push(h("R3","View")) }
                    if(shell.canHoldConfirm) result.push(h("Hold A","Options"))
                    result.push(h("Select",list ? "Game actions" : "Collection actions"))
                    return result
                }
                const experienceHints = typeof consoleHome.item?.hints === "function" ? consoleHome.item.hints(h) : null
                if (experienceHints) return experienceHints
                if (shell.page === 0) return [h("A",shell.homeGame.id ? (shell.liveGame.id === shell.homeGame.id ? "Return" : shell.home.actionHint) : "Collections"),h("Select","Game actions"),h("B","Back")]
                if (shell.primaryId === "apps" && shell.appsFace === "files") return shell.files.view.menuOpen || Object.keys(shell.files.dialog).length ? [h("A","Select"),h("B","Close")] : [h("A","Open"),h("Hold A","Actions"),h("Select","Controls"),h("R3","View"),h("B","Back")]
                if (shell.primaryId === "apps" && shell.appsFace === "browser") return browserPane.popup ? [h("A","Select"),h("B","Close")] : browserPane.toolsFocused ? [h("←→","Control"),h("A","Select"),h("B","Back")] : [h("LS","Cursor"),h("RS","Scroll"),h("A","Click"),h("R3","Menu"),h("Select","Controls"),h("B","Back")]
                if (shell.primaryId === "apps" && shell.appsFace === "crates") {
                    if (shell.crates.detailOpen) {
                        if (shell.crates.actionsOpen) return [h("A","Choose"),h("B","Back")]
                        return (shell.crates.primaryEnabled ? [h("A",shell.crates.primaryLabel)] : []).concat([h("B","Close")],shell.crates.canRemove ? [h("Select","Remove")] : [])
                    }
                    return shell.crates.opened ? (shell.crates.projectCount ? [h("A","Details"),h("B","Crates")] : [h("B","Crates")]) : [h("A",shell.crates.opening ? "Skip" : "Open"),h("B","Apps")]
                }
                if (shell.primaryId === "apps") return shell.apps.menu.length ? [h("↑↓","Choose"),h("A","Select"),h("B","Back")] : [h("A","Open"),h("Select","Options"),h("X","Quick Apps"),h("Y","Recent games"),h("B","Home")]
                if (shell.primaryId === "gamehub") return gameHubPage.hints(h)
                if (shell.primaryId === "online") return shell.onlineFace === "bazaar" ? (shell.bazaar.dialog.length ? [h("A","Select"),h("B","Back")] : [h("A","Enter"),h("B","Back"),h("R3","Search"),h("Select","Menu")]) : shell.chatNavigationFocused ? [h("\u2191\u2193","Sections"),h("A","Open"),h("B","Home")] : shell.social.hints
                return [h("A",shell.trainer.editing ? "Select" : "Edit Trainer"),h("B",shell.trainer.editing ? "Cancel" : "Back")]
            }
            readonly property var actions: {
                if(shell.social.incomingCall.id) return localActions
                if(shell.apps.menu.length) return [hint("↑↓","Choose"),hint("A","Select"),hint("B","Back")]
                if(shell.quickAppsOpen && !shell.apps.menu.length) return [hint("←→","Apps"),hint("A","Open"),hint("Select","Options"),hint("X","Close"),hint("Y","Recent games")]
                if(shell.keyboard.open || shell.menuOpen || shell.homeMenuOpen || shell.notice.length || !shell.chooseAdventureAvailable) return localActions
                let result = localActions.filter(function(item) { return item.button !== "X" && item.button !== "Y" })
                result.push(hint("X","Quick Apps")); result.push(hint("Y","Recent games"))
                return result
            }
            Row {
                id: footerHints
                visible: !Theme.desktopProfile
                objectName: "shell-button-hints"
                x: 18; anchors.verticalCenter: parent.verticalCenter
                spacing: 9
                transformOrigin: Item.Left
                scale: Math.min(1,Math.max(0,(controllerWarning.visible?controllerWarning.x:footerStatus.x)-x-14)/Math.max(1,implicitWidth))


                Repeater { model: footer.actions.filter(function(item) { return shell.social.incomingCall.id || shell.notificationsOpen || (item.button !== "X" && item.button !== "Y") })
                    delegate: Hint {
                        required property var modelData
                        objectName: "footer-hint-" + modelData.button
                        subtle: true
                        button: modelData.button; label: modelData.label
                        interactive: ["A","B","X","Y","Select","R3","L3"].includes(button)
                        onClicked: shell.pressButton(button)
                        tint: button === "B" ? Theme.pink : button === "X" || button === "←→" ? Theme.blue : button === "Y" ? Theme.yellow : Theme.green
                    }
                }
                Hint { button: "Home"; label: shell.liveGame.id ? "Game menu" : "Home"; subtle: true; interactive: true; onClicked: shell.pressButton("Home"); visible: !shell.controlsNetworkOpen && !shell.moduleControlsBlocked && !shell.social.online.open }
                Hint { button: "Start"; label: "System"; subtle: true; tint: Theme.yellow; interactive: true; onClicked: shell.pressButton("Start"); visible: !shell.controlsNetworkOpen && !shell.moduleControlsBlocked && !shell.social.online.open }
            }
        }
        Loader { anchors.fill: screen; active: shell.service === "library"; visible: active; sourceComponent: LibraryPanel { shell: shellController } }
        Loader { anchors.fill: screen; active: shell.service === "trainer-settings"; visible: active; sourceComponent: TrainerSettingsPanel { shell: shellController } }
        Item {
            objectName: "profile-modal"
            anchors.fill: parent; z: 2.7
            visible: shell.service === "profile"
            Rectangle { objectName: "profile-modal-backdrop"; anchors.fill: parent; color: "#a6000000" }
            MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onWheel: wheel => wheel.accepted = true }
            Loader {
                readonly property int inset: parent.height < 500 ? 12 : 20
                anchors.centerIn: parent
                readonly property string route: shell.profileRoute
                readonly property bool collection: route === "inventory" || route === "prizes" || route === "story"
                readonly property bool bounded: Theme.desktopProfile && !shell.trainer.editing
                readonly property int preferredWidth: route === "summary" ? 1000 : route === "outfits" ? 1100 : route === "ra" ? 1280 : collection ? 1200 : 1440
                readonly property int preferredHeight: route === "summary" ? 600 : route === "outfits" ? 660 : route === "ra" ? 740 : collection ? 700 : 880
                width: Math.min(parent.width - inset * 2, bounded ? preferredWidth : Theme.desktopLayout ? 1440 : parent.width)
                height: Math.min(parent.height - inset * 2, bounded ? preferredHeight : Theme.desktopLayout ? 880 : parent.height)
                active: parent.visible
                sourceComponent: PlayerProfilePanel { shell: shellController }
            }
        }
        Loader {
            anchors.fill: parent; z: 2.75
            active: Theme.desktopProfile && shell.service==="profile" && shell.profileRoute==="story"
                && shell.overviewFace==="screens" && shell.album.expanded
            sourceComponent: Rectangle {
                color: "#090e11"
                MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onClicked: shell.album.expanded=false }
                Image {
                    id: fullPhoto; objectName: "screens-full-photo"
                    anchors.fill: parent; source: shell.album.current.source||""
                    fillMode: Image.PreserveAspectFit; asynchronous: true
                    Text {
                        anchors.centerIn: parent; color: "white"; font.pixelSize: 18
                        text: fullPhoto.status===Image.Error?"Picture unavailable":fullPhoto.status===Image.Loading?"Loading…":""
                    }
                }
                JournalTool {
                    anchors.right: parent.right; anchors.top: parent.top; anchors.margins: 18
                    text: "Close   ×"; onClicked: shell.album.expanded=false
                }
            }
        }
        Loader { anchors.fill: screen; active: shell.service === "trainer-setup"; visible: active; sourceComponent: TrainerSetupPanel { shell: shellController } }
        Loader { anchors.fill: screen; active: shell.service === "device"; visible: active; sourceComponent: DevicePanel { shell: shellController } }
        Loader { anchors.fill: screen; active: shell.service === "diagnostics"; visible: active; sourceComponent: DiagnosticsPanel { shell: shellController } }
        Loader { anchors.fill: screen; active: shell.service === "emulators"; visible: active; sourceComponent: EmulatorLauncher { shell: shellController } }
        Loader { anchors.fill: screen; active: shell.service === "game-preparation"; visible: active; sourceComponent: GamePreparationPanel { shell: shellController } }
        Loader { anchors.fill: screen; z: 2.8; active: shell.primaryId === "apps" && shell.appsFace === "crates" && shell.crates.detailOpen && !shell.serviceOpen && !shell.quickAppsOpen && !shell.drawerOpen; visible: active; sourceComponent: CratesProjectPopup {
            flow: shell.crates; pointerTarget: cataloguePage.pointerTarget
            onShowFull: cataloguePage.pointerTarget=null
        } }
        Loader { anchors.fill: screen; z: shell.menuOpen ? 4.2 : 3.1; active: shell.scraper.open && !shell.keyboard.open; visible: active; sourceComponent: ScrapePanel { shell: shellController } }
        Loader { anchors.fill: screen; z: shell.menuOpen ? 4.2 : 3.2; active: shell.downloads.open; visible: active; sourceComponent: DownloadsPanel { flow: shell.downloads } }
        MyLobbiesPopup { anchors.fill: screen; social: shell.social; z: 3.5 }
        ChatFilePicker { anchors.fill: screen; picker: shell.social.files.picker; z: 4 }
        Loader { anchors.fill: screen; z: 3.5; active: shell.gamePerformance.open && !shell.keyboard.open && !shell.menuOpen && !shell.homeMenuOpen; visible: active; sourceComponent: GamePerformancePopup { profile: shell.gamePerformance } }
        Loader { anchors.fill: screen; z: 3.4; active: shell.pcGames.open && !shell.keyboard.open && !shell.menuOpen && !shell.homeMenuOpen && !shell.serviceOpen; visible: active; sourceComponent: PcGamePopup { flow: shell.pcGames } }
        LobbyCreatePopup { anchors.fill: screen; social: shell.social; z: 3.6 }
        Loader { anchors.fill: screen; z: 3.7; active: shell.social.lobbyPickerOpen; sourceComponent: LobbyGamePicker { social: shell.social } }
        Loader { anchors.fill: screen; z: 3.7; active: shell.social.lobbyVoteOpen; sourceComponent: LobbyVotePopup { social: shell.social } }
        Loader { anchors.fill: screen; z: 3; active: shell.collectionManager.open; visible: active; sourceComponent: CollectionsPanel { shell: shellController } }
        Loader { anchors.fill: screen; z: 3; active: shell.libraryTools.open; visible: active; sourceComponent: LibraryToolsPanel { shell: shellController } }
        Item {
            id: settingsOverlay
            property bool created: false
            onVisibleChanged: if (visible) created = true
            objectName: "settings-overlay"
            width: parent.width; height: Theme.footerTop; z: 2.2
            visible: shell.service === "settings"
            readonly property bool bounded: Theme.desktopLayout
            Rectangle { anchors.fill: parent; color: settingsOverlay.bounded ? "#990d2728" : Theme.surfaceColor("#fafbf7") }
            MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onWheel: wheel => wheel.accepted = true }
            Item {
                id: settingsSurface
                objectName: "settings-surface"
                anchors.centerIn: parent; width: Theme.desktopLayout ? Math.min(1100, parent.width-24) : parent.width-24; height: Theme.desktopLayout ? Math.min(650, parent.height-24) : parent.height
                Rectangle {
                    anchors.fill: parent; anchors.margins: -3; visible: settingsOverlay.bounded
                    color: Theme.chassis; border.color: Theme.chassisDark; radius: 21
                    Rectangle { y:5; width:parent.width; height:parent.height; radius:parent.radius; color:Qt.alpha(Theme.chassisDark,.58); z:-1 }
                }
                Loader { anchors.fill: parent; active: settingsOverlay.created; sourceComponent: SettingsPanel { shell: shellController } }
            }
        }
        Loader {
            id: bazaarPreview
            anchors.fill: parent; z: 2.4
            active: shell.primaryId==="online" && shell.onlineFace==="bazaar" && shell.bazaar.dialog.startsWith("preview-")
            visible: active
            sourceComponent: BazaarPreview { shell: shellController }
        }
        AccountProfilePanel { width: parent.width; height: Theme.footerTop; shell: shellController; z: 2.5 }
        AppsMenu {
            x: Theme.desktopLayout ? 0 : screen.x; y: Theme.desktopLayout ? 0 : screen.y
            width: Theme.desktopLayout ? parent.width : screen.width
            height: Theme.desktopLayout ? parent.height - Theme.footerHeight : screen.height
            flow: shell.apps; z: 3.2
            visible: shell.apps.menu.length > 0 && (!shell.serviceOpen || (window.inventoryOpen && shell.quickAppsOpen)) && !shell.menuOpen
        }
        KeyboardPanel {
            id: keyboardPanel
            anchors { left: screen.left; right: screen.right; top: screen.top; bottom: footer.top }
            z: shell.controlsNetworkOpen || shell.scraper.open ? 4.5 : shell.social.lobbyCreateOpen || shell.social.lobbyPickerOpen ? 3.9 : 3; takesFocus: shell.keyboard.open && (shell.controlsNetworkOpen || shell.scraper.open || !shell.menuOpen) && !shell.notice.length; shell: shellController
        }
        SystemPanel {
            anchors { left: screen.left; right: parent.right; top: screen.top; bottom: footer.top }
            z: 4; shell: shellController
        }
        ConnectionsPopup {
            anchors.fill: parent; z: 4.3; shell: shellController; popupName: "footer-network-popup"
            visible: shell.controlsNetworkOpen && !shell.menuOpen && !shell.gameControlsOpen
            origin: Qt.point(footerStatus.x+footerNetwork.x+footerNetwork.width/2,footer.y+footerNetwork.y)
        }
        NotificationPopover {
            width: parent.width; height: Theme.footerTop; z: 5
            shell: shellController
            anchorX: parent.width-14
            anchorY: Theme.footerTop-8
            above: true
        }
        Item {
            id: nearbyInvitation
            objectName: "nearby-invitation"
            property var link: shell.moduleInvitation.controller || null
            readonly property bool online: !!shell.social.online.open
            readonly property bool runtime: false // Runtime requests open through their stable inbox IDs.
            readonly property bool incoming: runtime || (online ? !!shell.social.online.incoming : !!shell.moduleInvitation.incoming)
            function answer(accept) { if(runtime) runtimeMultiplayer.answer(accept); else if (online) shell.social.answerOnline(accept); else if(link) link.answerInvitation(accept) }
            width: parent.width; height: Theme.footerTop; z: 6
            visible: (runtime || online || !!shell.moduleInvitation.open) && !sessionState.blocked && !adventureLaunch.active
            Rectangle { anchors.fill: parent; color: Theme.surfaceColor("#77112323") }
            MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onWheel: wheel => wheel.accepted=true }
            Panel {
                anchors.centerIn: parent; width: 470; height: 225; surface: "#f6f0d7"
                Text { x: 27; y: 23; text: nearbyInvitation.incoming ? "INCOMING ACTIVITY" : "TOGETHER"; font.family: Theme.brandFamily; font.pixelSize: 16; color: Theme.textColor("#4c8175") }
                Text { x: 27; y: 56; width: parent.width-54; height: 85; text: nearbyInvitation.runtime ? runtimeMultiplayer.invitation : nearbyInvitation.online ? shell.social.online.status : nearbyInvitation.link ? nearbyInvitation.link.invitationText : ""; textFormat: Text.PlainText; font.family: Theme.displayFamily; font.pixelSize: 26; color: Theme.ink; wrapMode: Text.WordWrap }
                CapButton { x: 27; y: 154; width: 200; height: 45; label: "Accept"; centered: true; tint: Theme.green; selected: true; deferredFocus: true; visible: nearbyInvitation.incoming; onActivated: nearbyInvitation.answer(true) }
                CapButton { x: nearbyInvitation.incoming ? 242 : 135; y: 154; width: 200; height: 45; label: nearbyInvitation.incoming ? "Decline" : "Cancel"; centered: true; tint: Theme.blue; selected: !nearbyInvitation.incoming; deferredFocus: true; onActivated: nearbyInvitation.answer(false) }
            }
        }
        }
        Item {
            anchors.fill: parent; visible: (sessionState.entryGate || sessionState.firstRunPage) && !sessionState.access.active
            ChassisFrame { anchors.fill: parent }
            ChassisTopRim { }
            Text { x: 12; y: 0; width: Theme.brandWidth-24; height: Theme.brandHeight; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: "OCTOFOX OS"; fontSizeMode: Text.Fit; minimumPixelSize: 18; color: Theme.textColor("#edf5e9"); font.family: Theme.brandFamily; font.pixelSize: 25; font.bold: true }
            FirstRunPanel { anchors.fill: parent; shell: shellController; flow: sessionState.firstRun; session: sessionState; visible: sessionState.firstRunPage }
            Loader { x: 0; y: 43; width: parent.width; height: parent.height-63; active: parent.visible && !sessionState.firstRunPage; visible: active; sourceComponent: TrainerSetupPanel { entry: true; shell: shellController } }
            Text {
                x: 48; y: parent.height-62; width: parent.width-96; height: 24
                visible: sessionState.firstRunPage && sessionState.firstRun.stage === "trainer"
                text: sessionState.firstRun.error; textFormat: Text.PlainText; elide: Text.ElideRight
                color: Theme.textColor("#853b24"); font.pixelSize: 14
            }
            KeyboardPanel { x: Theme.screenBounds.x; y: Theme.screenBounds.y; width: Theme.screenBounds.width; height: Theme.screenBounds.height; shell: shellController }
            Row { anchors.right: parent.right; anchors.rightMargin: 22; anchors.bottom: parent.bottom; anchors.bottomMargin: 9; spacing: 18
                Hint { visible: shell.keyboard.open; button: "X"; label: "Case" }
                Hint { visible: shell.keyboard.open; button: "Y"; label: "Symbols" }
                Hint { visible: sessionState.firstRun.connections && !shell.keyboard.open; button: "X"; label: "Radio" }
                Hint { visible: sessionState.firstRun.connections && !shell.keyboard.open; button: "Y"; label: "Search" }
                Hint { visible: sessionState.firstRun.connections && !shell.keyboard.open; button: "←→"; label: "Connections" }
                Hint { visible: sessionState.firstRun.stage==="preferences" && !sessionState.firstRun.busy; button: "←→"; label: "Adjust" }
                Hint { visible: !sessionState.firstRun.busy; button: "A"; label: shell.keyboard.open ? "Type" : sessionState.firstRunPage && sessionState.firstRun.stage==="storage" ? "Use storage" : "Select" }
                Hint { visible: !sessionState.firstRun.busy && (!sessionState.firstRunPage || shell.keyboard.open || sessionState.firstRun.connections || sessionState.firstRun.stage!=="welcome"); button: "B"; label: "Back"; tint: Theme.pink }
            }
        }
        Text {
            visible: shell.settings.libraryScanning && !sessionState.blocked && !shell.keyboard.open && !adventureLaunch.active
            x: Theme.screenBounds.x+14; y: Theme.screenBounds.y+Theme.screenBounds.height-19
            width: Theme.screenBounds.width-28; horizontalAlignment: Text.AlignRight
            text: shell.settings.libraryStatus; textFormat: Text.PlainText; elide: Text.ElideMiddle
            font.pixelSize: 11; color: Theme.muted
        }
        StoragePanel { anchors.fill: parent; visible: sessionState.blocked && !sessionState.entryGate && !sessionState.firstRunPage && !sessionState.access.active; stateController: sessionState }
        TrainerAccessPanel { anchors.fill: parent; access: sessionState.access; visible: sessionState.access.active }
        LobbyImportPanel { anchors.fill: parent; visible: lobbyImport.open; importer: lobbyImport }
        LaunchPanel { anchors.fill: parent; visible: launchPresentation.state.visible; launch: launchPresentation }
        IncomingCall {
            anchors.fill: parent; z: 100; social: shell.social; bottomEdge: Theme.footerTop-8
            visible: !!call.id && !sessionState.blocked && (!adventureLaunch.active || adventureLaunch.minimized)
        }
    }
    readonly property var shell: shellController
}
