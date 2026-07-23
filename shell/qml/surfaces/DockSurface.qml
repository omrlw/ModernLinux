import QtQuick
import QtQuick.Layouts
import ModernLinux.Shell

Rectangle {
    id: root

    property bool launcherActive: false

    radius: Theme.radiusDock
    color: Theme.surface
    border.width: 1
    border.color: Theme.strokeStrong

    RowLayout {
        anchors.centerIn: parent
        spacing: Theme.space1

        DockItem {
            label: "Applications"
            iconName: "launcher"
            active: root.launcherActive
            onTriggered: root.launcherActive = !root.launcherActive
        }

        Rectangle {
            Layout.preferredWidth: 1
            Layout.preferredHeight: 30
            color: Theme.stroke
        }

        DockItem {
            label: "Browser"
            iconName: "browser"
            running: true
        }

        DockItem {
            label: "Files"
            iconName: "files"
            running: true
        }

        DockItem {
            label: "Ghostty"
            iconName: "terminal"
            active: true
            running: true
        }

        Rectangle {
            Layout.preferredWidth: 1
            Layout.preferredHeight: 30
            color: Theme.stroke
        }

        DockItem {
            label: "Settings"
            iconName: "settings"
        }

        DockItem {
            label: "Power"
            iconName: "power"
        }
    }
}
