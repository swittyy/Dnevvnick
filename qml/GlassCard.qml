import QtQuick

Item {
    id: root

    default property alias contentData: content.data
    property bool darkMode: false

    implicitHeight: 140
    implicitWidth: 160

    Rectangle {
        anchors.fill: parent
        anchors.topMargin: 5
        radius: 25
        color: "#10000000"
    }

    Rectangle {
        anchors.fill: parent
        radius: 25
        color: root.darkMode ? "#D92A2A2A" : "#DFFFFFFF"
        border.width: 1
        border.color: root.darkMode ? "#555555" : "#BFFFFFFF"
        clip: true

        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: parent.height * 0.48
            radius: parent.radius
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#75FFFFFF" }
                GradientStop { position: 1.0; color: "#00FFFFFF" }
            }
        }

        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: "transparent"
            border.width: 1
            border.color: root.darkMode ? "#303030" : "#55FFFFFF"
        }
    }

    Item {
        id: content
        anchors.fill: parent
        anchors.margins: 18
    }
}
