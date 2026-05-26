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
import QtQml.Models

import Risip 1.0

Page {
    id: mainContactsPage

    SortFilterProxyModel {
        id: sipProxyModel
        model: RisipContactManager.activeBuddiesModel
        filters: [
            FunctionFilter {
                property string pattern: searchContactInput.text
                component RoleData: QtObject { property string contact }
                function filter(data: RoleData): bool {
                    if (pattern.length === 0) return true
                    return data.contact.toLowerCase().includes(pattern.toLowerCase())
                }
                onPatternChanged: sipProxyModel.invalidate()
            }
        ]
        sorters: [ RoleSorter { roleName: "contact" } ]
    }

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: contactPages

        ContactPage { id: contactViewPage }

        Page {
            id: contactPages

            header: TextField {
                id: searchContactInput
                objectName: "searchContactInput"
                width: parent ? parent.width : 0
                placeholderText: qsTr("Search Contacts")
            }

            footer: PageIndicator {
                count: contentView.count
                currentIndex: contentView.currentIndex
            }

            SwipeView {
                id: contentView
                objectName: "contentView"
                anchors.fill: parent

                PhoneContactListView {
                    id: phoneListView
                    filterPattern: searchContactInput.text
                    onContactClicked: {
                        stackView.push(contactViewPage)
                        searchContactInput.visible = false
                    }
                }

                ListView {
                    id: sipListView
                    snapMode: ListView.SnapToItem
                    clip: true
                    model: sipProxyModel

                    delegate: SwipeDelegate {
                        required property string contact
                        width: ListView.view.width
                        height: 50
                        text: contact
                        font.bold: true
                        font.pointSize: 12
                    }
                }

                Item {} // Favorites — placeholder
            }
        }
    }

    Connections {
        target: contactViewPage
        function onBackClicked() {
            stackView.pop()
            searchContactInput.visible = true
        }
    }
}
