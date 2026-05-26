/***********************************************************************************
**    Copyright (C) 2016  Petref Saraci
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
import QtQuick.Controls.Material
import QtQuick.Layouts

import Risip 1.0
import "../risipcomponents"

Page {
    id: root

    Material.theme: Material.Light
    Material.background: "#FFFFFF"
    Material.accent: "#db0000"
    Material.foreground: "#000000"
    Material.primary: "#FFFFFF"

    property RisipAccount sipAccount: Risip.defaultAccount
    signal signedIn

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: loginForm

        Pane {
            id: loginForm
            leftPadding: root.width * 0.10
            rightPadding: root.width * 0.10

            contentItem: ColumnLayout {
                id: inputLayout
                spacing: 10

                Item { Layout.fillHeight: true }

                ComboBox {
                    id: sipAccountsCombobox
                    textRole: "accountUri"
                    model: Risip.allAccountsModel
                    Layout.fillWidth: true
                    onActivated: {
                        sipAccount = Risip.accountForUri(currentText)
                        uernameInput.text = sipAccount.configuration.userName
                        passwordInput.text = sipAccount.configuration.password
                        Risip.setDefaultAccount(sipAccount.configuration.uri)
                    }
                }

                TextField {
                    id: uernameInput
                    objectName: "usernameInput"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    placeholderText: qsTr("Username")
                }

                TextField {
                    id: passwordInput
                    objectName: "passwordInput"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40
                    echoMode: TextInput.Password
                    placeholderText: qsTr("Password")
                }

                RisipButton {
                    id: loginButton
                    objectName: "loginButton"
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: 20
                    width: 80
                    text: qsTr("Sign in")
                    onClicked: sipAccount.login()
                }

                Item { Layout.fillHeight: true }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.bottomMargin: 20
                    spacing: 15

                    RisipButton {
                        id: allSipAccountsButton
                        text: qsTr("All SIP Accounts")
                        onClicked: stackView.push(sipAccountsComp)
                    }
                }
            }
        }
    }

    Component {
        id: sipAccountsComp
        SipAccountsPage {
            onCancelClicked: stackView.pop()
        }
    }
}
