import QtQuick
import QtQuick.Controls
import ModernLinux.Shell

Item {
    id: root

    property string label: "Application"
    property string iconName: "launcher"
    property bool active: false
    property bool running: false

    signal triggered()

    implicitWidth: 50
    implicitHeight: 56

    ShellButton {
        id: button
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: 44
        height: 44
        text: root.label
        iconName: root.iconName
        iconSize: 22
        selected: root.active
        onClicked: root.triggered()

        ToolTip.visible: hovered
        ToolTip.delay: 450
        ToolTip.text: root.label
    }

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        width: root.active ? 16 : root.running ? 5 : 0
        height: 3
        radius: height / 2
        color: root.active ? Theme.accent : Theme.textTertiary

        Behavior on width {
            NumberAnimation {
                duration: Theme.motionNormal
                easing.type: Easing.OutCubic
            }
        }
    }
}
