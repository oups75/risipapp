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
        }
    }

    footer: RowLayout {
        spacing: 20
        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter

        RisipButton {
            id: addSipAccountButton
            text: qsTr("Add SIP account")
            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            Layout.preferredHeight: 31
            Layout.preferredWidth: 115
            border.width: 1
            border.color: "#000000"
            onClicked: stackView.push(addSipAccountComp)
        }

        RisipButton {
            id: resetButton
            text: qsTr("Reset all")
            border.width: 1
            border.color: "#000000"
            Layout.preferredWidth: 115
            Layout.preferredHeight: 31
            onClicked: Risip.resetSettings()
        }
    }

    ListView {
        id: sipAccountsListview
        anchors.fill: parent
        leftMargin: 20
        rightMargin: 20
        keyNavigationWraps: true
        snapMode: ListView.SnapOneItem
        clip: true
        spacing: 5
        model: Risip.allAccountsModel

        header: Label {
            width: parent ? parent.width : 0
            color: "#2b2626"
            text: qsTr("Manage SIP Accounts")
            renderType: Text.NativeRendering
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            topPadding: 20
            bottomPadding: 20
        }

        delegate: SwipeDelegate {
            required property string accountUri
            width: ListView.view.width
            height: 50
            text: accountUri
            font.bold: true
        }
    }

    Component {
        id: addSipAccountComp
        AddSipAccountPage {
            onCancelClicked:   stackView.pop()
            onSipAccountAdded: stackView.pop()
        }
    }
}
