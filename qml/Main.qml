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
    title: "Dnevnik++"
    color: "#F5F6FA"

    property color ink: "#20243A"
    property color muted: "#85899B"
    property color accent: "#6658D3"
    property color surface: "#FFFFFF"

    header: Rectangle {
        color: window.surface
        height: 64

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 22
            anchors.rightMargin: 22
            spacing: 10

            Rectangle {
                Layout.preferredWidth: 34
                Layout.preferredHeight: 34
                radius: 11
                color: "#EEEAFE"

                Text {
                    anchors.centerIn: parent
                    text: "D+"
                    color: window.accent
                    font.pixelSize: 15
                    font.weight: Font.Bold
                }
            }

            Text {
                text: "Dnevnik++"
                color: window.ink
                font.pixelSize: 19
                font.weight: Font.DemiBold
                Layout.fillWidth: true
            }

            Text {
                text: "DEMO"
                color: window.accent
                font.pixelSize: 10
                font.weight: Font.Bold
                font.letterSpacing: 1.2
            }
        }

        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 1
            color: "#ECEEF4"
        }
    }

    ScrollView {
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 20

            ColumnLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                Layout.topMargin: 26
                spacing: 5

                Text {
                    text: "ДОБРОЕ УТРО!"
                    color: window.accent
                    font.pixelSize: 11
                    font.weight: Font.Bold
                    font.letterSpacing: 1.5
                }

                Text {
                    text: "Твой учебный день"
                    color: window.ink
                    font.pixelSize: 27
                    font.weight: Font.Bold
                }

                Text {
                    text: "Вот что сегодня в расписании"
                    color: window.muted
                    font.pixelSize: 14
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                spacing: 12

                MetricCard {
                    Layout.fillWidth: true
                    title: "Уроков сегодня"
                    value: "5"
                    detail: "Понедельник"
                    valueColor: window.accent
                }

                MetricCard {
                    Layout.fillWidth: true
                    title: "Средний балл"
                    value: "4.7"
                    detail: "За четверть"
                    valueColor: "#258765"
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
                        font.pixelSize: 19
                        font.weight: Font.Bold
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Сегодня"
                        color: window.accent
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                    }
                }

                Repeater {
                    model: [
                        { time: "08:30", subject: "Математика", room: "Кабинет 12" },
                        { time: "09:25", subject: "Информатика", room: "Компьютерный класс" },
                        { time: "10:20", subject: "Русский язык", room: "Кабинет 8" },
                        { time: "11:25", subject: "История", room: "Кабинет 21" },
                        { time: "12:20", subject: "Физика", room: "Кабинет 14" }
                    ]

                    delegate: Rectangle {
                        required property var modelData

                        Layout.fillWidth: true
                        Layout.preferredHeight: 76
                        radius: 16
                        color: window.surface
                        border.color: "#ECEEF4"
                        border.width: 1

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 15
                            anchors.rightMargin: 15
                            spacing: 13

                            Text {
                                text: modelData.time
                                color: window.accent
                                font.pixelSize: 13
                                font.weight: Font.Bold
                                Layout.preferredWidth: 48
                            }

                            Rectangle {
                                Layout.preferredWidth: 3
                                Layout.preferredHeight: 36
                                radius: 2
                                color: window.accent
                            }

                            ColumnLayout {
                                spacing: 4
                                Layout.fillWidth: true

                                Text {
                                    text: modelData.subject
                                    color: window.ink
                                    font.pixelSize: 14
                                    font.weight: Font.DemiBold
                                }

                                Text {
                                    text: modelData.room
                                    color: window.muted
                                    font.pixelSize: 11
                                }
                            }

                            Text {
                                text: "›"
                                color: "#B3B6C3"
                                font.pixelSize: 24
                            }
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.leftMargin: 22
                Layout.rightMargin: 22
                Layout.bottomMargin: 24
                Layout.preferredHeight: 64
                radius: 16
                color: "#EEEAFE"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    spacing: 12

                    Text {
                        text: "i"
                        color: window.accent
                        font.pixelSize: 20
                        font.weight: Font.Bold
                    }

                    Text {
                        text: "Это демонстрационные данные. Подключение к аккаунту появится позже."
                        color: "#51479A"
                        font.pixelSize: 11
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                }
            }
        }
    }

    component MetricCard: Rectangle {
        property string title
        property string value
        property string detail
        property color valueColor

        Layout.preferredHeight: 126
        radius: 18
        color: window.surface
        border.color: "#ECEEF4"
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 15
            spacing: 5

            Text {
                text: title
                color: window.muted
                font.pixelSize: 11
            }

            Text {
                text: value
                color: valueColor
                font.pixelSize: 29
                font.weight: Font.Bold
            }

            Text {
                text: detail
                color: window.muted
                font.pixelSize: 10
            }
        }
    }
}
