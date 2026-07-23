pragma Singleton

import QtQuick

QtObject {
    readonly property color canvas: "#090B10"
    readonly property color surface: "#E6171B23"
    readonly property color surfaceRaised: "#F01C222C"
    readonly property color surfaceSoft: "#B8242B36"
    readonly property color surfaceHover: "#2EFFFFFF"
    readonly property color surfacePressed: "#20FFFFFF"
    readonly property color stroke: "#24FFFFFF"
    readonly property color strokeStrong: "#3DFFFFFF"
    readonly property color textPrimary: "#F7F9FC"
    readonly property color textSecondary: "#ABB4C2"
    readonly property color textTertiary: "#77808D"
    readonly property color accent: "#72E0C2"
    readonly property color accentSoft: "#2E72E0C2"
    readonly property color info: "#82AFFF"
    readonly property color success: "#72E0C2"
    readonly property color warning: "#F5C76B"

    readonly property int space1: 4
    readonly property int space2: 8
    readonly property int space3: 12
    readonly property int space4: 16
    readonly property int space5: 24
    readonly property int space6: 32
    readonly property int space7: 48

    readonly property int radiusSmall: 8
    readonly property int radiusMedium: 12
    readonly property int radiusLarge: 18
    readonly property int radiusWindow: 26
    readonly property int radiusDock: 24

    readonly property int typeCaption: 12
    readonly property int typeBody: 14
    readonly property int typeTitle: 20
    readonly property int typeDisplay: 34

    readonly property int motionFast: 110
    readonly property int motionNormal: 180
}
