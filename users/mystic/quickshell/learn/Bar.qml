import Quickshell
import QtQuick

// Variants makes one copy of its child for every item in the model,
// here one bar per monitor.
Variants {
    model: Quickshell.screens

    PanelWindow {
        id: bar

        required property var modelData
        screen: modelData

        // At the bottom, so it does not collide with Noctalia's bar.
        anchors {
            bottom: true
            left: true
            right: true
        }
        implicitHeight: 32
        color: "#1e1e2e"

        // A property you define. Everything that reads it updates by itself.
        property int clicks: 0

        Text {
            anchors {
                left: parent.left
                leftMargin: 12
                verticalCenter: parent.verticalCenter
            }
            text: "clicked " + bar.clicks + " times"
            color: "#cdd6f4"
            font.family: "Maple Mono NF"

            MouseArea {
                anchors.fill: parent
                onClicked: bar.clicks += 1
            }
        }

        Text {
            anchors.centerIn: parent
            text: Time.text
            color: "#cdd6f4"
            font.family: "Maple Mono NF"
        }
    }
}
