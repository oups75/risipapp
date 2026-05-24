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
import QtQuick 2.7
import QtQuick.Window 2.2
import QtQuick.Controls 2.0
import QtQuick.Controls.Material 2.0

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
            appStackView.push(welcomeComp)
        else if (sipAccount.status === RisipAccount.SignedIn)
            appStackView.push(mainComp)
        else
            appStackView.push(loginComp)
    }

    // ─── WelcomeScreen → next screen ─────────────────────────────────────
    // currentItem changes as pages are pushed/popped; ignoreUnknownSignals
    // suppresses warnings when the active page has no enterClicked signal.
    Connections {
        target: appStackView.currentItem
        ignoreUnknownSignals: true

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
            if (sipAccount.status === RisipAccount.SignedIn)
                appStackView.replace(null, mainComp)
            else if (sipAccount.status === RisipAccount.SignedOut)
                appStackView.replace(null, loginComp)
        }

        function onIncomingMessage(message) {
            console.log("INSTANT MESSAGE INCOMING: " + message.messageBody)
        }
    }
}
