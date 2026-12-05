import QtQuick
import QtQuick.Shapes

Item {
    id: root
    property bool yellow: false
    function shoulder() {
        // The right Y sits behind the left X. Only the inner joining foot
        // flares out; the exposed outer end rounds directly into the screen lip.
        if (yellow)
            return "M 0 34 Q 8 34 14 23 L 23 9 Q 28 1 37 1 H " + (width-32)
                + " Q " + (width-23) + " 1 " + (width-18) + " 9 L " + (width-2)
                + " 28 Q " + (width+1) + " 34 " + (width-5) + " 34";
        return "M 5 34 Q -1 34 2 28 L 18 9 Q 23 1 32 1 H " + (width-33)
            + " Q " + (width-23) + " 1 " + (width-18) + " 10 L " + (width-10)
            + " 23 Q " + (width-5) + " 34 " + width + " 34";
    }
    function topHighlight() {
        if (yellow) return shoulder();
        // Light catches the crown; it does not trace the exposed left foot.
        return "M 18 9 Q 23 1 32 1 H " + (width-33)
            + " Q " + (width-23) + " 1 " + (width-18) + " 10";
    }
    // Mount at the existing lower screen lip. The curved feet join the bezel;
    // no separate rail or strip is painted over the chassis.
    Shape {
        x: 0; y: 2; width: root.width; height: root.height
        ShapePath {
            strokeColor: Theme.surfaceColor("#0a101e1d"); strokeWidth: 10
            fillColor: "transparent"; joinStyle: ShapePath.RoundJoin
            PathSvg { path: root.shoulder() }
        }
        ShapePath {
            strokeColor: Theme.surfaceColor("#14101e1d"); strokeWidth: 6
            fillColor: "transparent"; joinStyle: ShapePath.RoundJoin
            PathSvg { path: root.shoulder() }
        }
        ShapePath {
            strokeColor: Theme.surfaceColor("#24101e1d"); strokeWidth: 3
            fillColor: "transparent"; joinStyle: ShapePath.RoundJoin
            PathSvg { path: root.shoulder() }
        }
    }
    Shape {
        anchors.fill: parent
        ShapePath {
            strokeColor: "transparent"
            fillGradient: LinearGradient {
                x1: 0; y1: 0; x2: 0; y2: root.height
                GradientStop { position: 0; color: Theme.chassisCrown }
                GradientStop { position: 1; color: Theme.chassis }
            }
            PathSvg { path: root.shoulder() + " V " + root.height + " H 0 Z" }
        }
        ShapePath {
            strokeColor: "transparent"
            fillGradient: LinearGradient {
                x1: 0; y1: 1; x2: 0; y2: 34
                GradientStop { position: 0; color: root.yellow ? Qt.lighter(Theme.yellow,1.15) : Qt.lighter(Theme.chassisTop,1.22) }
                GradientStop { position: 1; color: root.yellow ? Theme.yellow : Theme.chassis }
            }
            PathSvg { path: root.shoulder() + " L " + root.width + " 34 H 0 Z" }
        }
        ShapePath {
            strokeColor: root.yellow ? Qt.lighter(Theme.yellow,1.35) : Theme.rim
            strokeWidth: 1; fillColor: "transparent"; joinStyle: ShapePath.RoundJoin
            PathSvg { path: root.topHighlight() }
        }
    }
}
