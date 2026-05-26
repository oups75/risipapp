import QtQuick
import QtTest
import Risip 1.0

/*!
    \brief Tests for CallPage.qml declarative state machine.
    Each test sets a state and asserts the resulting UI property values
    (statusLabel.text, answerCallButton.enabled).
    State changes in Qt Quick are synchronous — no wait/tryCompare needed.
*/
TestCase {
    name: "CallPageStates"
    width: 360
    height: 640
    when: windowShown

    // ---------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------

    function createCallPage() {
        var comp = Qt.createComponent("qrc:/ui/base/callpages/CallPage.qml")
        if (comp.status !== Component.Ready)
            fail("CallPage.qml failed to load: " + comp.errorString())
        return comp.createObject(this, { width: 360, height: 640, visible: true })
    }

    // ---------------------------------------------------------------------------
    // Structural
    // ---------------------------------------------------------------------------

    function test_loads() {
        var page = createCallPage()
        verify(page !== null, "CallPage should instantiate")
        page.destroy()
    }

    function test_statusLabelExists() {
        var page = createCallPage()
        verify(page !== null)
        verify(findChild(page, "statusLabel") !== null, "statusLabel not found")
        page.destroy()
    }

    function test_answerButtonExists() {
        var page = createCallPage()
        verify(page !== null)
        verify(findChild(page, "answerCallButton") !== null, "answerCallButton not found")
        page.destroy()
    }

    function test_endButtonExists() {
        var page = createCallPage()
        verify(page !== null)
        verify(findChild(page, "endCallButton") !== null, "endCallButton not found")
        page.destroy()
    }

    function test_micButtonExists() {
        var page = createCallPage()
        verify(page !== null)
        verify(findChild(page, "micButton") !== null, "micButton not found")
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "incoming"
    // ---------------------------------------------------------------------------

    function test_incoming_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incoming"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Incoming call!")
        page.destroy()
    }

    function test_incoming_answerButtonEnabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incoming"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        verify(btn.enabled, "answerCallButton must be enabled in 'incoming' state")
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "calling"
    // ---------------------------------------------------------------------------

    function test_calling_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "calling"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Calling..")
        page.destroy()
    }

    function test_calling_answerButtonDisabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "calling"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        verify(!btn.enabled, "answerCallButton must be disabled in 'calling' state")
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "ringing"
    // ---------------------------------------------------------------------------

    function test_ringing_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "ringing"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Ringing..")
        page.destroy()
    }

    function test_ringing_answerButtonDisabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "ringing"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        verify(!btn.enabled, "answerCallButton must be disabled in 'ringing' state")
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "connecting"
    // ---------------------------------------------------------------------------

    function test_connecting_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "connecting"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Connecting..")
        page.destroy()
    }

    function test_connecting_answerButtonDisabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "connecting"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        verify(!btn.enabled)
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "incall"
    // ---------------------------------------------------------------------------

    function test_incall_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incall"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Connected!")
        page.destroy()
    }

    function test_incall_answerButtonDisabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incall"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        verify(!btn.enabled)
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State: "disconnected"
    // ---------------------------------------------------------------------------

    function test_disconnected_statusText() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "disconnected"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Disconnected")
        page.destroy()
    }

    function test_disconnected_answerButtonEnabled() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "disconnected"
        var btn = findChild(page, "answerCallButton")
        verify(btn !== null)
        // No PropertyChanges disables answerCallButton in "disconnected" state
        verify(btn.enabled, "answerCallButton must be enabled in 'disconnected' state")
        page.destroy()
    }

    // ---------------------------------------------------------------------------
    // State transitions
    // ---------------------------------------------------------------------------

    function test_stateTransition_incomingToIncall() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incoming"
        page.state = "incall"
        var lbl = findChild(page, "statusLabel")
        var btn = findChild(page, "answerCallButton")
        verify(lbl !== null); verify(btn !== null)
        compare(lbl.text, "Connected!")
        verify(!btn.enabled)
        page.destroy()
    }

    function test_stateTransition_incallToDisconnected() {
        var page = createCallPage()
        verify(page !== null)
        page.state = "incall"
        page.state = "disconnected"
        var lbl = findChild(page, "statusLabel")
        verify(lbl !== null)
        compare(lbl.text, "Disconnected")
        page.destroy()
    }
}
