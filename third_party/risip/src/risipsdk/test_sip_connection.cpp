// SPDX-License-Identifier: GPL-3.0-or-later
// SIP server registration test.
// Reads credentials from environment:
//   SIP_USER   — SIP account username (required; test skips if absent)
//   SIP_PASS   — SIP account password (required; test skips if absent)
//   SIP_SERVER — Registrar host      (default: 90.113.239.81)
//   SIP_PORT   — Registrar port      (default: 5060)
// Run sequentially: ctest -j1 -R SipConnection --timeout 30

#include <QtTest>

#include "headers/risipendpoint.h"
#include "headers/risipaccount.h"
#include "headers/risipaccountconfiguration.h"

using namespace risip;

static constexpr int kRegisterTimeoutMs = 15000;
static constexpr int kLogoutTimeoutMs   = 10000;

class TestSipConnection : public QObject
{
    Q_OBJECT

private:
    RisipEndpoint             m_endpoint;
    RisipAccount              m_account;
    RisipAccountConfiguration m_config;

private slots:
    void initTestCase()
    {
        const QString user   = qEnvironmentVariable("SIP_USER");
        const QString pass   = qEnvironmentVariable("SIP_PASS");

        // QSKIP in initTestCase propagates: all subsequent slots are skipped too
        if (user.isEmpty() || pass.isEmpty())
            QSKIP("SIP_USER / SIP_PASS not set — skipping SIP connection test");

        const QString server = qEnvironmentVariable("SIP_SERVER", "90.113.239.81");
        const int     port   = qEnvironmentVariable("SIP_PORT", "5060").toInt();

        // Start PJSIP engine — returns Started(1) on success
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
    }

    void test_registration()
    {
        m_account.login();

        // Spin event loop until account reaches SignedIn or timeout
        QTRY_COMPARE_WITH_TIMEOUT(
            m_account.status(),
            static_cast<int>(RisipAccount::SignedIn),
            kRegisterTimeoutMs
        );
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

QTEST_MAIN(TestSipConnection)
#include "test_sip_connection.moc"
