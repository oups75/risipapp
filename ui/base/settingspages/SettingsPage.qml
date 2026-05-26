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
import QtQuick.Layouts

import "../risipcomponents"
import Risip 1.0

Page {
    id: root

    topPadding: 20

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: settingListView
    }

    ListView {
        id: settingListView
        cacheBuffer: 30
        spacing: 10
        focus: true
        highlightRangeMode: ListView.NoHighlightRange
        snapMode: ListView.NoSnap

        delegate: settingsListDelegate
        model: settingsListModel

        section.property: "category"
        section.criteria: ViewSection.FullString
        section.delegate: settingsCategoryDelegate
    }

    //menu display delegate within the list
    Component {
        id: settingsListDelegate

        SwipeDelegate {
            id: settingsItem
            required property string settingsName
            required property int index
            width: ListView.view.width
            height: 50

            contentItem: RowLayout {
                Label { text: settingsName }

                Arrow {
                    Layout.preferredWidth: width
                    Layout.preferredHeight: height
                    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                    orientation: "right"
                }
            }

            onClicked: {
                settingListView.currentIndex = index;
                switch (index) {
                case 0: stackView.push(profileComp);      break; //Profile
                case 1: stackView.push(balanceComp);      break; //Balance
                case 2: stackView.push(countryRatesComp); break; //Rates
                case 3: break; //Earn Credits
                case 4: stackView.push(languageComp);     break; //Languages
                case 5: break; //Help
                case 6: break; //About
                case 7: Risip.defaultAccount.logout();    break; //Sign out
                }
            }
        }
    }

    //"a section" delegate to just display a black horizontal line
    Component {
        id: settingsCategoryDelegate
        Rectangle {
            width: settingListView.width
            height: 1
            color: "#000000"
        }
    }

    Component { id: profileComp;      ProfileSettingsPage  { onBackClicked: stackView.pop() } }
    Component { id: balanceComp;      BalanceSettingsPage  { onBackClicked: stackView.pop() } }
    Component { id: languageComp;     LanguageSettingsPage { onBackClicked: stackView.pop() } }
    Component { id: countryRatesComp; CountryRatesPage     { onBackClicked: stackView.pop() } }

    //menu model - just simple menu text items
    ListModel {
        id: settingsListModel

        ListElement { settingsName: qsTr("Profile");      category: "Account" }
        ListElement { settingsName: qsTr("Balance");      category: "Account" }
        ListElement { settingsName: qsTr("Rates");        category: "Account" }
        ListElement { settingsName: qsTr("Earn Credits"); category: "Account" }
        ListElement { settingsName: qsTr("Languages");    category: "Settings" }
        ListElement { settingsName: qsTr("Help");         category: "Settings" }
        ListElement { settingsName: qsTr("About");        category: "Settings" }
        ListElement { category: "Misc"; settingsName: qsTr("Sign out") }
    }
}
