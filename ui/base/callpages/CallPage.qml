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
    id: callPage

    visible: false
    hoverEnabled: true

    property RisipCall activeCall

    // ── UI ───────────────────────────────────────────────────────────────────

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Item { Layout.fillHeight: true }

        Label {
            id: usernameLabel
            Layout.alignment: Qt.AlignHCenter
            font.bold: true
            font.pointSize: 20
        }

        Item { Layout.preferredHeight: 50 }

        ColumnLayout {
            id: callStatusLayout
            Layout.alignment: Qt.AlignHCenter
            spacing: 15

            Label {
                id: statusLabel
                objectName: "statusLabel"
                text: qsTr("...")
                font.pointSize: 15
                font.italic: true
            }

            Label {
                id: callDurationLabel
                text: stopWatch.elapsedTimeText
            }
        }

        Item { Layout.fillHeight: true }

        RowLayout {
            id: callMediaButtonLayout
            Layout.alignment: Qt.AlignHCenter
            spacing: 20

            RisipButton {
                id: micButton
                objectName: "micButton"
                Layout.preferredWidth: 40
                Layout.preferredHeight: 40
                iconNormal: "qrc:/images/icons/32/MicrophoneBlack.png"
                iconAlternate: "qrc:/images/icons/32/MicrophoneRed.png"
                checkable: true
                radius: width * 0.5
                onCheckedChanged: {
                    activeCall.media.micVolume = checked ? 0.0 : 1.0
                }
            }
        }

        Item { Layout.preferredHeight: 60 }

        RowLayout {
            id: callButtonLayout
            Layout.alignment: Qt.AlignHCenter
            spacing: 20

            RisipButton {
                id: answerCallButton
                objectName: "answerCallButton"
                Layout.preferredWidth: 80
                text: qsTr("Answer")
                onClicked: activeCall.answer()
            }

            RisipButton {
                id: endCallButton
                objectName: "endCallButton"
                Layout.preferredWidth: 80
                text: qsTr("End")
                onClicked: activeCall.hangup()
            }
        }

        Item { Layout.preferredHeight: 25 }
    }

    // ── Timer ────────────────────────────────────────────────────────────────

    RisipTimer { id: stopWatch }

    // ── Connections ──────────────────────────────────────────────────────────
    // Connections drive: state name, visibility, stopWatch side-effects.
    // States (below) drive: statusLabel.text, answerCallButton.enabled.

    Connections {
        target: RisipCallManager

        function onIncomingCall(call) {
            callPage.activeCall = call
            callPage.visible = true
            callPage.state = "incoming"
            usernameLabel.text = call.buddy.contact
        }

        function onOutgoingCall(call) {
            callPage.activeCall = call
            callPage.visible = true
            callPage.state = "calling"
            usernameLabel.text = call.buddy.contact
        }
    }

    Connections {
        target: activeCall

        function onErrorCodeChanged(code) {
            console.log("CALL ERROR: " + code)
            stopWatch.reset()
            stopWatch.stop()
            callPage.visible = false
            callPage.state = ""
        }

        function onStatusChanged() {
            console.log("CALL STATUS: " + activeCall.status)
            switch (activeCall.status) {
            case RisipCall.IncomingCallStarted:
                callPage.visible = true;  callPage.state = "incoming";     break
            case RisipCall.OutgoingCallStarted:
                callPage.visible = true;  callPage.state = "calling";      break
            case RisipCall.CallEarly:
                callPage.visible = true;  callPage.state = "ringing";      break
            case RisipCall.ConnectingToCall:
                callPage.visible = true;  callPage.state = "connecting";   break
            case RisipCall.CallConfirmed:
                callPage.visible = true;  callPage.state = "incall"
                stopWatch.start();                                          break
            case RisipCall.CallDisconnected:
                callPage.visible = false; callPage.state = "disconnected"
                stopWatch.reset(); stopWatch.stop();                        break
            case RisipCall.Null:
                callPage.visible = false; callPage.state = ""
                stopWatch.reset(); stopWatch.stop();                        break
            }
        }
    }

    // ── States ───────────────────────────────────────────────────────────────
    // Each state declares only the UI properties it changes from their base value.
    // answerCallButton.enabled base = true; statusLabel.text base = qsTr("...").

    states: [
        State {
            name: "incoming"
            PropertyChanges { statusLabel.text: qsTr("Incoming call!") }
        },
        State {
            name: "calling"
            PropertyChanges { statusLabel.text: qsTr("Calling..") }
            PropertyChanges { answerCallButton.enabled: false }
        },
        State {
            name: "ringing"
            PropertyChanges { statusLabel.text: qsTr("Ringing..") }
            PropertyChanges { answerCallButton.enabled: false }
        },
        State {
            name: "connecting"
            PropertyChanges { statusLabel.text: qsTr("Connecting..") }
            PropertyChanges { answerCallButton.enabled: false }
        },
        State {
            name: "incall"
            PropertyChanges { statusLabel.text: qsTr("Connected!") }
            PropertyChanges { answerCallButton.enabled: false }
        },
        State {
            name: "disconnected"
            PropertyChanges { statusLabel.text: qsTr("Disconnected") }
        }
    ]
}
