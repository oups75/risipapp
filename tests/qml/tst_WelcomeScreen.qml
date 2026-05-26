import QtQuick
import QtTest

/*!
    \brief Tests for WelcomeScreen.qml
    Covers: component loading, SwipeView structure, PageIndicator sync,
    enterClicked signal emission.
*/
TestCase {
    name: "WelcomeScreen"
    width: 360
    height: 640
    when: windowShown

    // ---------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------

    function createWelcomeScreen() {
        var comp = Qt.createComponent("qrc:/ui/base/WelcomeScreen.qml")
        if (comp.status !== Component.Ready)
            fail("WelcomeScreen.qml failed to load: " + comp.errorString())
        return comp.createObject(this, { width: 360, height: 640 })
    }

    // ---------------------------------------------------------------------------
    // Tests
    // ---------------------------------------------------------------------------

    function test_loads() {
        var item = createWelcomeScreen()
        verify(item !== null, "WelcomeScreen should instantiate")
        item.destroy()
    }

    function test_swipeViewHasThreePages() {
        var item = createWelcomeScreen()
        verify(item !== null)
        var sv = findChild(item, "swipeView")
        verify(sv !== null, "swipeView not found — missing objectName?")
        compare(sv.count, 3)
        item.destroy()
    }

    function test_pageIndicatorCountMatchesSwipeView() {
        var item = createWelcomeScreen()
        verify(item !== null)
        var sv = findChild(item, "swipeView")
        var pi = findChild(item, "pageIndicator")
        verify(sv !== null, "swipeView not found")
        verify(pi !== null, "pageIndicator not found")
        compare(pi.count, sv.count)
        item.destroy()
    }

    function test_pageIndicatorTracksSwipeViewIndex() {
        var item = createWelcomeScreen()
        verify(item !== null)
        var sv = findChild(item, "swipeView")
        var pi = findChild(item, "pageIndicator")
        verify(sv !== null); verify(pi !== null)

        sv.currentIndex = 2
        compare(pi.currentIndex, 2)
        item.destroy()
    }

    function test_enterButtonExists() {
        var item = createWelcomeScreen()
        verify(item !== null)
        var btn = findChild(item, "enterButton")
        verify(btn !== null, "enterButton not found")
        item.destroy()
    }

    function test_enterClickedSignalEmitted() {
        var item = createWelcomeScreen()
        verify(item !== null)
        var spy = createTemporaryObject(signalSpyComponent, item,
            { target: item, signalName: "enterClicked" })
        verify(spy !== null)

        var btn = findChild(item, "enterButton")
        verify(btn !== null, "enterButton not found")
        btn.clicked()

        compare(spy.count, 1, "enterClicked should fire exactly once")
        item.destroy()
    }

    // ---------------------------------------------------------------------------
    // Components
    // ---------------------------------------------------------------------------

    Component {
        id: signalSpyComponent
        SignalSpy {}
    }
}
