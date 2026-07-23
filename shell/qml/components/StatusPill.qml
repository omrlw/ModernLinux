import QtQuick
import QtQuick.Layouts
import ModernLinux.Shell

Rectangle {
    id: root

    property string label: "Ready"
    property color indicatorColor: Theme.success
    property bool showIndicator: true
    property bool compact: false

    implicitWidth: content.implicitWidth + Theme.space4 * 2
    implicitHeight: compact ? 30 : 36
    radius: height / 2
    color: Theme.surfaceSoft
    border.width: 1
    border.color: Theme.stroke

    RowLayout {
        id: content
        anchors.centerIn: parent
        spacing: Theme.space2

        Rectangle {
            visible: root.showIndicator
            Layout.preferredWidth: 7
            Layout.preferredHeight: 7
            radius: width / 2
            color: root.indicatorColor
        }

        Text {
            text: root.label
            color: Theme.textPrimary
            font.pixelSize: Theme.typeCaption
            font.weight: Font.Medium
        }
    }
}
