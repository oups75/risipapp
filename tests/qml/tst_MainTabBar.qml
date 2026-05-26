import QtQuick
import QtTest

/*!
    \brief Tests for MainTabBar.qml
    Covers: tab count, initial selection, index switching, icon state.
*/
TestCase {
    name: "MainTabBar"
    width: 360
    height: 50
    when: windowShown

    // ---------------------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------------------

    function createTabBar() {
        var comp = Qt.createComponent("qrc:/ui/base/MainTabBar.qml")
        if (comp.status !== Component.Ready)
            fail("MainTabBar.qml failed to load: " + comp.errorString())
        return comp.createObject(this, { width: 360, height: 50 })
    }

    // ---------------------------------------------------------------------------
    // Tests
    // ---------------------------------------------------------------------------

    function test_loads() {
        var tb = createTabBar()
        verify(tb !== null, "MainTabBar should instantiate")
        tb.destroy()
    }

    function test_hasFourTabs() {
        var tb = createTabBar()
        verify(tb !== null)
        compare(tb.count, 4)
        tb.destroy()
    }

    function test_initialIndexIsZero() {
        var tb = createTabBar()
        verify(tb !== null)
        compare(tb.currentIndex, 0)
        tb.destroy()
    }

    function test_firstTabCheckedOnStart() {
        var tb = createTabBar()
        verify(tb !== null)
        var tab0 = tb.itemAt(0)
        verify(tab0 !== null, "tab at index 0 not found")
        verify(tab0.checked, "first tab should be checked on start")
        tb.destroy()
    }

    function test_secondTabUncheckedOnStart() {
        var tb = createTabBar()
        verify(tb !== null)
        var tab1 = tb.itemAt(1)
        verify(tab1 !== null)
        verify(!tab1.checked, "second tab should be unchecked on start")
        tb.destroy()
    }

    function test_switchToTabUpdatesIndex() {
        var tb = createTabBar()
        verify(tb !== null)
        tb.currentIndex = 2
        compare(tb.currentIndex, 2)
        tb.destroy()
    }

    function test_switchToTabUpdatesCheckedState() {
        var tb = createTabBar()
        verify(tb !== null)
        tb.currentIndex = 1

        var tab0 = tb.itemAt(0)
        var tab1 = tb.itemAt(1)
        verify(!tab0.checked, "tab 0 should be unchecked after switching to tab 1")
        verify(tab1.checked, "tab 1 should be checked after switching to it")
        tb.destroy()
    }

    function test_eachTabHasContentItem() {
        var tb = createTabBar()
        verify(tb !== null)
        for (var i = 0; i < tb.count; i++) {
            var tab = tb.itemAt(i)
            verify(tab !== null, "tab " + i + " is null")
            verify(tab.contentItem !== null, "tab " + i + " has no contentItem")
        }
        tb.destroy()
    }
}
