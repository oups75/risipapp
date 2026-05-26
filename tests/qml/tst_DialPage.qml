import QtQuick
import QtTest

/*!
    \brief Tests for DialPage.qml
    Covers: component loading, contact input field, dial buttons (count + click),
    call button presence.
*/
TestCase {
    name: "DialPage"
    width: 360
    height: 640
    when: windowShown

    // ---------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------

    function createDialPage() {
        var comp = Qt.createComponent("qrc:/ui/base/callpages/DialPage.qml")
        if (comp.status !== Component.Ready)
            fail("DialPage.qml failed to load: " + comp.errorString())
        return comp.createObject(this, { width: 360, height: 640 })
    }

    function findButtonWithText(parent, txt) {
        for (var i = 0; i < parent.children.length; i++) {
            var child = parent.children[i]
            if (child.text === txt) return child
        }
        return null
    }

    // ---------------------------------------------------------------------------
    // Tests
    // ---------------------------------------------------------------------------

    function test_loads() {
        var page = createDialPage()
        verify(page !== null, "DialPage should instantiate")
        page.destroy()
    }

    function test_contactInputStartsEmpty() {
        var page = createDialPage()
        verify(page !== null)
        var input = findChild(page, "contactInput")
        verify(input !== null, "contactInput not found")
        compare(input.text, "")
        page.destroy()
    }

    function test_dialGridHasTwelveOrMoreButtons() {
        var page = createDialPage()
        verify(page !== null)
        var grid = findChild(page, "phoneNumbersLayout")
        verify(grid !== null, "phoneNumbersLayout not found")
        // Repeater creates 12 ToolButtons; Repeater itself may also appear in children
        verify(grid.children.length >= 12,
               "expected ≥ 12 dial buttons, got " + grid.children.length)
        page.destroy()
    }

    function test_clickDigitAppendsToContactInput() {
        var page = createDialPage()
        verify(page !== null)
        var input = findChild(page, "contactInput")
        var grid  = findChild(page, "phoneNumbersLayout")
        verify(input !== null); verify(grid !== null)

        input.text = ""
        var btn5 = findButtonWithText(grid, "5")
        verify(btn5 !== null, "dial button '5' not found")
        btn5.clicked()
        compare(input.text, "5")
        page.destroy()
    }

    function test_multipleDigitsAccumulate() {
        var page = createDialPage()
        verify(page !== null)
        var input = findChild(page, "contactInput")
        var grid  = findChild(page, "phoneNumbersLayout")
        verify(input !== null); verify(grid !== null)

        input.text = ""
        var btn1 = findButtonWithText(grid, "1")
        var btn2 = findButtonWithText(grid, "2")
        var btn3 = findButtonWithText(grid, "3")
        verify(btn1 !== null && btn2 !== null && btn3 !== null)
        btn1.clicked(); btn2.clicked(); btn3.clicked()
        compare(input.text, "123")
        page.destroy()
    }

    function test_callButtonExists() {
        var page = createDialPage()
        verify(page !== null)
        var btn = findChild(page, "callButton")
        verify(btn !== null, "callButton not found")
        page.destroy()
    }

    function test_hashAndStarButtonsPresent() {
        var page = createDialPage()
        verify(page !== null)
        var grid = findChild(page, "phoneNumbersLayout")
        verify(grid !== null)
        verify(findButtonWithText(grid, "#") !== null, "'#' button not found")
        verify(findButtonWithText(grid, "*") !== null, "'*' button not found")
        page.destroy()
    }
}
