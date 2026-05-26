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

SwipeDelegate {
    id: root

    required property string callContact
    required property string callDuration
    required property string callDirection
    required property string callTimestamp

    width: ListView.view ? ListView.view.width : 0
    height: 50

    contentItem: RowLayout {
        spacing: 20

        Label {
            id: contactLabel
            text: callContact
            color: "#000000"
        }

        Label {
            id: callDurationLabel
            text: callDuration
            color: "#000000"
        }

        Label {
            id: callDirectionLabel
            text: callDirection
            color: "#000000"
        }

        Label {
            id: callTimestampLabel
            text: callTimestamp
            color: "#000000"
        }
    }
}
