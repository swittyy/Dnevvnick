import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property string selectedTheme: "light"
    property string selectedAccent: "orange"
    property bool burst: false
    property real holdProgress: 0
    property int stage: 0

    signal completed(string theme, string accent)

    readonly property color accentColor: selectedAccent === "orange" ? "#F07832" : "#222222"
    readonly property color pageColor: selectedTheme === "dark" ? "#171717" : "#F4F4F1"
    readonly property color inkColor: selectedTheme === "dark" ? "#F5F5F2" : "#171717"
    readonly property color mutedColor: selectedTheme === "dark" ? "#A3A39E" : "#858585"
    readonly property color glassColor: selectedTheme === "dark" ? "#292929" : "#E8FFFFFF"

    Rectangle {
        anchors.fill: parent
        color: root.pageColor

        Rectangle {
            width: parent.width * 0.9
            height: width
            radius: width / 2
            x: parent.width * 0.35
            y: -height * 0.55
            color: root.selectedTheme === "dark" ? "#20FFFFFF" : "#35F07832"
        }

        Rectangle {
            width: parent.width * 0.72
            height: width
            radius: width / 2
            x: -width * 0.45
            y: parent.height * 0.68
            color: root.selectedTheme === "dark" ? "#12FFFFFF" : "#18F07832"
        }
    }

    Repeater {
        model: 20

        delegate: Rectangle {
            required property int index
            property real angle: index * 18
            property real distance: 70 + (index % 4) * 23
            width: 7 + (index % 3) * 2
            height: width
            radius: width / 2
            color: index % 4 === 0 ? root.accentColor : (root.selectedTheme === "dark" ? "#EEEEEE" : "#242424")
            x: root.width / 2 - width / 2 + (root.burst ? Math.cos(angle * Math.PI / 180) * distance : 0)
            y: root.height * 0.49 - height / 2 + (root.burst ? Math.sin(angle * Math.PI / 180) * distance : 0)
            opacity: root.burst && root.stage === 0 ? 0.9 : 0
            scale: root.burst ? 1 : 0.2
            Behavior on x { NumberAnimation { duration: 520; easing.type: Easing.OutCubic } }
            Behavior on y { NumberAnimation { duration: 520; easing.type: Easing.OutCubic } }
            Behavior on opacity { NumberAnimation { duration: 250 } }
            Behavior on scale { NumberAnimation { duration: 420; easing.type: Easing.OutBack } }
        }
    }

    Item {
        anchors.fill: parent
        visible: root.stage === 0
        opacity: visible ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 280 } }

        ColumnLayout {
            anchors.centerIn: parent
            width: Math.min(parent.width - 52, 360)
            spacing: 0

            Item { Layout.fillHeight: true; Layout.preferredHeight: 1 }

            Rectangle {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: 76
                Layout.preferredHeight: 76
                radius: 25
                color: root.inkColor

                Text {
                    anchors.centerIn: parent
                    text: "D."
                    color: root.pageColor
                    font.pixelSize: 35
                    font.weight: Font.Black
                    font.letterSpacing: -2
                }
            }

            Text {
                Layout.topMargin: 24
                Layout.alignment: Qt.AlignHCenter
                text: "Dnevvnick"
                color: root.inkColor
                font.pixelSize: 36
                font.weight: Font.Bold
                font.letterSpacing: -1.5
            }

            Text {
                Layout.topMargin: 9
                Layout.alignment: Qt.AlignHCenter
                text: "ТВОЙ УЧЕБНЫЙ РИТМ"
                color: root.mutedColor
                font.pixelSize: 10
                font.weight: Font.DemiBold
                font.letterSpacing: 2.4
            }

            Item { Layout.preferredHeight: 48 }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 62
                radius: 22
                color: root.selectedTheme === "dark" ? "#303030" : "#FFFFFF"
                border.width: 1
                border.color: root.selectedTheme === "dark" ? "#454545" : "#FFFFFF"

                Rectangle {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: parent.width * root.holdProgress
                    radius: parent.radius
                    color: root.accentColor
                    opacity: 0.16
                }

                Text {
                    anchors.centerIn: parent
                    text: root.holdProgress > 0.05 ? "УДЕРЖИВАЙ..." : "Зажми, чтобы начать"
                    color: root.inkColor
                    font.pixelSize: 14
                    font.weight: Font.DemiBold
                }

                MouseArea {
                    anchors.fill: parent
                    onPressed: holdAnimation.start()
                    onReleased: {
                        if (root.holdProgress < 1) {
                            holdAnimation.stop()
                            root.holdProgress = 0
                        }
                    }
                    onCanceled: {
                        holdAnimation.stop()
                        root.holdProgress = 0
                    }
                }
            }

            Text {
                Layout.topMargin: 13
                Layout.alignment: Qt.AlignHCenter
                text: "НЕБОЛЬШОЙ ШАГ — И МОЖНО НАЧИНАТЬ"
                color: root.mutedColor
                font.pixelSize: 8
                font.letterSpacing: 1.1
            }

            Item { Layout.fillHeight: true; Layout.preferredHeight: 1 }
        }
    }

    Item {
        anchors.fill: parent
        visible: root.stage === 1
        opacity: visible ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 380 } }

        ColumnLayout {
            anchors.fill: parent
            anchors.leftMargin: 25
            anchors.rightMargin: 25
            anchors.topMargin: 30
            anchors.bottomMargin: 24
            spacing: 0

            Text {
                text: "ПЕРСОНАЛИЗАЦИЯ"
                color: root.accentColor
                font.pixelSize: 10
                font.weight: Font.Bold
                font.letterSpacing: 1.8
            }

            Text {
                Layout.topMargin: 12
                text: "Настроим\nпод тебя."
                color: root.inkColor
                font.pixelSize: 34
                font.weight: Font.Bold
                lineHeight: 0.95
            }

            Text {
                Layout.topMargin: 9
                text: "Это можно будет изменить позже."
                color: root.mutedColor
                font.pixelSize: 13
            }

            Text {
                Layout.topMargin: 32
                text: "ТЕМА"
                color: root.mutedColor
                font.pixelSize: 10
                font.weight: Font.Bold
                font.letterSpacing: 1.5
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12
                spacing: 11

                Repeater {
                    model: [
                        { id: "light", title: "Светлая", bg: "#F4F4F1", fg: "#171717" },
                        { id: "dark", title: "Тёмная", bg: "#202020", fg: "#F5F5F2" }
                    ]

                    delegate: Item {
                        required property var modelData
                        Layout.fillWidth: true
                        Layout.preferredHeight: 112

                        Rectangle {
                            anchors.fill: parent
                            radius: 20
                            color: modelData.bg
                            border.width: root.selectedTheme === modelData.id ? 2 : 1
                            border.color: root.selectedTheme === modelData.id ? root.accentColor : "#30A0A09A"

                            Rectangle {
                                x: 13
                                y: 13
                                width: 35
                                height: 35
                                radius: 11
                                color: modelData.fg

                                Text {
                                    anchors.centerIn: parent
                                    text: "D."
                                    color: modelData.bg
                                    font.pixelSize: 17
                                    font.weight: Font.Black
                                }
                            }

                            Text {
                                anchors.left: parent.left
                                anchors.bottom: parent.bottom
                                anchors.leftMargin: 14
                                anchors.bottomMargin: 13
                                text: modelData.title
                                color: modelData.fg
                                font.pixelSize: 12
                                font.weight: Font.DemiBold
                            }

                            Rectangle {
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.margins: 12
                                width: 18
                                height: 18
                                radius: 9
                                color: root.selectedTheme === modelData.id ? root.accentColor : "transparent"
                                border.width: 1
                                border.color: root.selectedTheme === modelData.id ? root.accentColor : "#888888"

                                Text {
                                    anchors.centerIn: parent
                                    text: "✓"
                                    color: "#FFFFFF"
                                    visible: root.selectedTheme === modelData.id
                                    font.pixelSize: 11
                                }
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: root.selectedTheme = modelData.id
                        }
                    }
                }
            }

            Text {
                Layout.topMargin: 27
                text: "АКЦЕНТНЫЙ ЦВЕТ"
                color: root.mutedColor
                font.pixelSize: 10
                font.weight: Font.Bold
                font.letterSpacing: 1.5
            }

            RowLayout {
                Layout.topMargin: 13
                spacing: 12

                Repeater {
                    model: [
                        { id: "orange", title: "Оранжевый", color: "#F07832" },
                        { id: "mono", title: "Монохром", color: "#242424" }
                    ]

                    delegate: Rectangle {
                        required property var modelData
                        Layout.preferredWidth: 142
                        Layout.preferredHeight: 44
                        radius: 15
                        color: root.selectedTheme === "dark" ? "#292929" : "#FFFFFF"
                        border.width: root.selectedAccent === modelData.id ? 2 : 1
                        border.color: root.selectedAccent === modelData.id ? root.accentColor : "#20A0A09A"

                        Row {
                            anchors.centerIn: parent
                            spacing: 8

                            Rectangle {
                                width: 15
                                height: 15
                                radius: 8
                                color: modelData.color
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            Text {
                                text: modelData.title
                                color: root.inkColor
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: root.selectedAccent = modelData.id
                        }
                    }
                }
            }

            Item { Layout.fillHeight: true }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                radius: 20
                color: root.accentColor

                Text {
                    anchors.centerIn: parent
                    text: "Продолжить  →"
                    color: "#FFFFFF"
                    font.pixelSize: 14
                    font.weight: Font.Bold
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.completed(root.selectedTheme, root.selectedAccent)
                }
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                Layout.topMargin: 12
                text: "DNEVVNICK  /  НАСТРОЙКИ МОЖНО ИЗМЕНИТЬ ПОЗЖЕ"
                color: root.mutedColor
                font.pixelSize: 7
                font.letterSpacing: 0.8
            }
        }
    }

    NumberAnimation {
        id: holdAnimation
        target: root
        property: "holdProgress"
        from: 0
        to: 1
        duration: 1150
        onFinished: {
            root.burst = true
            transitionTimer.start()
        }
    }

    Timer {
        id: transitionTimer
        interval: 480
        onTriggered: root.stage = 1
    }
}
