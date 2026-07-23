import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import ModernLinux.Shell

Rectangle {
    id: root

    required property string shellVersion

    signal requestClose()
    signal requestMove()

    radius: Theme.radiusWindow
    color: Theme.canvas
    border.width: 1
    border.color: Theme.strokeStrong
    clip: true

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#182030" }
            GradientStop { position: 0.55; color: Theme.canvas }
            GradientStop { position: 1.0; color: "#0A1217" }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.space6
        spacing: Theme.space5

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 38

            DragHandler {
                target: null
                acceptedButtons: Qt.LeftButton
                onActiveChanged: if (active) root.requestMove()
            }

            RowLayout {
                anchors.fill: parent
                spacing: Theme.space3

                Rectangle {
                    Layout.preferredWidth: 34
                    Layout.preferredHeight: 34
                    radius: Theme.radiusSmall
                    color: Theme.accentSoft
                    border.width: 1
                    border.color: Theme.accent

                    Text {
                        anchors.centerIn: parent
                        text: "M"
                        color: Theme.accent
                        font.pixelSize: Theme.typeBody
                        font.weight: Font.Bold
                    }
                }

                ColumnLayout {
                    spacing: 0

                    Text {
                        text: "ModernShell"
                        color: Theme.textPrimary
                        font.pixelSize: Theme.typeBody
                        font.weight: Font.DemiBold
                    }

                    Text {
                        text: "Development laboratory"
                        color: Theme.textSecondary
                        font.pixelSize: Theme.typeCaption
                    }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    Layout.preferredWidth: 32
                    Layout.preferredHeight: 32
                    radius: width / 2
                    color: closeArea.containsMouse
                        ? Theme.surfaceHover : Theme.surfaceSoft
                    border.width: 1
                    border.color: Theme.stroke

                    Text {
                        anchors.centerIn: parent
                        text: "×"
                        color: Theme.textPrimary
                        font.pixelSize: 18
                    }

                    MouseArea {
                        id: closeArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.requestClose()
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space5

            ColumnLayout {
                Layout.fillWidth: true
                spacing: Theme.space3

                Text {
                    text: "A Linux desktop with\n+its own point of view."
                    color: Theme.textPrimary
                    font.pixelSize: Theme.typeDisplay
                    font.weight: Font.DemiBold
                    lineHeight: 1.05
                }

                Text {
                    Layout.maximumWidth: 610
                    text: "Native behavior, measured performance, and one coherent interface. The first executable foundation is running now."
                    color: Theme.textSecondary
                    font.pixelSize: Theme.typeBody
                    lineHeight: 1.35
                    wrapMode: Text.WordWrap
                }
            }

            StatusPill {
                label: "Phase 0 · Running"
                indicatorColor: Theme.success
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space4

            ArchitectureCard {
                Layout.fillWidth: true
                eyebrow: "REFERENCE BASE"
                title: "Fedora"
                description: "Stable product baseline, upstream-friendly packaging, and broad vendor support."
                accentColor: Theme.info
            }

            ArchitectureCard {
                Layout.fillWidth: true
                eyebrow: "COMPOSITOR"
                title: "KWin"
                description: "Wayland composition, input, outputs, windows, and frame scheduling during 0.x."
                accentColor: Theme.warning
            }

            ArchitectureCard {
                Layout.fillWidth: true
                eyebrow: "EXPERIENCE"
                title: "ModernShell"
                description: "Qt 6 shell surfaces, design language, interaction policy, and product identity."
                accentColor: Theme.accent
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            radius: Theme.radiusMedium
            color: Theme.surface
            border.width: 1
            border.color: Theme.stroke

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: Theme.space4
                anchors.rightMargin: Theme.space4
                spacing: Theme.space4

                Text {
                    text: "Runtime"
                    color: Theme.textSecondary
                    font.pixelSize: Theme.typeCaption
                }

                Text {
                    text: RuntimeContext.desktopName + " · "
                        + RuntimeContext.sessionType.toUpperCase()
                    color: Theme.textPrimary
                    font.pixelSize: Theme.typeCaption
                    font.weight: Font.DemiBold
                }

                Rectangle {
                    Layout.preferredWidth: 1
                    Layout.preferredHeight: 22
                    color: Theme.stroke
                }

                Text {
                    text: OutputModel.available
                        ? OutputModel.primaryName || "Unnamed output"
                        : "Outputs unavailable"
                    color: Theme.textPrimary
                    font.pixelSize: Theme.typeCaption
                }

                Text {
                    visible: OutputModel.available
                    text: "DPR "
                        + OutputModel.primaryDevicePixelRatio.toFixed(2)
                    color: Theme.textSecondary
                    font.pixelSize: Theme.typeCaption
                }

                Item { Layout.fillWidth: true }

                Text {
                    text: "ModernShell " + root.shellVersion
                    color: Theme.textSecondary
                    font.pixelSize: Theme.typeCaption
                }
            }
        }
    }
}
