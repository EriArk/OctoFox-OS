import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property var apps
    required property string page
    readonly property bool supported: !!apps.workspace.mode
    readonly property bool single: !Theme.desktopProfile || apps.workspace.mode==="single"
    readonly property bool overlayMode: apps.workspace.mode==="overlay"
    readonly property var monitors: apps.desktopDevices.monitors || []
    readonly property var mirror: apps.desktopDevices.mirror || ({})
    readonly property var targets: monitors.map(o => o.name).filter(name => name !== monitor.name && name !== desktopSurface.homeOutput)
    readonly property bool choosingDisplay: !!apps.desktopDevices.preview || desktopSurface.outputPreview || (!!mirror.source && !mirror.kept)
    readonly property var inputs: apps.desktopDevices.inputs || []
    property string selectedOutput: ""
    property string selectedInput: ""
    readonly property var monitor: monitors[monitorList.currentIndex] || ({})
    readonly property var device: inputs[inputList.currentIndex] || ({})
    readonly property var libinput: device.libinput || ({})
    function configure() { if (supported) apps.windowAction("device-page","",visible ? "open" : "closed") }
    onVisibleChanged: configure()
    onSupportedChanged: configure()
    Component.onCompleted: configure()
    Component.onDestruction: if (supported) apps.windowAction("device-page","","closed")
    function preview(key,value) { const update={}; update[key]=value; apps.windowAction("display-preview",monitor.name,JSON.stringify(update)) }
    function inputSetting(key,value) { apps.windowAction("input",device.id,JSON.stringify([key,String(value)])) }
    contentWidth: availableWidth
    ColumnLayout {
        width: root.availableWidth; spacing: 10
        Label { visible: !root.supported; text: "Managed by the current Linux session. Window and monitor controls are available in OctoFox Desktop."; Layout.fillWidth:true; wrapMode:Text.WordWrap; color:Theme.muted }
        ColumnLayout {
            Layout.fillWidth: true; visible: root.supported && root.page==="desktop-windows"
            spacing: 12
            RowLayout {
                visible: !root.single
                Layout.fillWidth: true
                Layout.topMargin: 5
                spacing: 12
                Repeater {
                    model: ["workspace","overlay"]
                    delegate: CapButton {
                        required property string modelData
                        readonly property bool tiles: modelData==="workspace"
                        readonly property bool current: root.apps.workspace.mode===modelData
                        objectName: "desktop-mode-"+modelData
                        Layout.fillWidth: true; Layout.preferredWidth: 1
                        Layout.preferredHeight: 54
                        label: tiles ? "Workspace" : "Overlay"
                        contentInset: 44
                        MenuGlyph {
                            x: 15; anchors.verticalCenter: parent.verticalCenter
                            width: 21; height: 21
                            glyph: parent.tiles ? "files-dual" : "files-copy"
                        }
                        tint: current ? (tiles ? Theme.green : Theme.blue) : Theme.selection
                        centered: true; selected: activeFocus
                        claimsFocus: false; activeFocusOnTab: true
                        Accessible.role: Accessible.RadioButton
                        Accessible.checked: current
                        Keys.onSpacePressed: activated()
                        Keys.onReturnPressed: activated()
                        onActivated: if (!current) root.apps.windowAction("mode","",modelData)
                        Rectangle {
                            visible: parent.current
                            width: 9; height: 9; radius: 5
                            anchors.right: parent.right; anchors.rightMargin: 19
                            anchors.verticalCenter: parent.verticalCenter; color: Theme.chassis
                        }
                    }
                }
            }
            Label {
                Layout.fillWidth: true; wrapMode: Text.WordWrap; color: Theme.muted
                text: root.single ? "Apps open full screen. Switch apps in Quick Apps. Window layouts are available in Desktop mode."
                    : root.overlayMode
                    ? "Drag windows over any tab. Hide or restore them together in Quick Apps."
                    : "Apps open side by side in Apps → Workspace. Switch tabs to put them away."
            }
            RowLayout {
                visible: !root.single && !root.overlayMode
                Layout.fillWidth: true
                Label {
                    Layout.fillWidth: true; text: "Tile spacing"; color:Theme.ink
                    font.pixelSize: 16; font.bold: true
                }
                Repeater {
                    model: [0,4,8,12,16]
                    delegate: CapButton {
                        required property int modelData
                        Layout.preferredWidth: 53; Layout.preferredHeight: 36
                        centered: true; textSize: 15
                        tint: (root.apps.workspace.gap ?? 8)===modelData ? Theme.green : Theme.paper
                        label: modelData+""
                        activeFocusOnTab: true; claimsFocus: false; selected: activeFocus
                        Keys.onSpacePressed: activated()
                        Keys.onReturnPressed: activated()
                        onActivated: root.apps.windowAction("gap","",String(modelData))
                    }
                }
            }
            Label {
                text: "Shortcuts"; font.family: Theme.displayFamily
                font.pixelSize: 21; color: Theme.ink; Layout.topMargin: 4
            }
            GridLayout {
                Layout.fillWidth: true; columns: width>=680 ? 2 : 1
                columnSpacing: 12; rowSpacing: 8
                Repeater {
                    model: (root.apps.workspace.shortcuts || []).filter(s=>root.single ? ["showDesktop","nextWindow"].includes(s.id) : !root.overlayMode ||
                        !["switchRoom","splitHorizontal","splitVertical"].includes(s.id))
                    delegate: Button {
                        id: capture
                        required property var modelData
                        Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.preferredHeight: 48
                        property bool recording: false
                        readonly property string chord: recording ? "Press keys…" : modelData.value
                            .replace("Mod4","Super").replace("Mod1","Alt").replace("Control","Ctrl")
                            .replace("space","Space").replace(/\+[a-z]$/, c => c.toUpperCase())
                        text: ({"showDesktop":root.single || root.overlayMode ? "Hide / restore" : "Home / Workspace","switchRoom":"Previous workspace",
                            "float":"Float / tile","fullscreen":"Fullscreen","close":"Close",
                            "maximize":"Maximize","nextWindow":"Next window",
                            "splitHorizontal":"Split left / right","splitVertical":"Split top / bottom"})[modelData.id] || modelData.id
                        Accessible.name: text+" "+chord
                        background: Rectangle {
                            radius: 10; color: capture.hovered || capture.activeFocus ? Theme.selection : Theme.paper
                            border.color: capture.activeFocus ? Theme.chassis : Theme.divider
                        }
                        padding: 9
                        contentItem: RowLayout {
                            Label {
                                Layout.fillWidth: true; text: capture.text; font.pixelSize: 15
                                color: Theme.ink; elide: Text.ElideRight
                            }
                            Rectangle {
                                implicitWidth: keyLabel.implicitWidth+18; implicitHeight: 29
                                radius: 8; color: capture.recording ? Theme.yellow : Theme.selection
                                Label {
                                    id: keyLabel; anchors.centerIn: parent; text: capture.chord
                                    font.pixelSize: 13; font.bold: true; color: Theme.ink
                                }
                            }
                        }
                        onClicked:{ recording=true; forceActiveFocus(); root.apps.windowAction("shortcut-capture","","start"); expiry.restart() }
                        function end(){ if(recording){ recording=false; expiry.stop(); root.apps.windowAction("shortcut-capture","","end") } }
                        onActiveFocusChanged: if(!activeFocus)end()
                        onVisibleChanged: if(!visible)end()
                        Timer { id:expiry; interval:10000; onTriggered:capture.end() }
                        Keys.onShortcutOverride: event=>{ if(recording)event.accepted=true }
                        Keys.onPressed: event=>{
                            if(!recording)return
                            event.accepted=true
                            if(event.key===Qt.Key_Escape){end();return}
                            if([Qt.Key_Control,Qt.Key_Meta,Qt.Key_Shift,Qt.Key_Alt].includes(event.key))return
                            const names={[Qt.Key_Backspace]:"BackSpace",[Qt.Key_Delete]:"Delete",[Qt.Key_Insert]:"Insert",[Qt.Key_Pause]:"Pause",[Qt.Key_Print]:"Print",[Qt.Key_Enter]:"KP_Enter",[Qt.Key_Space]:"space",[Qt.Key_Tab]:"Tab",[Qt.Key_Backtab]:"Tab",[Qt.Key_Left]:"Left",[Qt.Key_Right]:"Right",[Qt.Key_Up]:"Up",[Qt.Key_Down]:"Down",[Qt.Key_Home]:"Home",[Qt.Key_End]:"End",[Qt.Key_Return]:"Return",[Qt.Key_PageUp]:"Page_Up",[Qt.Key_PageDown]:"Page_Down"}
                            const key=names[event.key] || (event.key>=Qt.Key_F1 && event.key<=Qt.Key_F24 ? "F"+(1+event.key-Qt.Key_F1) : (event.key>0 && event.key<=0x10ffff ? (/^[a-z0-9]$/i.test(String.fromCodePoint(event.key)) ? String.fromCodePoint(event.key).toLowerCase() : "U"+event.key.toString(16).padStart(4,"0")) : ""))
                            const mods=[[Qt.MetaModifier,"Mod4"],[Qt.ControlModifier,"Control"],[Qt.AltModifier,"Mod1"],[Qt.ShiftModifier,"Shift"]].filter(v=>(v[0]&event.modifiers)!==0).map(v=>v[1])
                            end();root.apps.windowAction("shortcut",modelData.id,[...mods,key].join("+"))
                        }
                    }
                }
            }
        }
        ColumnLayout {
            Layout.fillWidth:true; visible:root.supported && root.page==="monitors"
            Rectangle {
                id: arrangement
                Layout.fillWidth:true; Layout.preferredHeight:134
                color:Theme.surface; border.color:Theme.divider; radius:8
                readonly property real minX:Math.min(0,...root.monitors.map(o=>o.x))
                readonly property real minY:Math.min(0,...root.monitors.map(o=>o.y))
                readonly property real dx:Math.max(1,...root.monitors.map(o=>o.x+o.width))-minX
                readonly property real dy:Math.max(1,...root.monitors.map(o=>o.y+o.height))-minY
                readonly property real fit:Math.min((width-32)/dx,(height-24)/dy)
                Repeater {
                    model:root.monitors
                    Rectangle {
                        id:displayTile
                        required property var modelData
                        required property int index
                        x:(arrangement.width-arrangement.dx*arrangement.fit)/2+(modelData.x-arrangement.minX)*arrangement.fit+drag.deltaX
                        y:(arrangement.height-arrangement.dy*arrangement.fit)/2+(modelData.y-arrangement.minY)*arrangement.fit+drag.deltaY
                        width:Math.max(1,modelData.width*arrangement.fit); height:Math.max(1,modelData.height*arrangement.fit)
                        radius:4; color:index===monitorList.currentIndex?Theme.selection:Theme.paper; border.color:Theme.accent
                        Label { anchors.centerIn:parent; width:parent.width-6; text:displayTile.modelData.name; elide:Text.ElideRight; horizontalAlignment:Text.AlignHCenter; color:Theme.ink }
                        TapHandler { onTapped:root.selectedOutput=displayTile.modelData.name }
                        DragHandler {
                            id:drag; target:null; enabled:root.monitors.length>1 && !root.choosingDisplay
                            property real deltaX:active?activeTranslation.x:0
                            property real deltaY:active?activeTranslation.y:0
                            onActiveChanged: {
                                if (active) root.selectedOutput=displayTile.modelData.name
                                else if(activeTranslation.x || activeTranslation.y) {
                                    const o=displayTile.modelData
                                    const pos=[o.x+Math.round(activeTranslation.x/arrangement.fit),o.y+Math.round(activeTranslation.y/arrangement.fit)]
                                    root.apps.windowAction("display-preview",o.name,JSON.stringify({position:pos}))
                                }
                            }
                        }
                    }
                }
            }
            ComboBox { id:monitorList; model:root.monitors; textRole:"name"; currentIndex:Math.max(0,root.monitors.findIndex(o=>o.name===root.selectedOutput)); onActivated:root.selectedOutput=currentText; Layout.fillWidth:true }
            Label { color:Theme.ink; text:[root.monitor.label,root.monitor.mode,root.monitor.scale ? Math.round(root.monitor.scale*100)+"%" : ""].filter(Boolean).join("   ·   ") }
            RowLayout {
                visible: !!root.monitor.name && !root.choosingDisplay
                ComboBox { model:root.monitor.modes || []; displayText:"Resolution"; onActivated:root.preview("mode",currentText) }
                ComboBox { model:["0.75","0.875","0.9375","1","1.125","1.25","1.5","1.75","2","2.5","3","4"]; displayText:"Output scale"; onActivated:root.preview("scale",Number(currentText)) }
                ComboBox { model:["normal","90","180","270"]; displayText:"Rotation"; onActivated:root.preview("transform",currentText) }
            }
            RowLayout { visible:root.monitors.length>1 && !root.choosingDisplay
                Label { text:"Position"; color:Theme.ink }
                SpinBox { id:posX; from:-32768; to:32768; value:root.monitor.x || 0; editable:true }
                SpinBox { id:posY; from:-32768; to:32768; value:root.monitor.y || 0; editable:true }
                Button { text:"Preview"; onClicked:root.preview("position",[posX.value,posY.value]) }
            }
            Button {
                visible:root.monitors.length>1 && !root.choosingDisplay
                enabled:root.monitor.name!==desktopSurface.homeOutput && root.monitor.name!==root.mirror.target
                text:root.monitor.name===desktopSurface.homeOutput ? "Primary display · OctoFox Home" : "Use for OctoFox Home"
                onClicked:desktopSurface.previewOutput(root.monitor.name)
            }
            RowLayout {
                visible: !!root.monitor.name && !root.choosingDisplay
                CheckBox { text:"HDR"; enabled:typeof root.monitor.hdr==="boolean"; checked:root.monitor.hdr===true; onClicked:root.preview("hdr",!root.monitor.hdr) }
                CheckBox { text:"Variable refresh rate"; enabled:typeof root.monitor.vrr==="boolean"; checked:root.monitor.vrr===true; onClicked:root.preview("vrr",!root.monitor.vrr) }
            }
            Label {
                Layout.fillWidth:true; wrapMode:Text.WordWrap; color:Theme.muted
                visible:!!root.monitor.name && (root.monitor.hdr==null || root.monitor.vrr==null)
                text:[root.monitor.hdr==null ? "HDR" : "",root.monitor.vrr==null ? "Variable refresh rate" : ""].filter(Boolean).join(" and ")+" unavailable on this output."
            }
            Label { visible:root.monitors.length>1 && !root.mirror.available; text:"Install wl-mirror to duplicate a display."; color:Theme.muted }
            RowLayout {
                visible:root.targets.length>0 && !!root.mirror.available && !root.mirror.source && !root.choosingDisplay
                ComboBox { id:mirrorTarget; model:root.targets; Layout.fillWidth:true }
                Button { text:"Mirror to this display"; enabled:!!mirrorTarget.currentText
                    onClicked:root.apps.windowAction("display-mirror",root.monitor.name,mirrorTarget.currentText) }
            }
            RowLayout {
                visible:!!root.mirror.source
                Label { text:root.mirror.source ? (root.mirror.ready ? "Mirroring " : "Starting mirror ") + root.mirror.source+" → "+root.mirror.target : ""; color:Theme.ink }
                Button { text:"Extend displays"; onClicked:root.apps.windowAction("display-extend") }
            }
            Label { visible:!!root.mirror.error; text:root.mirror.error || ""; color:Theme.muted }
            RowLayout { visible:!!root.apps.desktopDevices.preview || desktopSurface.outputPreview
                Label { text:"Reverts in 15 seconds"; color:Theme.ink }
                Button { text:"Keep"; onClicked:desktopSurface.outputPreview ? desktopSurface.confirmOutput(true) : root.apps.windowAction("display-keep") }
                Button { text:"Revert"; onClicked:desktopSurface.outputPreview ? desktopSurface.confirmOutput(false) : root.apps.windowAction("display-revert") }
            }
        }
        ColumnLayout {
            Layout.fillWidth:true; visible:root.supported && root.page==="input-devices"
            ComboBox { id:inputList; model:root.inputs; textRole:"name"; currentIndex:Math.max(0,root.inputs.findIndex(d=>d.id===root.selectedInput)); onActivated:root.selectedInput=root.inputs[currentIndex].id; Layout.fillWidth:true }
            Label { visible:root.inputs.length===0; text:"No keyboards or pointing devices connected"; color:Theme.muted }
            ColumnLayout { visible:root.device.type==="keyboard"
                Label { text:root.device.layout || ""; color:Theme.ink }
                RowLayout {
                    TextField { id:layoutName; placeholderText:"Layouts (us,ru)"; maximumLength:15; Layout.preferredWidth:160 }
                    Button { text:"Set layouts"; onClicked:root.inputSetting("xkb_layout",layoutName.text.trim()) }
                }
                ComboBox { visible:count>1; model:root.device.layouts || []; displayText:root.device.layout || "Active layout"; onActivated:root.inputSetting("xkb_switch_layout",String(currentIndex)) }
                RowLayout {
                    ComboBox { id:switchLayout; model:["Alt+Shift","Super+Space"] }
                    ComboBox { id:composeKey; model:["Compose on Right Alt","Compose on Menu","Compose on Right Super"] }
                    Button { text:"Apply keys"; onClicked:root.inputSetting("xkb_options",["grp:alt_shift_toggle","grp:win_space_toggle"][switchLayout.currentIndex]+","+["compose:ralt","compose:menu","compose:rwin"][composeKey.currentIndex]) }
                }
                RowLayout { Label { text:"Repeat rate"; color:Theme.ink }
                    SpinBox { from:1;to:100;value:root.device.rate || 25;onValueModified:root.inputSetting("repeat_rate",value) }
                    Label { text:"Delay (ms)";color:Theme.ink }
                    SpinBox { from:100;to:1800;stepSize:25;value:root.device.delay || 600;onValueModified:root.inputSetting("repeat_delay",value) }
                }
            }
            Repeater {
                model:[["tap","Tap to click"],["natural_scroll","Natural scrolling"],["left_handed","Left-handed buttons"]]
                CheckBox { required property var modelData; visible:root.libinput[modelData[0]]!==undefined; text:modelData[1]; checked:root.libinput[modelData[0]]==="enabled"; onClicked:root.inputSetting(modelData[0],checked?"enabled":"disabled") }
            }
            ComboBox { visible:!!root.libinput.accel_profile; model:["flat","adaptive"]; displayText:"Acceleration · "+(root.libinput.accel_profile || ""); onActivated:root.inputSetting("accel_profile",currentText) }
            RowLayout { visible:root.libinput.accel_speed!==undefined
                Label { text:"Pointer speed";color:Theme.ink }
                Slider { from:-1;to:1;stepSize:.5;value:root.libinput.accel_speed || 0;onMoved:root.inputSetting("pointer_accel",value) }
            }
        }
        Label { visible:!!text; text:root.apps.workspaceError; wrapMode:Text.WordWrap; color:Theme.ink; Layout.fillWidth:true }
    }
}
