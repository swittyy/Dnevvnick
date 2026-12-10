import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 420
    height: 860
    minimumWidth: 340
    minimumHeight: 600
    visible: true
    title: "Dnevvnick"
    color: "#F3F3F0"

    property color ink: "#171717"
    property color muted: "#858585"
    property color orange: "#F07832"

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#FAFAF8" }
            GradientStop { position: 0.62; color: "#F1F1EE" }
            GradientStop { position: 1.0; color: "#EAEAE6" }
        }
    }

    ScrollView {
        id: page
        anchors.fill: parent
        anchors.bottomMargin: 96
        clip: true
        contentWidth: availableWidth

        ColumnLayout {
            width: page.availableWidth
            spacing: 22

            RowLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                Layout.topMargin: 24
                spacing: 12

                Rectangle {
                    Layout.preferredWidth: 42
                    Layout.preferredHeight: 42
                    radius: 14
                    color: "#171717"

                    Text {
                        anchors.centerIn: parent
                        text: "DN"
                        color: "#FFFFFF"
                        font.pixelSize: 14
                        font.weight: Font.Black
                        font.letterSpacing: -0.5
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 1

                    Text {
                        text: "Dnevvnick"
                        color: window.ink
                        font.pixelSize: 19
                        font.weight: Font.Bold
                    }

                    Text {
                        text: "ТВОЙ УЧЕБНЫЙ ПРОСТРАНСТВО"
                        color: window.muted
                        font.pixelSize: 8
                        font.letterSpacing: 1.1
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: 20
                    color: "#E6E6E2"
                    border.color: "#FFFFFF"

                    Text {
                        anchors.centerIn: parent
                        text: "•••"
                        color: window.ink
                        font.pixelSize: 15
                        font.weight: Font.Bold
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                spacing: 5

                Text {
                    text: "ПОНЕДЕЛЬНИК  ·  DEMO"
                    color: window.orange
                    font.pixelSize: 10
                    font.weight: Font.Bold
                    font.letterSpacing: 1.4
                }

                Text {
                    text: "Привет!"
                    color: window.ink
                    font.pixelSize: 34
                    font.weight: Font.Bold
                    font.letterSpacing: -1.2
                }

                Text {
                    text: "Вот твой учебный день."
                    color: window.muted
                    font.pixelSize: 14
                }
            }

            GlassCard {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                implicitHeight: 174

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 9

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "СЕЙЧАС"
                            color: window.orange
                            font.pixelSize: 10
                            font.weight: Font.Bold
                            font.letterSpacing: 1.5
                        }

                        Item { Layout.fillWidth: true }

                        Rectangle {
                            width: 7
                            height: 7
                            radius: 4
                            color: window.orange
                        }

                        Text {
                            text: "ДЕМО-РАСПИСАНИЕ"
                            color: window.muted
                            font.pixelSize: 8
                            font.letterSpacing: 0.7
                        }
                    }

                    Text {
                        text: "Математика"
                        color: window.ink
                        font.pixelSize: 25
                        font.weight: Font.Bold
                    }

                    Text {
                        text: "Кабинет 12  ·  08:30–09:15"
                        color: window.muted
                        font.pixelSize: 12
                    }

                    Item { Layout.fillHeight: true }

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Следующий урок"
                            color: window.muted
                            font.pixelSize: 11
                        }

                        Item { Layout.fillWidth: true }

                        Text {
                            text: "Информатика  →"
                            color: window.ink
                            font.pixelSize: 11
                            font.weight: Font.DemiBold
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                spacing: 12

                GlassCard {
                    Layout.fillWidth: true
                    implicitHeight: 112

                    ColumnLayout {
                        anchors.fill: parent
                        spacing: 5

                        Text {
                            text: "УРОКОВ"
                            color: window.muted
                            font.pixelSize: 9
                            font.weight: Font.Bold
                            font.letterSpacing: 1.1
                        }

                        Text {
                            text: "05"
                            color: window.ink
                            font.pixelSize: 30
                            font.weight: Font.Bold
                        }

                        Text {
                            text: "сегодня"
                            color: window.muted
                            font.pixelSize: 10
                        }
                    }
                }

                GlassCard {
                    Layout.fillWidth: true
                    implicitHeight: 112

                    ColumnLayout {
                        anchors.fill: parent
                        spacing: 5

                        Text {
                            text: "ДОМАШКА"
                            color: window.muted
                            font.pixelSize: 9
                            font.weight: Font.Bold
                            font.letterSpacing: 1.1
                        }

                        Text {
                            text: "03"
                            color: window.orange
                            font.pixelSize: 30
                            font.weight: Font.Bold
                        }

                        Text {
                            text: "задания"
                            color: window.muted
                            font.pixelSize: 10
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                spacing: 12

                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: "Расписание"
                        color: window.ink
                        font.pixelSize: 21
                        font.weight: Font.Bold
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Весь день  ↗"
                        color: window.muted
                        font.pixelSize: 11
                    }
                }

                Repeater {
                    model: [
                        { time: "08:30", subject: "Математика", room: "Кабинет 12", active: true },
                        { time: "09:25", subject: "Информатика", room: "Компьютерный класс", active: false },
                        { time: "10:20", subject: "Русский язык", room: "Кабинет 8", active: false },
                        { time: "11:25", subject: "История", room: "Кабинет 21", active: false },
                        { time: "12:20", subject: "Физика", room: "Кабинет 14", active: false }
                    ]

                    delegate: GlassCard {
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: 76

                        RowLayout {
                            anchors.fill: parent
                            spacing: 12

                            Text {
                                text: modelData.time
                                color: modelData.active ? window.orange : window.muted
                                font.pixelSize: 12
                                font.weight: Font.Bold
                                Layout.preferredWidth: 43
                            }

                            Rectangle {
                                Layout.preferredWidth: 3
                                Layout.preferredHeight: 35
                                radius: 2
                                color: modelData.active ? window.orange : "#D7D7D2"
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 3

                                Text {
                                    text: modelData.subject
                                    color: window.ink
                                    font.pixelSize: 13
                                    font.weight: Font.DemiBold
                                }

                                Text {
                                    text: modelData.room
                                    color: window.muted
                                    font.pixelSize: 10
                                }
                            }

                            Text {
                                text: "↗"
                                color: "#A0A09A"
                                font.pixelSize: 17
                            }
                        }
                    }
                }
            }

            GlassCard {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                Layout.bottomMargin: 20
                implicitHeight: 68

                RowLayout {
                    anchors.fill: parent
                    spacing: 11

                    Text {
                        text: "i"
                        color: window.orange
                        font.pixelSize: 20
                        font.weight: Font.Bold
                    }

                    Text {
                        text: "Пока здесь демонстрационные данные. Подключение к официальному API будет добавлено после получения доступа."
                        color: "#555550"
                        font.pixelSize: 10
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                }
            }
        }
    }

    BottomNav {
        id: navigation
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        width: Math.min(parent.width - 32, 380)
        onSelected: function(index) {
            // Navigation destinations will be connected as the other screens are added.
        }
    }
}
