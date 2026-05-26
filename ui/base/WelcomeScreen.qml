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

import "risipcomponents"

Page {
    id: root

    Material.theme: Material.Light
    Material.background: "#FFFFFF"
    Material.accent: "#db0000"
    Material.foreground: "#000000"
    Material.primary: "#FFFFFF"

    signal enterClicked

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        SwipeView {
            id: swipeView
            objectName: "swipeView"
            Layout.fillWidth: true
            Layout.preferredHeight: root.height * 0.80

            Item {
                id: page1

                Image {
                    id: image1
                    fillMode: Image.PreserveAspectCrop
                    anchors.fill: parent
                    source: "qrc:/images/businessman-calling-phone.jpg"
                    sourceSize: Qt.size(parent.width, parent.height)
                }
            }

            Item {
                id: page2

                Image {
                    id: image2
                    fillMode: Image.PreserveAspectCrop
                    anchors.fill: parent
                    source: "qrc:/images/multiscreen.png"
                    sourceSize: Qt.size(parent.width, parent.height)
                }
            }

            Rectangle {
                id: page3

                color: "#ffffff"

                Image {
                    id: image3
                    fillMode: Image.PreserveAspectCrop
                    anchors.fill: parent
                    source: "qrc:/images/calling.jpeg"
                    sourceSize: Qt.size(parent.width, parent.height)
                }
            }
        }

        Item { Layout.fillHeight: true }

        PageIndicator {
            id: pageIndicator
            objectName: "pageIndicator"
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 10
            currentIndex: swipeView.currentIndex
            spacing: 15
            count: swipeView.count
            interactive: true
        }

        Item { Layout.fillHeight: true }

        RisipButton {
            id: enterButton
            objectName: "enterButton"
            text: qsTr("Let's start")
            Layout.alignment: Qt.AlignHCenter
            Layout.bottomMargin: 50
            onClicked: root.enterClicked()
        }
    }
}
