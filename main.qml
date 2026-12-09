
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 1000
    height: 600
    title: "Automotive Digital Instrument Cluster"
    color: "#101820"

    property int speed: 0
    property int rpm: 1200
    property int fuel: 75
    property int temperature: 90

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            speed = (speed + 5) % 181
            rpm = 1000 + (speed * 30) % 6000
            fuel = Math.max(0, fuel - (speed % 20 === 0 ? 1 : 0))
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 35
        spacing: 25

        Text {
            text: "VEHICLE DIGITAL COCKPIT"
            color: "#55D6BE"
            font.pixelSize: 24
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 25

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "#1D2B36"
                radius: 20

                Column {
                    anchors.centerIn: parent
                    spacing: 15

                    Text {
                        text: "SPEED"
                        color: "#AAB8C2"
                        font.pixelSize: 20
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: speed
                        color: "#FFFFFF"
                        font.pixelSize: 100
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "km/h"
                        color: "#55D6BE"
                        font.pixelSize: 25
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "#1D2B36"
                radius: 20

                Column {
                    anchors.centerIn: parent
                    spacing: 20

                    Text {
                        text: "ENGINE RPM"
                        color: "#AAB8C2"
                        font.pixelSize: 20
                    }

                    Text {
                        text: rpm
                        color: "#FFFFFF"
                        font.pixelSize: 65
                        font.bold: true
                    }

                    Text {
                        text: "FUEL: " + fuel + "%"
                        color: "#55D6BE"
                        font.pixelSize: 23
                    }

                    Text {
                        text: "ENGINE TEMP: " + temperature + "°C"
                        color: "#FFFFFF"
                        font.pixelSize: 18
                    }
                }
            }
        }

        Text {
            text: "DEMO MODE | SIMULATED VEHICLE DATA"
            color: "#AAB8C2"
            font.pixelSize: 14
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
