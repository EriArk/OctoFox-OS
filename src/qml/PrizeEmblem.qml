import QtQuick

Item {
    id:root
    property string kind: "beaten"
    property bool bright: false
    property bool gallery: false
    readonly property bool garment: kind==="outfit_slot" || kind==="clothing"
    // Only display the enamel rim on the desktop shelf and collection tiles.
    readonly property color trim: garment ? "#98dcb6" : kind==="workshop" ? "#90d6ee"
        : kind==="hardcore" ? "#f3a196" : kind==="completed" ? "#debaf5" : "#ffd884"
    Loader {
        active: root.gallery; anchors.centerIn: parent
        width: parent.width*.84; height: width
        sourceComponent: Rectangle {
            radius: width/2; border.color: Qt.darker(root.trim,1.5)
            gradient: Gradient {
                GradientStop { position: 0; color: Qt.lighter(root.trim,1.28) }
                GradientStop { position: .42; color: root.trim }
                GradientStop { position: .7; color: Qt.darker(root.trim,1.18) }
                GradientStop { position: 1; color: root.trim }
            }
            Rectangle {
                anchors.fill:parent; anchors.margins: Math.max(2,parent.width*.03)
                radius: width/2; color: "transparent"; border.color:"#aeffffff"
            }
        }
    }
    Rectangle {
        anchors.centerIn:parent;width:parent.width*.72;height:width;radius:width/2
        rotation:-12;color:root.bright?"#263b48":"#26353c";border.color:"#a6bcb3";border.width:1
        gradient:Gradient {GradientStop {position:0;color:"#52646a"} GradientStop {position:.5;color:"#243238"} GradientStop {position:1;color:"#101a23"}}
        Rectangle {anchors.fill:parent;anchors.margins:5;radius:width/2;color:"transparent";border.width:1;border.color:root.gallery?Qt.alpha(root.trim,.48):"#547477"}
        Rectangle {x:width*.17;y:height*.10;width:parent.width*.48;height:parent.height*.16;radius:height/2;rotation:-20;color:"#effff4";opacity:.13}
    }
    MenuGlyph {
        anchors.centerIn: parent
        width: parent.width*.40; height: width
        visible: root.gallery && root.kind!=="completed"
        glyph: root.garment ? "shirt" : root.kind==="workshop" ? "boxes" : root.kind==="hardcore" ? "shield" : "trophy"
        ink: root.trim
    }
    Canvas {
        visible: !root.gallery || root.kind==="completed"
        anchors.fill:parent
        onWidthChanged:requestPaint()
        onHeightChanged:requestPaint()
        onPaint:{
            const c=getContext("2d");c.reset();const s=Math.min(width,height),x=width/2,y=height/2;
            const g=c.createLinearGradient(0,y-s*.3,0,y+s*.3);g.addColorStop(0,"#fff2b6");g.addColorStop(.48,"#efc46c");g.addColorStop(1,"#b57d32");
            c.fillStyle=g;c.strokeStyle="#ffdf98";c.lineWidth=Math.max(1,s*.008);c.beginPath();
            for(let i=0;i<8;++i){const a=i*Math.PI/4-Math.PI/2,r=s*(i%2?.09:.29);if(i===0)c.moveTo(x+Math.cos(a)*r,y+Math.sin(a)*r);else c.lineTo(x+Math.cos(a)*r,y+Math.sin(a)*r)}
            c.closePath();c.fill();c.stroke();c.fillStyle="#fff3ca";c.beginPath();c.arc(x+s*.25,y-s*.22,s*.025,0,Math.PI*2);c.fill();
        }
    }
    Text {visible: !root.gallery;anchors.horizontalCenter:parent.horizontalCenter;y:parent.height*.76;text:root.kind==="outfit_slot"?"LOOK":root.kind==="clothing"?"WARDROBE":root.kind==="hardcore"?"HARDCORE":root.kind==="completed"?"100%":"VICTORY";color:"#f9df9f";font.pixelSize:Math.max(8,parent.width*.065);font.letterSpacing:2}
}
