import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property bool darkMode: false
    property int currentIndex: 0
    signal selected(int index)

    implicitHeight: 76
    implicitWidth: 340

    Rectangle {
        anchors.fill: parent
        radius: 26
        color: root.darkMode ? "#E52A2A2A" : "#EFFFFFFF"
        border.width: 1
        border.color: root.darkMode ? "#555555" : "#CFFFFFFF"

        Rectangle {
            anchors.fill: parent
            anchors.topMargin: 3
            anchors.leftMargin: 1
            anchors.rightMargin: 1
            radius: 25
            color: "transparent"
            border.width: 1
            border.color: root.darkMode ? "#333333" : "#55FFFFFF"
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            spacing: 2

            Repeater {
                model: [
                    { label: "Главная", mark: "●" },
                    { label: "Уроки", mark: "▦" },
                    { label: "ДЗ", mark: "□" },
                    { label: "Профиль", mark: "○" }
                ]

                delegate: Item {
                    required property int index
                    required property var modelData

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    Column {
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: modelData.mark
                            color: root.currentIndex === index ? "#F07832" : "#777777"
                            font.pixelSize: 17
                            font.weight: Font.Bold
                        }

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: modelData.label
                            color: root.currentIndex === index ? (root.darkMode ? "#FFFFFF" : "#171717") : "#858585"
                            font.pixelSize: 10
                            font.weight: root.currentIndex === index ? Font.DemiBold : Font.Normal
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.currentIndex = index
                            root.selected(index)
                        }
                    }
                }
            }
        }
    }
}
