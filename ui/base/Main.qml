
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
import QtQuick.Controls.Material

import Risip 1.0

ApplicationWindow {
    id: root
    width: 720
    height: 1280
    visible: true

    Material.theme: Material.Light
    Material.background: "#FFFFFF"
    Material.accent: "#db0000" //"#DB5AB9"
    Material.foreground: "#000000"
    Material.primary: "#FFFFFF"

    property string uiBasePath: "qrc:/ui/base/"
    property RisipAccount sipAccount: Risip.defaultAccount
    property RisipEndpoint sipEndpoint: Risip.sipEndpoint

    Component.onCompleted: {
        // Read settings first so defaultAccount is set before endpoint starts.
        // autoSignIn is triggered in onStatusChanged once endpoint is ready.
        Risip.readSettings()
        sipEndpoint.start()
    }

    Component.onDestruction: {
        sipEndpoint.stop()

        //writing settings locally - TODO can be done at any point
        Risip.saveSettings()
    }

    StackView {
        id: appStack
        anchors.fill: parent
        initialItem: splashComp
    }

    Component { id: splashComp;      SplashScreen {} }
    Component { id: mainWindowComp;  MainWindow   {} }

    Connections {
        target: appStack.currentItem
        ignoreUnknownSignals: true
        function onTimeout() { appStack.replace(null, mainWindowComp) }
    }

    // When endpoint starts, auto-login any account with autoSignIn=true
    Connections {
        target: sipEndpoint

        function onStatusChanged(status) {
            if (sipEndpoint.status !== RisipEndpoint.Started)
                return
            console.log("RISIP Engine started!")
            if (sipAccount && sipAccount.autoSignIn)
                sipAccount.login()
        }
    }
}
