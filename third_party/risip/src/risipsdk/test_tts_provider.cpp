#include <QtTest>
#include "headers/ittsprovider.h"

class TestTtsProvider : public QObject
{
    Q_OBJECT

private slots:
    void test_tts_provider_exists()
    {
        // Verify ITtsProvider interface can be included and exists
        risip::ITtsProvider* provider = nullptr;
        QVERIFY(provider == nullptr); // Just check it compiles
    }
};

QTEST_APPLESS_MAIN(TestTtsProvider)
#include "test_tts_provider.moc"
