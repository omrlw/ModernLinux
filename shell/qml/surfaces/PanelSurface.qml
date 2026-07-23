import QtQuick
import QtQuick.Layouts
import ModernLinux.Shell

Rectangle {
    id: root

    property bool launcherActive: false
    property bool quickSettingsActive: false

    radius: Theme.radiusLarge
    color: Theme.surface
    border.width: 1
    border.color: Theme.strokeStrong

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.space3
        anchors.rightMargin: Theme.space3
        spacing: Theme.space3

        ShellButton {
            text: "Modern"
            iconName: "launcher"
            showLabel: true
            selected: root.launcherActive
            onClicked: root.launcherActive = !root.launcherActive
        }

        ShellButton {
            text: "Desktop"
            iconName: "desktop"
            showLabel: true
        }

        Item { Layout.fillWidth: true }

        StatusPill {
            compact: true
            label: "Space 1"
            indicatorColor: Theme.info
        }

        RowLayout {
            spacing: Theme.space1

            ShellButton {
                text: "Network"
                iconName: "network"
            }

            ShellButton {
                text: "Sound"
                iconName: "volume"
            }

            ShellButton {
                text: "Quick settings"
                iconName: "settings"
                selected: root.quickSettingsActive
                onClicked: root.quickSettingsActive = !root.quickSettingsActive
            }

            Rectangle {
                Layout.preferredWidth: 1
                Layout.preferredHeight: 18
                color: Theme.stroke
            }

            Text {
                text: Qt.formatTime(RuntimeContext.now, "HH:mm")
                color: Theme.textPrimary
                font.pixelSize: Theme.typeCaption
                font.weight: Font.DemiBold
            }
        }
    }
}
