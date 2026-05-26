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
#include "risipglobals.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "risipcontactimageprovider.h"
#include "risipcountryflagimageprovider.h"
#include "risipglobals.h"
#include "risipcontactimageprovider.h"
#include "risipcountryflagimageprovider.h"
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setOrganizationName("Soloway");
    app.setOrganizationDomain("solowaytech.com");
    app.setApplicationName("Solo IA Voip");
    QQmlApplicationEngine engine;
  engine.addImageProvider("contactIcon", new risip::RisipContactImageProvider);
   engine.addImageProvider("countryFlags", new RisipCountryFlagImageProvider);

    const QUrl url(QStringLiteral("qrc:/ui/base/Main.qml"));
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [] { exit(-1); },
        Qt::QueuedConnection);
    engine.load(url);
    //the ui loader resolves which ui to be loaded for the platform/operating sytem
    //risip::RisipUiLoader ui;
    //ui.setQmlFile("qrc:/ui/base/Main.qml");
    //ui.start();

    return app.exec();
}
