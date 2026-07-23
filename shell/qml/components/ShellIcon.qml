import QtQuick
import QtQuick.Shapes
import ModernLinux.Shell

Item {
    id: root

    property string name: "launcher"
    property color color: Theme.textPrimary
    property real strokeWidth: 1.7

    implicitWidth: 20
    implicitHeight: 20

    function iconPath(iconName) {
        const paths = {
            "launcher": "M4 4h6v6H4z M14 4h6v6h-6z M4 14h6v6H4z M14 14h6v6h-6z",
            "desktop": "M3 5h18v12H3z M8 21h8 M12 17v4",
            "browser": "M12 3a9 9 0 1 0 0 18a9 9 0 1 0 0-18 M3 12h18 M12 3c2.5 2.4 3.8 5.4 3.8 9S14.5 18.6 12 21 M12 3C9.5 5.4 8.2 8.4 8.2 12s1.3 6.6 3.8 9",
            "files": "M3 7h7l2 2h9v11H3z M3 7V5h7l2 2",
            "terminal": "M4 5h16v14H4z M7 9l3 3-3 3 M12.5 15h4.5",
            "settings": "M12 8a4 4 0 1 0 0 8a4 4 0 1 0 0-8 M12 2v3 M12 19v3 M2 12h3 M19 12h3 M4.9 4.9 7 7 M17 17l2.1 2.1 M19.1 4.9 17 7 M7 17l-2.1 2.1",
            "network": "M4 10c4.4-4 11.6-4 16 0 M7 13.5c2.8-2.5 7.2-2.5 10 0 M10.2 17c1-1 2.6-1 3.6 0 M12 20h.01",
            "volume": "M4 10v4h4l5 4V6l-5 4H4 M16 9c1.6 1.7 1.6 4.3 0 6 M18.5 6.5c3.2 3 3.2 8 0 11",
            "power": "M12 3v9 M6.3 6.3a8 8 0 1 0 11.4 0",
            "search": "M10.5 4a6.5 6.5 0 1 0 0 13a6.5 6.5 0 1 0 0-13 M15.2 15.2 21 21"
        }
        return paths[iconName] || paths.launcher
    }

    Shape {
        anchors.fill: parent

        ShapePath {
            strokeColor: root.color
            strokeWidth: root.strokeWidth
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: root.iconPath(root.name)
            }
        }
    }
}
