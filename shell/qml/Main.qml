pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Window
import ModernLinux.Shell

ApplicationWindow {
    id: root

    required property string surfaceMode
    required property string shellVersion

    readonly property bool panelMode: root.surfaceMode === "panel"
    readonly property bool dockMode: root.surfaceMode === "dock"

    width: root.panelMode ? 1200 : root.dockMode ? 548 : 1040
    height: root.panelMode ? 48 : root.dockMode ? 72 : 640
    minimumWidth: root.panelMode || root.dockMode ? 0 : 840
    minimumHeight: root.panelMode || root.dockMode ? 0 : 520
    visible: false
    color: "transparent"
    title: "ModernShell · Phase 0"
    flags: Qt.FramelessWindowHint

    Loader {
        anchors.fill: parent
        sourceComponent: root.panelMode
            ? panelComponent
            : root.dockMode ? dockComponent : laboratoryComponent
    }

    Component {
        id: panelComponent

        PanelSurface {}
    }

    Component {
        id: dockComponent

        DockSurface {}
    }

    Component {
        id: laboratoryComponent

        LaboratorySurface {
            shellVersion: root.shellVersion
            onRequestMove: root.startSystemMove()
            onRequestClose: root.close()
        }
    }
}
