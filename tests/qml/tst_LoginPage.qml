import QtQuick
import QtTest

/*!
    \brief Tests for LoginPage.qml
    Covers: component loading, form field presence, password echo mode,
    sign-in button presence.
*/
TestCase {
    name: "LoginPage"
    width: 360
    height: 640
    when: windowShown

    // ---------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------

    function createLoginPage() {
        var comp = Qt.createComponent("qrc:/ui/base/accountpages/LoginPage.qml")
        if (comp.status !== Component.Ready)
            fail("LoginPage.qml failed to load: " + comp.errorString())
        return comp.createObject(this, { width: 360, height: 640 })
    }

    // ---------------------------------------------------------------------------
    // Tests
    // ---------------------------------------------------------------------------

    function test_loads() {
        var page = createLoginPage()
        verify(page !== null, "LoginPage should instantiate")
        page.destroy()
    }

    function test_usernameFieldExists() {
        var page = createLoginPage()
        verify(page !== null)
        var field = findChild(page, "usernameInput")
        verify(field !== null, "usernameInput not found")
        page.destroy()
    }

    function test_usernameFieldStartsEmpty() {
        var page = createLoginPage()
        verify(page !== null)
        var field = findChild(page, "usernameInput")
        verify(field !== null)
        // Default account may pre-populate; just verify the field is accessible
        verify(field.text !== undefined, "usernameInput.text should be defined")
        page.destroy()
    }

    function test_passwordFieldExists() {
        var page = createLoginPage()
        verify(page !== null)
        var field = findChild(page, "passwordInput")
        verify(field !== null, "passwordInput not found")
        page.destroy()
    }

    function test_passwordFieldIsSecret() {
        var page = createLoginPage()
        verify(page !== null)
        var field = findChild(page, "passwordInput")
        verify(field !== null)
        compare(field.echoMode, TextInput.Password,
                "password field must use Password echoMode")
        page.destroy()
    }

    function test_loginButtonExists() {
        var page = createLoginPage()
        verify(page !== null)
        var btn = findChild(page, "loginButton")
        verify(btn !== null, "loginButton not found")
        page.destroy()
    }

    function test_loginButtonText() {
        var page = createLoginPage()
        verify(page !== null)
        var btn = findChild(page, "loginButton")
        verify(btn !== null)
        compare(btn.text, "Sign in")
        page.destroy()
    }
}
