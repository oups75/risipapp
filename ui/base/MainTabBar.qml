import QtQuick
import QtQuick.Controls

TabBar {
    id: root
    height: 50
    currentIndex: 0

    TabButton {
        contentItem: Image {
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            sourceSize: Qt.size(24, 24)
            source: parent.checked
                ? "qrc:/images/icons/48/PhoneBookRed.png"
                : "qrc:/images/icons/48/PhoneBookBlack.png"
        }
    }

    TabButton {
        contentItem: Image {
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            sourceSize: Qt.size(24, 24)
            source: parent.checked
                ? "qrc:/images/icons/48/PhoneRed.png"
                : "qrc:/images/icons/48/PhoneBlack.png"
        }
    }

    TabButton {
        contentItem: Image {
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            sourceSize: Qt.size(24, 24)
            source: parent.checked
                ? "qrc:/images/icons/48/MessageRed.png"
                : "qrc:/images/icons/48/MessageBlack.png"
        }
    }

    TabButton {
        contentItem: Image {
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            sourceSize: Qt.size(24, 24)
            source: parent.checked
                ? "qrc:/images/icons/48/SettingsRed.png"
                : "qrc:/images/icons/48/SettingsBlack.png"
        }
    }
}
