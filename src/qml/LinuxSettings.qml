import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    required property var apps
    required property string page
    readonly property var data: apps.linuxSettings.page === page ? apps.linuxSettings : ({})
    readonly property var systemTools: {
        if (!visible || page!=="system-tools") return []
        const installed=apps.rows
        return [
            ["nm-connection-editor.desktop","Network profiles and VPN"],
            ["blueman-manager.desktop","Bluetooth devices"],
            ["org.gnome.DiskUtility.desktop","Disks and removable media"],
            ["org.gnome.seahorse.Application.desktop","Passwords and keys"],
            ["org.gnome.Software.desktop","Distribution software and updates"],
            ["org.kde.discover.desktop","Distribution software and updates"],
            ["org.gnome.baobab.desktop","Disk usage"]
        ].filter(row => apps.hasDesktopId(row[0]))
    }
    property string pendingPermission:""
    onVisibleChanged: { pendingPermission=""; pendingAccount=""; refresh() }
    function refresh() { apps.systemSetting(visible && page!=="system-tools" ? page : "", "read") }
    function sizeText(bytes) {
        const units=["B","KiB","MiB","GiB","TiB"]
        let i=0
        while(bytes>=1024 && i<units.length-1){bytes/=1024; ++i}
        return bytes.toLocaleString(Qt.locale(),"f",i?1:0)+" "+units[i]
    }
    function apply(op, target, value) { apps.systemSetting(page, op, target, String(value)) }
    onPageChanged: { pendingPermission=""; pendingAccount=""; if (visible) refresh() }
    property string pendingAccount: ""
    property bool requestedLogin: false
    Connections { target:root.apps; function onChanged() { if(root.visible && root.page!=="system-tools" && root.apps.ready && !root.data.page && !root.apps.linuxSettings.page) retry.start() } }
    Timer { id:retry; interval:400; onTriggered:if(root.visible && !root.data.page) root.refresh() }
    contentWidth: availableWidth
    ColumnLayout {
        width:root.availableWidth; spacing:10
        Label { visible:!!root.data.busy; text:"Applying change…"; color:Theme.muted }
        Repeater {
            model: root.data.users || []
            ColumnLayout {
                id: account
                enabled: !root.data.busy
                required property var modelData
                Layout.fillWidth: true
                Label {
                    Layout.fillWidth: true
                    wrapMode: Text.WrapAnywhere
                    textFormat: Text.PlainText
                    color: Theme.ink
                    text: [account.modelData.login, account.modelData.current ? "Current user" : "",
                           account.modelData.admin ? "Administrator" : "Standard user",
                           account.modelData.locked ? "Locked" : ""].filter(Boolean).join(" · ")
                }
                RowLayout {
                    TextField { id: accountName; Layout.fillWidth: true; text: account.modelData.name; maximumLength: 80; placeholderText: "Display name" }
                    Button { text: "Save name"; enabled: !!accountName.text.trim() && accountName.text.trim() !== account.modelData.name
                        onClicked: root.apply("name",account.modelData.id,accountName.text.trim()) }
                }
                Button {
                    text: account.modelData.automatic ? "Disable automatic login" : "Enable automatic login"
                    enabled: !account.modelData.locked || account.modelData.automatic
                    onClicked: { root.pendingAccount=account.modelData.id; root.requestedLogin=!account.modelData.automatic }
                }
                ColumnLayout {
                    visible: root.pendingAccount === account.modelData.id
                    Label { Layout.fillWidth:true; wrapMode:Text.WordWrap; color:Theme.ink
                        text: root.requestedLogin ? "Start a Linux session for this user without entering a password at sign-in?" : "Require sign-in for this user at startup?" }
                    RowLayout {
                        Button { text:"Confirm"; onClicked:{ root.pendingAccount=""; root.apply("automatic",account.modelData.id,root.requestedLogin ? "1" : "0") } }
                        Button { text:"Cancel"; onClicked:root.pendingAccount="" }
                    }
                }
            }
        }
        Label { visible:root.page==="linux-users" && !!root.data.users && !root.data.users.length; text:"No local users reported by AccountsService"; color:Theme.muted }
        Repeater {
            model:root.page==="system-tools"?root.systemTools:[]
            Button { required property var modelData; text:modelData[1]; Layout.fillWidth:true; onClicked:root.apps.openDesktopId(modelData[0]) }
        }
        Label { visible:root.page==="system-tools" && !root.systemTools.length; text:"No supported system tools are installed."; color:Theme.muted }
        Label { visible:!!root.data.error; text:root.data.error || ""; wrapMode: Text.WordWrap; Layout.fillWidth:true; color:Theme.ink }
        Label { visible:root.page==="portal-access"; text:"Saved permissions for applications using desktop portals"; color:Theme.ink }
        Label { visible:root.page==="portal-access" && !!root.data.permissions && !root.data.permissions.length; text:"No saved permissions"; color:Theme.muted }
        Repeater {
            model:root.data.permissions || []
            RowLayout {
                required property var modelData
                readonly property string identity:JSON.stringify([modelData.table,modelData.object,modelData.app])
                Label { Layout.fillWidth:true; text:modelData.app+" · "+modelData.table+" / "+modelData.object; elide:Text.ElideMiddle; textFormat:Text.PlainText; color:Theme.ink }
                Button { text:root.pendingPermission===identity?"Confirm removal":"Remove"; onClicked:{
                    if(root.pendingPermission!==identity){root.pendingPermission=identity;return}
                    root.pendingPermission=""
                    root.apply("revoke",JSON.stringify([modelData.table,modelData.object]),modelData.app)
                } }
                Button { visible:root.pendingPermission===identity; text:"Cancel"; onClicked:root.pendingPermission="" }
            }
        }
        Repeater {
            model:root.data.startup || []
            CheckBox { required property var modelData; text:modelData.name; checked:modelData.enabled; onClicked:root.apply("enable",modelData.id,checked?"1":"0") }
        }
        Label { visible:root.page==="autostart" && !!root.data.startup && !root.data.startup.length; color:Theme.muted; text:"No startup applications for OctoFox Desktop" }
        Repeater {
            model:root.data.defaults || []
            RowLayout {
                required property var modelData
                Label { text:modelData.label; color:Theme.ink; Layout.preferredWidth:110 }
                ComboBox { model:modelData.handlers; textRole:"name"; Layout.fillWidth:true
                    currentIndex:modelData.handlers.findIndex(h=>h.id===modelData.current)
                    onActivated:root.apply("default",modelData.mime,modelData.handlers[currentIndex].id)
                }
            }
        }
        ComboBox { visible:root.page==="power-profiles" && count>0; model:root.data.profiles || []; currentIndex:model.indexOf(root.data.current); onActivated:root.apply("profile","",currentText) }
        ColumnLayout {
            visible: root.page === "power-profiles" && !!root.data.page
            Layout.fillWidth: true
            Label { text: "Desktop session"; font.bold: true; color: Theme.ink }
            Repeater {
                model: [["blank","Turn off display"],["lock","Lock screen"]]
                RowLayout {
                    required property var modelData
                    Label { text: modelData[1]; color: Theme.ink; Layout.fillWidth: true }
                    ComboBox {
                        property var minutes: [0,1,2,5,10,15,30,60]
                        model: minutes.map(m => m ? m + " min" : "Never")
                        currentIndex: minutes.indexOf(root.data[modelData[0]])
                        onActivated: root.apply(modelData[0],"",minutes[currentIndex])
                    }
                }
            }
            RowLayout {
                visible: !!root.data.lidPresent
                Label { text: "When lid closes"; color: Theme.ink; Layout.fillWidth: true }
                ComboBox {
                    property var values: ["system","lock","ignore"]
                    model: ["System default","Lock screen","Stay awake"]
                    currentIndex: values.indexOf(root.data.lid)
                    onActivated: root.apply("lid","",values[currentIndex])
                }
            }
        }
        ColumnLayout {
            visible: root.page === "storage-devices"
            Layout.fillWidth: true
            CheckBox { text: "Automatically mount removable drives in OctoFox Desktop"; checked: !!root.data.automount; onClicked: root.apply("automount","",checked) }
            Label { visible: !!root.data.driveError || !root.data.drives?.length; text: root.data.driveError || "No removable volumes"; color: Theme.muted; Layout.fillWidth:true; wrapMode: Text.Wrap }
            Repeater {
                model: root.data.drives || []
                ColumnLayout {
                    required property var modelData
                    Label { text: modelData.name + " · " + root.sizeText(modelData.size) + (modelData.mounted.length ? " · " + modelData.mounted.join(", ") : ""); textFormat: Text.PlainText; color:Theme.ink; Layout.fillWidth:true; wrapMode:Text.WrapAnywhere }
                    RowLayout {
                        Button { text: modelData.mounted.length ? "Unmount" : "Mount"; onClicked: root.apply(modelData.mounted.length ? "unmount" : "mount",modelData.id,"") }
                        Button { text:"Safely eject"; enabled: modelData.eject; onClicked: root.apply("eject",modelData.id,"") }
                    }
                }
            }
            Label { text:"Thumbnail cache"; color:Theme.ink; font.bold:true }
            Label { visible: !!root.data.cache?.token; color:Theme.ink; text:root.sizeText(root.data.cache?.size || 0)+" · "+(root.data.cache?.count || 0)+" thumbnails" }
            RowLayout {
                Button { text:"Preview cleanup"; onClicked: root.apply("preview","","") }
                Button { visible: !!root.data.cache?.count; text:"Clear these thumbnails"; onClicked:root.apply("clear","",root.data.cache.token) }
            }
        }
        ColumnLayout {
            id:proxyForm
            visible: root.page === "system-proxy" && !!root.data.proxy
            Layout.fillWidth:true
            property bool edited: false
            property var saved: root.data.proxy
            function reload() {
                if (!saved) return
                mode.currentIndex=mode.modes.indexOf(saved.mode)
                pac.text=saved.url; httpHost.text=saved.http; httpsHost.text=saved.https
                httpPort.text=String(saved.httpPort || 8080); httpsPort.text=String(saved.httpsPort || 8080)
            }
            onSavedChanged: if(!edited) reload()
            onVisibleChanged: if(!visible) edited=false
            Label { text:"Proxy for applications using desktop network settings"; color:Theme.ink; wrapMode:Text.Wrap; Layout.fillWidth:true }
            ComboBox { id:mode; property var modes:["none","manual","auto"]; model:["Direct connection","Manual proxy","Automatic configuration"]; onActivated:proxyForm.edited=true }
            TextField { id:pac; visible:mode.currentIndex===2; Layout.fillWidth:true; placeholderText:"Configuration URL"; onTextEdited:proxyForm.edited=true }
            GridLayout {
                visible:mode.currentIndex===1; columns:3; Layout.fillWidth:true
                Label { text:"HTTP"; color:Theme.ink }
                TextField { id:httpHost; Layout.fillWidth:true; placeholderText:"Host"; onTextEdited:proxyForm.edited=true }
                TextField { id:httpPort; Layout.preferredWidth:75; placeholderText:"Port"; validator:IntValidator{bottom:1;top:65535} onTextEdited:proxyForm.edited=true }
                Label { text:"HTTPS"; color:Theme.ink }
                TextField { id:httpsHost; Layout.fillWidth:true; placeholderText:"Host"; onTextEdited:proxyForm.edited=true }
                TextField { id:httpsPort; Layout.preferredWidth:75; placeholderText:"Port"; validator:IntValidator{bottom:1;top:65535} onTextEdited:proxyForm.edited=true }
            }
            RowLayout {
                Button { text:"Apply"; enabled:proxyForm.edited && !root.data.busy; onClicked:{
                    root.apply("save","",JSON.stringify({mode:mode.modes[mode.currentIndex],url:pac.text,http:httpHost.text,httpPort:httpPort.text,https:httpsHost.text,httpsPort:httpsPort.text}))
                    proxyForm.edited=false
                }}
                Button { text:"Reset edits"; enabled:proxyForm.edited; onClicked:{proxyForm.edited=false;proxyForm.reload()} }
            }
        }
        Repeater {
            model:root.page==="sound-devices"?[["Outputs","outputs","sink","output"],["Microphones","inputs","source","input"],["Application mixer","streams","sink-input",""]]:[]
            ColumnLayout {
                id:group
                required property var modelData
                Layout.fillWidth:true
                Label { text:group.modelData[0]; font.bold:true; color:Theme.ink }
                Repeater {
                    model:root.data[group.modelData[1]] || []
                    ColumnLayout {
                        required property var modelData
                        readonly property string address:group.modelData[2]+"/"+modelData.id
                        Layout.fillWidth:true
                        Label { text:modelData.name; textFormat:Text.PlainText; elide:Text.ElideRight; Layout.fillWidth:true; color:Theme.ink }
                        RowLayout {
                            Slider { from:0;to:100;stepSize:1;value:modelData.level; Layout.fillWidth:true; onPressedChanged:if(!pressed)root.apply("volume",address,Math.round(value)) }
                            Label { text:modelData.level+"%";color:Theme.muted }
                            Button { text:modelData.mute?"Unmute":"Mute";onClicked:root.apply("mute",address,modelData.mute?0:1) }
                            Button { visible:!!group.modelData[3];enabled:modelData.device!==root.data[group.modelData[3]];text:enabled?"Set default":"Default";onClicked:root.apply("default",address,"") }
                        }
                    }
                }
            }
        }
    }
}
