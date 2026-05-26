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

import "../risipcomponents"
import Risip 1.0

Page {
    id: root

    property RisipPhoneContact phoneContact: RisipContactManager.activePhoneContact

    signal backClicked
    signal favoriteClicked

    header: ToolBar {
        focus: true
        background: Rectangle {
            implicitHeight: 40
            color: "#ffffff"
        }

        RowLayout {
            anchors.fill: parent

            Arrow { orientation: "left" }
            ToolButton { text: qsTr("Contacts"); flat: true; onClicked: root.backClicked() }
            Item { Layout.fillWidth: true }
            ToolButton { text: qsTr("Favorite"); flat: true; onClicked: root.favoriteClicked() }
        }
    } // end of header

    ListView {
        id: phoneNumberViewer
        anchors.fill: parent
        clip: true
        snapMode: ListView.SnapToItem

        model: phoneContact.phoneNumbersModel
        delegate: phoneNumberDelegate

        header: ColumnLayout {
            id: contactHeader
            width: parent ? parent.width : 0
            spacing: 20

            Item { Layout.preferredHeight: 20 }

            Rectangle {
                id: contactIconBox
                width: 80
                height: 80
                radius: width * 0.5
                Layout.alignment: Qt.AlignHCenter

                Label {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: phoneContact.initials
                    visible: contactIcon.status !== Image.Ready
                }

                Image {
                    id: contactIcon
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectCrop
                    source: "image://contactIcon/" + phoneContact.fullName
                    sourceSize: Qt.size(80, 80)
                }
            }

            Label {
                id: contactNameLabel
                font.bold: true
                text: phoneContact.fullName
                Layout.alignment: Qt.AlignHCenter
            }

            Item { Layout.preferredHeight: 10 }
        }
    }

    Component {
        id: phoneNumberDelegate

        SwipeDelegate {
            id: phoneNumberItem
            required property string fullNumber
            required property string countryCode
            width: ListView.view.width
            height: 55

            onClicked: RisipCallManager.callPhone(fullNumber)

            contentItem: RowLayout {
                CountryFlag {
                    id: countryFlagIcon
                    code: countryCode
                }

                Label {
                    id: phoneNumberLabel
                    text: fullNumber
                    Layout.fillWidth: true
                }
            }
        }
    }
}
