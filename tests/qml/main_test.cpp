// SPDX-License-Identifier: GPL-3.0-or-later
// Qt Quick Test entry point with engine setup for risipapp UI tests.
#include <QtQuickTest/quicktest.h>
#include <QtQml/qqmlextensionplugin.h>

// Pull in the static Risip QML module plugin so all QML_ELEMENT types are registered.
Q_IMPORT_QML_PLUGIN(RisipPlugin)
#include <QQmlEngine>
#include "risipcontactimageprovider.h"
#include "risipcountryflagimageprovider.h"

class TestSetup : public QObject
{
    Q_OBJECT

public:
    TestSetup() = default;

public slots:
    void qmlEngineAvailable(QQmlEngine *engine)
    {
        // risipsdk embeds its qmldir at qrc:/Risip/qmldir (NO_PLUGIN static module).
        // The test binary's QML engine doesn't add qrc:/ by default, so add it here.
        engine->addImportPath(QStringLiteral("qrc:/"));

        // Register image providers so qrc://contactIcon and qrc://countryFlags
        // URLs used in PhoneContactListView and CountryFlag resolve correctly.
        engine->addImageProvider(QStringLiteral("contactIcon"),
                                 new risip::RisipContactImageProvider);
        engine->addImageProvider(QStringLiteral("countryFlags"),
                                 new RisipCountryFlagImageProvider);
    }
};

QUICK_TEST_MAIN_WITH_SETUP(RisipAppQmlTests, TestSetup)

#include "main_test.moc"
