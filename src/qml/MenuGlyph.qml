import QtQuick
import QtQuick.Shapes

Item {
    id: root
    property string glyph: ""
    property color ink: Theme.ink
    readonly property var paths: ({
        "files-grid": "M3 3 H10 V10 H3 Z M14 3 H21 V10 H14 Z M3 14 H10 V21 H3 Z M14 14 H21 V21 H14 Z",
        "files-list": "M3 5 H21 M3 12 H21 M3 19 H21",
        "files-dual": "M2 4 H22 V20 H2 Z M12 4 V20",
        "files-copy": "M4 7 H15 V22 H4 Z M9 4 V2 H20 V17 H18",
        "files-cut": "M8 8 L21 20 M8 16 L21 3 M8 6 A3 3 0 1 0 2 6 A3 3 0 1 0 8 6 M8 18 A3 3 0 1 0 2 18 A3 3 0 1 0 8 18",
        "files-paste": "M8 5 H4 V22 H20 V5 H16 M8 2 H16 V7 H8 Z",
        "files-trash": "M3 5 H21 M8 5 V2 H16 V5 M6 8 L7 21 H17 L18 8 M10 10 V17 M14 10 V17",
        "files-edit": "M3 21 L5 15 L17 3 L21 7 L9 19 Z M14 6 L18 10",
        "browser-home": "M2 11 L12 3 L22 11 M5 9 V21 H10 V14 H14 V21 H19 V9",
        "bookmark": "M6 3 H18 V21 L12 16 L6 21 Z",
        "reload": "M20 9 A8.5 8.5 0 1 0 20 16 M20 3 V9 H14",
        "more": "M4 12 H5 M11.5 12 H12.5 M19 12 H20",
        "ship": "M6 11 Q7 4 12 4 Q17 4 18 11 M2 12 Q12 7 22 12 Q24 15 12 18 Q0 15 2 12 Z M7 19 L5 22 M17 19 L19 22 M9 13 H10 M14 13 H15",
        "bell": "M4 17 H20 L18 14 V9 Q18 3 12 3 Q6 3 6 9 V14 Z M9 20 Q12 24 15 20 M12 1 V3",
        "back": "M16 4 L8 12 L16 20",
        "key": "M3 8 A5 5 0 1 0 13 8 A5 5 0 1 0 3 8 M12 11 L22 21 M17 16 L20 13 M20 19 L23 16",
        "info": "M2 12 A10 10 0 1 0 22 12 A10 10 0 1 0 2 12 M12 7 V8 M12 11 V17",
        "chevron": "M8 4 L16 12 L8 20",
        "settings": "M9 2 H15 V5 L18 7 L21 6 L23 11 L20 13 V16 L22 18 L18 22 L15 20 H12 L10 22 L5 19 L6 16 L4 13 L1 12 L3 7 H6 L9 5 Z M8 12 A4 4 0 1 0 16 12 A4 4 0 1 0 8 12",
        "power": "M12 2 V11 M6 5 A9 9 0 1 0 18 5",
        "desktop": "M2 3 H22 V17 H2 Z M8 22 H16 M12 17 V22",
        "sun": "M8 12 A4 4 0 1 0 16 12 A4 4 0 1 0 8 12 M12 1 V4 M12 20 V23 M1 12 H4 M20 12 H23 M4 4 L6 6 M18 18 L20 20 M4 20 L6 18 M18 6 L20 4",
        "wifi": "M2 8 Q12 -1 22 8 M5 12 Q12 5 19 12 M8 16 Q12 12 16 16 M11 20 H13",
        "bluetooth": "M12 1 L19 7 L5 18 M12 23 L19 17 L5 6 M12 1 V23",
        "airplane": "M10 2 L14 2 L15 9 L23 14 V17 L15 14 V20 L18 22 H6 L9 20 V14 L1 17 V14 L9 9 Z",
        "download": "M12 2 V16 M6 10 L12 16 L18 10 M3 18 V22 H21 V18",
        "battery": "M2 6 H20 V18 H2 Z M22 10 V14 M5 9 H14 V15 H5 Z",
        "clock": "M2 12 A10 10 0 1 0 22 12 A10 10 0 1 0 2 12 M12 5 V12 L17 15",
        "storage": "M5 2 H19 V22 H5 Z M8 5 H16 M8 17 H10 M8 12 H16",
        "pictures": "M2 5 H19 V22 H2 Z M6 5 V1 H23 V18 H19 M5 18 L9 12 L12 16 L15 13 L18 18",
        "close": "M6 6 L18 18 M18 6 L6 18",
        "send": "M3 3 L22 12 L3 21 L7 12 Z M7 12 H16",
        "game-controller": "M7 6 H17 Q20 6 21 10 L23 17 Q23 21 19 19 L16 16 H8 L5 19 Q1 21 1 17 L3 10 Q4 6 7 6 Z M7 9 V15 M4 12 H10 M16 10 V11 M19 13 V14",
        "file": "M6 2 H14 L20 8 V22 H6 Z M14 2 V8 H20 M9 12 H17 M9 16 H17",
        "search": "M3 10 A7 7 0 1 0 17 10 A7 7 0 1 0 3 10 M15 15 L22 22",
        "group": "M8 4 A3 3 0 1 0 8 10 A3 3 0 1 0 8 4 M2 21 V18 Q2 13 8 13 Q14 13 14 18 V21 M16 4 A3 3 0 0 1 16 10 M17 13 Q22 13 22 18 V21",
        "community": "M8 22 V3 H19 V22 M8 22 H3 V9 H8 M19 22 H23 V12 H19 M11 7 H12 M15 7 H16 M11 11 H12 M15 11 H16 M11 15 H12 M15 15 H16 M12 22 V19 H15 V22",
        "friend": "M9 3 A4 4 0 1 0 9 11 A4 4 0 1 0 9 3 M2 22 V19 Q2 14 9 14 Q13 14 15 17 M16 20 L19 23 L24 16",
        "chat": "M5 3 H19 Q22 3 22 6 V15 Q22 18 19 18 H10 L5 22 V18 Q2 18 2 15 V6 Q2 3 5 3 Z M6 9 H18 M6 13 H14",
        "expand": "M9 3 H3 V9 M3 3 L10 10 M15 21 H21 V15 M21 21 L14 14",
        "collapse": "M3 3 L10 10 M4 10 H10 V4 M21 21 L14 14 M14 20 V14 H20",
        "microphone": "M9 5 A3 3 0 0 1 15 5 V12 A3 3 0 0 1 9 12 Z M6 10 V12 Q6 18 12 18 Q18 18 18 12 V10 M12 18 V22 M8 22 H16",
        "speaker": "M3 9 H7 L13 4 V20 L7 15 H3 Z M16 8 Q20 12 16 16 M19 5 Q25 12 19 19",
        "speaker-muted": "M3 9 H7 L13 4 V20 L7 15 H3 Z M17 9 L23 15 M23 9 L17 15",
        "microphone-muted": "M9 5 A3 3 0 0 1 15 5 V12 A3 3 0 0 1 9 12 Z M6 10 V12 Q6 18 12 18 Q18 18 18 12 V10 M12 18 V22 M8 22 H16 M3 3 L21 21",
        "guide": "M3 4 Q8 2 12 5 Q16 2 21 4 V20 Q16 18 12 21 Q8 18 3 20 Z M12 5 V21",
        "party": "M8 3 A3 3 0 1 0 8 9 A3 3 0 1 0 8 3 M16 5 A3 3 0 1 0 16 11 A3 3 0 1 0 16 5 M2 21 V16 Q8 10 13 16 V21 M14 14 Q20 12 22 18 V21",
        "boxes": "M3 3 H21 V21 H3 Z M3 9 H21 M3 15 H21 M9 3 V21 M15 3 V21",
        "care": "M9 3 H15 V9 H21 V15 H15 V21 H9 V15 H3 V9 H9 Z",
        "play": "M6 3 L21 12 L6 21 Z",
        "pause": "M7 4 V20 M17 4 V20",
        "grip": "M8 5 H9 M15 5 H16 M8 12 H9 M15 12 H16 M8 19 H9 M15 19 H16",
        "folder": "M2 6 H10 L13 9 H22 V21 H2 Z",
        "arrow-up": "M12 21 V3 M5 10 L12 3 L19 10",
        "arrow-down": "M12 3 V21 M5 14 L12 21 L19 14",
        "shield": "M12 2 L21 6 V12 Q21 19 12 23 Q3 19 3 12 V6 Z",
        "star": "M12 2 L15 9 L23 10 L17 15 L19 23 L12 19 L5 23 L7 15 L1 10 L9 9 Z",
        "shop": "M3 9 L5 3 H19 L21 9 V12 H3 Z M5 12 V21 H19 V12 M10 21 V15 H15 V21",
        "profile": "M3 4 H21 V20 H3 Z M8 8 A2 2 0 1 0 8 12 A2 2 0 1 0 8 8 M5 17 Q8 12 11 17 M15 8 H18 M15 12 H18 M15 16 H18",
        "journey": "M3 5 L9 3 L15 6 L21 3 V19 L15 22 L9 19 L3 21 Z M9 3 V19 M15 6 V22",
        "trophy": "M7 3 H17 V10 Q17 16 12 16 Q7 16 7 10 Z M7 5 H3 V9 Q3 12 8 12 M17 5 H21 V9 Q21 12 16 12 M12 16 V21 M7 21 H17",
        "star": "M12 2 L15 8 L22 9 L17 14 L18 22 L12 18 L6 22 L7 14 L2 9 L9 8 Z",
        "shirt": "M8 3 L3 5 L1 10 L6 12 V22 H18 V12 L23 10 L21 5 L16 3 Q16 7 12 7 Q8 7 8 3 Z",
        "pencil": "M4 16 L16 4 Q17 3 18 4 L20 6 Q21 7 20 8 L8 20 L3 21 Z M14 6 L18 10 M4 16 L8 20",
        "privacy": "M12 2 L21 6 V12 Q21 19 12 23 Q3 19 3 12 V6 Z M9 12 V9 A3 3 0 0 1 15 9 V12 M8 12 H16 V18 H8 Z",
        "companion": "M4 7 Q2 1 8 4 Q12 1 16 4 Q22 1 20 7 V16 Q12 23 4 16 Z M8 11 V13 M16 11 V13"
    })
    Shape {
        width: 24; height: 24
        scale: Math.min(root.width,root.height)/24; transformOrigin: Item.TopLeft
        ShapePath {
            strokeColor: root.ink; strokeWidth: 1.7; fillColor: "transparent"
            joinStyle: ShapePath.RoundJoin; capStyle: ShapePath.RoundCap
            PathSvg { path: root.paths[root.glyph] || "M4 4 H20 V20 H4 Z M8 8 H16 V16 H8 Z" }
        }
    }
}
