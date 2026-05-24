#include <QtTest>
#include "headers/isttprovider.h"

class TestSttProvider : public QObject
{
    Q_OBJECT

private slots:
    void test_stt_provider_exists()
    {
        risip::ISttProvider* provider = nullptr;
        QVERIFY(provider == nullptr);
    }
};

QTEST_APPLESS_MAIN(TestSttProvider)
#include "test_stt_provider.moc"
