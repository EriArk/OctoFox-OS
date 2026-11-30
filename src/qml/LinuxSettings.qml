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
