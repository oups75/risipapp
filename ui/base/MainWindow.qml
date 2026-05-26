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
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material

import "accountpages"

import Risip 1.0

ApplicationWindow {
    id: root
    width: 720
    height: 1280
    visible: true

    property string uiBasePath: "qrc:/ui/base/"
    property bool firstRun: Risip.firstRun
    property RisipAccount sipAccount: Risip.defaultAccount
    property var welcomeScreenItem: null

    // ─── Navigation stack ────────────────────────────────────────────────
    StackView {
        id: appStackView
        anchors.fill: parent
    }

    // Page components — instantiated on demand by the StackView
    Component { id: welcomeComp; WelcomeScreen {} }
    Component { id: loginComp;   LoginPage     {} }
    Component { id: mainComp;    MainPage      {} }

    // Push the correct first screen after the window is constructed
    Component.onCompleted: {
        if (firstRun)
            welcomeScreenItem = appStackView.push(welcomeComp)
        else if (sipAccount.status === RisipAccount.SignedIn)
            appStackView.push(mainComp)
        else
            appStackView.push(loginComp)
    }

    // ─── WelcomeScreen → next screen ─────────────────────────────────────
    // Target is set to the WelcomeScreen instance on first run; null otherwise.
    // No ignoreUnknownSignals needed — target is known to have enterClicked.
    Connections {
        target: welcomeScreenItem

        function onEnterClicked() {
            if (sipAccount.status === RisipAccount.SignedIn)
                appStackView.replace(null, mainComp)
            else
                appStackView.replace(null, loginComp)
        }
    }

    // ─── SIP account status → navigate ───────────────────────────────────
    Connections {
        target: sipAccount

        function onStatusChanged(status) {
            if (sipAccount.status === RisipAccount.SignedIn) {
                appStackView.replace(null, mainComp)
                // Add test SIP contact — baresip hermes-test on same Asterisk
                sipAccount.addBuddy("sip:hermes-test@127.0.0.1")
            } else if (sipAccount.status === RisipAccount.SignedOut) {
                appStackView.replace(null, loginComp)
            }
        }

        function onIncomingMessage(message) {
            console.log("INSTANT MESSAGE INCOMING: " + message.messageBody)
        }
    }
}
