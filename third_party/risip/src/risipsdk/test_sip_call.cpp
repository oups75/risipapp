// SPDX-License-Identifier: GPL-3.0-or-later
// SIP outgoing call test.
// Reads credentials / target from environment:
//   SIP_USER        — SIP account username    (required; test skips if absent)
//   SIP_PASS        — SIP account password    (required; test skips if absent)
//   SIP_SERVER      — Registrar host          (default: 90.113.239.81)
//   SIP_PORT        — Registrar port          (default: 5060)
//   SIP_CALL_TARGET — Extension to dial       (default: *43)
// Run sequentially: ctest -j1 -R SipCall --timeout 60

#include <QtTest>

#include "headers/risipendpoint.h"
#include "headers/risipaccount.h"
#include "headers/risipaccountconfiguration.h"
#include "headers/risipcall.h"

using namespace risip;

static constexpr int kRegisterTimeoutMs = 15000;
static constexpr int kCallTimeoutMs     = 15000;
static constexpr int kHangupDelayMs     = 2000;
static constexpr int kLogoutTimeoutMs   = 10000;

class TestSipCall : public QObject
{
    Q_OBJECT

private:
    RisipEndpoint             m_endpoint;
    RisipAccount              m_account;
    RisipAccountConfiguration m_config;

private slots:
    void initTestCase()
    {
        const QString user = qEnvironmentVariable("SIP_USER");
        const QString pass = qEnvironmentVariable("SIP_PASS");

        // QSKIP in initTestCase propagates: all subsequent slots are skipped too
        if (user.isEmpty() || pass.isEmpty())
            QSKIP("SIP_USER / SIP_PASS not set — skipping SIP call test");

        const QString server = qEnvironmentVariable("SIP_SERVER", "90.113.239.81");
        const int     port   = qEnvironmentVariable("SIP_PORT", "5060").toInt();

        // Start PJSIP engine
        const int rc = m_endpoint.start();
        QCOMPARE(rc, static_cast<int>(RisipEndpoint::Started));

        // Configure account
        m_config.setServerAddress(server);
        m_config.setLocalPort(port);
        m_config.setUserName(user);
        m_config.setPassword(pass);
        m_config.setNetworkProtocol(RisipAccountConfiguration::UDP);

        // Wire account ↔ endpoint ↔ config
        m_account.setSipEndPoint(&m_endpoint);
        m_account.setConfiguration(&m_config);

        // Register first — call test requires SignedIn account
        m_account.login();
        QTRY_COMPARE_WITH_TIMEOUT(
            m_account.status(),
            static_cast<int>(RisipAccount::SignedIn),
            kRegisterTimeoutMs
        );
    }

    void test_outgoing_call()
    {
        const QString server = qEnvironmentVariable("SIP_SERVER", "90.113.239.81");
        const QString target = qEnvironmentVariable("SIP_CALL_TARGET", "*43");
        const QString sipUri = QStringLiteral("sip:%1@%2").arg(target, server);

        // Create and wire call object
        RisipCall call;
        call.setAccount(&m_account);

        // Spy on callType transitions
        QSignalSpy spy(&call, &RisipCall::callTypeChanged);

        // Place the outgoing call
        call.invite(sipUri);

        // Wait until call reaches at least Early (ringing) or Confirmed state
        QTRY_VERIFY_WITH_TIMEOUT(
            [&call]() {
                const int t = call.callType();
                return t == static_cast<int>(RisipCall::CallEarly)
                    || t == static_cast<int>(RisipCall::CallConfirmed);
            }(),
            kCallTimeoutMs
        );

        // Brief pause so Asterisk echo can reflect the EARLY state.
        // qWait processes Qt events internally — not a blocking sleep.
        QTest::qWait(kHangupDelayMs);

        // Hang up cleanly
        call.hangup();

        // Call must reach Disconnected after hangup
        QTRY_COMPARE_WITH_TIMEOUT(
            call.callType(),
            static_cast<int>(RisipCall::CallDisconnected),
            kLogoutTimeoutMs
        );

        QVERIFY(!spy.isEmpty()); // at least one state transition was emitted
    }

    void cleanupTestCase()
    {
        m_account.logout();

        QTRY_COMPARE_WITH_TIMEOUT(
            m_account.status(),
            static_cast<int>(RisipAccount::SignedOut),
            kLogoutTimeoutMs
        );

        m_endpoint.stop();
    }
};

QTEST_MAIN(TestSipCall)
#include "test_sip_call.moc"
