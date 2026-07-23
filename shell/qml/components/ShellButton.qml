import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ModernLinux.Shell

Button {
    id: root

    property string iconName: "launcher"
    property bool showLabel: false
    property bool selected: false
    property int iconSize: 19

    hoverEnabled: true
    leftPadding: root.showLabel ? Theme.space3 : 0
    rightPadding: root.showLabel ? Theme.space3 : 0
    topPadding: 0
    bottomPadding: 0
    implicitWidth: root.showLabel
        ? contentRow.implicitWidth + leftPadding + rightPadding
        : 36
    implicitHeight: 34

    Accessible.name: root.text
    Accessible.role: Accessible.Button

    background: Rectangle {
        radius: Theme.radiusSmall
        color: root.down
            ? Theme.surfacePressed
            : root.hovered || root.visualFocus
                ? Theme.surfaceHover
                : root.selected ? Theme.accentSoft : "transparent"
        border.width: root.visualFocus ? 1 : 0
        border.color: Theme.accent

        Behavior on color {
            ColorAnimation { duration: Theme.motionFast }
        }
    }

    contentItem: RowLayout {
        id: contentRow
        spacing: Theme.space2

        ShellIcon {
            Layout.preferredWidth: root.iconSize
            Layout.preferredHeight: root.iconSize
            name: root.iconName
            color: root.selected ? Theme.accent : Theme.textPrimary
        }

        Text {
            visible: root.showLabel
            text: root.text
            color: Theme.textPrimary
            font.pixelSize: Theme.typeCaption
            font.weight: root.selected ? Font.DemiBold : Font.Medium
        }
    }
}
