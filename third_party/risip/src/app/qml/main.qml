import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    visible: true
    width: 480
    height: 854
    title: "SIP Phone"

    Rectangle {
        anchors.fill: parent
        color: "#f5f5f5"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 16

            Text {
                text: "SIP Phone (Phase 1)"
                font.pixelSize: 32
                font.bold: true
                Layout.alignment: Qt.AlignHCenter
            }

            TextField {
                id: uriInput
                placeholderText: "sip:user@example.com"
                Layout.fillWidth: true
                font.pixelSize: 18
            }

            Button {
                text: "Call"
                Layout.fillWidth: true
                Layout.preferredHeight: 56
                font.pixelSize: 16
                onClicked: {
                    console.log("Dialing:", uriInput.text)
                }
            }

            Text {
                text: "Status: Ready"
                Layout.alignment: Qt.AlignHCenter
                font.pixelSize: 14
            }
        }
    }
}
