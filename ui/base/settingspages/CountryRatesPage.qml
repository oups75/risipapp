/***********************************************************************************
**    Copyright (C) 2016  Petref Saraci
**    http://risip.io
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

GenericSettingsPage {
    id: root

    CountryListViewPage {
        id: countryListPage
        anchors.fill: parent

        delegate: listViewDelegate
    }

    Component {
        id: listViewDelegate

        SwipeDelegate {
            id: countryItem
            required property string countryCode
            required property string countryName
            required property string countryPrefix
            required property string countryRate
            width: ListView.view.width
            height: 60

            onClicked: countryListPage.countrySelected()

            contentItem: RowLayout {
                spacing: 8

                Rectangle {
                    id: countryFlagBorder
                    width: 41
                    height: 41
                    border.color: "#aaaaaa"
                    border.width: 1

                    Image {
                        id: countryFlag
                        anchors.fill: parent
                        fillMode: Image.Pad
                        horizontalAlignment: Image.AlignHCenter
                        verticalAlignment: Image.AlignVCenter
                        source: "image://countryFlags/" + countryCode
                        sourceSize: Qt.size(40, 24)
                    }
                }

                Label {
                    id: countryNameLabel
                    text: countryName //from model
                    Layout.fillWidth: true
                    leftPadding: 12
                }

                Label {
                    id: prefixLabel
                    text: qsTr("(+%1)").arg(countryPrefix) //from model
                }

                Label {
                    id: rateLabel
                    text: countryRate //from model
                    leftPadding: 10
                }
            }
        }
    } //end of component delegate
}
