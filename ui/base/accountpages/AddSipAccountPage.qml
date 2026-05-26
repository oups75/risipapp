/***********************************************************************************
**    Copyright (C) 2016  Petref Saraci
**    http://risip.io
**
**    This program is free software: you can redistribute it and/or modify
**    it under the terms of the GNU General Public License as published by
**    the Free Software Foundation, either version 3 of the License, or
**    (at your option) any later version.
**
**    This program is distributed in the hope that it will be useful,
**    but WITHOUT ANY WARRANTY; without even the implied warranty of
**    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
**    GNU General Public License for more details.
**
**    You have received a copy of the GNU General Public License
**    along with this program. See LICENSE.GPLv3
**    A copy of the license can be found also here <http://www.gnu.org/licenses/>.
**
************************************************************************************/
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Risip 1.0
import "../risipcomponents"

Page {
    id: root

    signal cancelClicked
    signal sipAccountAdded

    RisipAccountConfiguration {
        id: configuration
        userName: usernameInput.text
        password: passwordInput.text
        serverAddress: serverAddressInput.text
        proxyServer: proxyServerInput.text
        localPort: parseInt(localPortInput.text)
        randomLocalPort: parseInt(localPortInput.text)
        networkProtocol: networkTypeInput.currentIndex
    }

    header: ToolBar {
        focus: true

        background: Rectangle {
            implicitHeight: 40
            color: "#ffffff"
        }

        RowLayout {
            anchors.fill: parent
            spacing: 0

            Arrow { id: backArrowIcon; orientation: "left"; Layout.leftMargin: 10 }
            ToolButton {
                text: qsTr("Cancel")
                background: Rectangle { color: "#ffffff" }
                onClicked: root.cancelClicked()
            }
            Item { Layout.fillWidth: true }
            ToolButton {
                text: qsTr("Save")
                background: Rectangle { color: "#ffffff" }
                Layout.rightMargin: 5
                onClicked: { Risip.createAccount(configuration); root.sipAccountAdded() }
            }
        }
    }

    horizontalPadding: width * 0.10

    ColumnLayout {
        id: mainColumnLayout
        anchors.fill: parent
        spacing: 15

        TextField {
            id: usernameInput
            height: 40
            Layout.fillWidth: true
            placeholderText: qsTr("Username e.g tom")
        }

        TextField {
            id: passwordInput
            height: 40
            Layout.fillWidth: true
            placeholderText: qsTr("Password")
            echoMode: TextInput.Password
        }

        TextField {
            id: serverAddressInput
            height: 40
            Layout.fillWidth: true
            placeholderText: qsTr("SIP Server")
        }

        TextField {
            id: proxyServerInput
            height: 40
            Layout.fillWidth: true
            placeholderText: qsTr("Proxy Server")
        }

        ComboBox {
            id: networkTypeInput
            textRole: ""
            Layout.fillWidth: true
            model: ["UDP", "TCP", "TLS"]
            currentIndex: 0
        }

        TextField {
            id: localPortInput
            height: 40
            Layout.fillWidth: true
            placeholderText: qsTr("Local Port - optional")
        }
    }
}
