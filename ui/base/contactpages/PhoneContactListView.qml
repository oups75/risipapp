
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
import QtQml.Models

import Risip 1.0

Page {
    id: phoneContactsPageView

    property string filterPattern: ""

    signal contactClicked

    SortFilterProxyModel {
        id: proxyModel
        model: RisipContactManager.phoneContactsModel
        filters: [
            FunctionFilter {
                property string pattern: filterPattern
                component RoleData: QtObject { property string fullName }
                function filter(data: RoleData): bool {
                    if (pattern.length === 0) return true
                    return data.fullName.toLowerCase().includes(pattern.toLowerCase())
                }
                onPatternChanged: proxyModel.invalidate()
            }
        ]
        sorters: [
            RoleSorter { roleName: "fullName" }
        ]
    }

    ListView {
        id: contactListView
        clip: true
        snapMode: ListView.SnapToItem
        model: proxyModel
        cacheBuffer: 700
        anchors.fill: parent
        focus: true

        delegate: contactListViewDelegate
    }

    //list item delegate
    Component {
        id: contactListViewDelegate

        SwipeDelegate {
            id: contactItem
            required property string fullName
            required property string initials
            width: ListView.view.width
            height: 70

            onClicked: {
                RisipContactManager.setActivePhoneContact(fullName)
                phoneContactsPageView.contactClicked()
            }

            contentItem: RowLayout {
                spacing: 10

                Rectangle {
                    id: contactIconBox
                    Layout.preferredWidth: 45
                    Layout.preferredHeight: 45
                    Layout.leftMargin: 10
                    Layout.alignment: Qt.AlignVCenter
                    radius: width * 0.5
                    opacity: 0.7
                    clip: true

                    Label {
                        id: initialsTxt
                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        text: initials
                        textFormat: Text.PlainText
                        visible: contactPic.status !== Image.Ready
                    }

                    Image {
                        id: contactPic
                        anchors.fill: parent
                        source: "image://contactIcon/" + fullName
                        sourceSize: Qt.size(45, 45)
                        fillMode: Image.PreserveAspectCrop
                    }
                }

                Label {
                    id: fullNameLabel
                    text: fullName
                    font.bold: true
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    textFormat: Text.PlainText
                }
            }
        }
    }
}
