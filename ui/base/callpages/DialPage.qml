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
    id: dialPage

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Item { Layout.fillHeight: true }

        TextField {
            id: contactInput
            objectName: "contactInput"
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            Layout.bottomMargin: 40
            placeholderText: qsTr("Enter Name or Number")
            font.pointSize: 32
        }

        GridLayout {
            id: phoneNumbersLayout
            objectName: "phoneNumbersLayout"
            Layout.alignment: Qt.AlignHCenter
            columns: 3
            rows: 4
            rowSpacing: 25
            columnSpacing: 60

            Repeater {
                model: ["1","2","3","4","5","6","7","8","9","*","0","#"]
                delegate: ToolButton {
                    required property string modelData
                    text: modelData
                    font.bold: true
                    font.pointSize: 40
                    onClicked: contactInput.text += modelData
                }
            }
        }

        Item { Layout.fillHeight: true }

        RisipButton {
            id: callButton
            objectName: "callButton"
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Call")
            onClicked: RisipCallManager.callSIPContact(contactInput.text)
        }

        Item { Layout.preferredHeight: 30 }
    }
}
