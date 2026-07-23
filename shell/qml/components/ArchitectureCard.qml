import QtQuick
import QtQuick.Layouts
import ModernLinux.Shell

Rectangle {
    id: root

    property string eyebrow: "LAYER"
    property string title: "Component"
    property string description: "Responsibility"
    property color accentColor: Theme.accent

    implicitHeight: 174
    radius: Theme.radiusLarge
    color: Theme.surfaceSoft
    border.width: 1
    border.color: Theme.stroke

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.space5
        spacing: Theme.space3

        Rectangle {
            Layout.preferredWidth: 34
            Layout.preferredHeight: 4
            radius: height / 2
            color: root.accentColor
        }

        Text {
            text: root.eyebrow
            color: root.accentColor
            font.pixelSize: 10
            font.weight: Font.DemiBold
            font.letterSpacing: 1.4
        }

        Text {
            Layout.fillWidth: true
            text: root.title
            color: Theme.textPrimary
            font.pixelSize: Theme.typeTitle
            font.weight: Font.DemiBold
        }

        Text {
            Layout.fillWidth: true
            Layout.fillHeight: true
            text: root.description
            color: Theme.textSecondary
            font.pixelSize: Theme.typeBody
            lineHeight: 1.25
            wrapMode: Text.WordWrap
        }
    }
}
