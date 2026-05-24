# Qt6 Modernization Status

## Phase 1: Complete ✅

### PJSIP C++17+ Compatibility
- Removed all 241+ `throw(Error)` exception specifications from PJSIP headers
- Headers now parse without C++17+ errors
- All platforms: Linux, macOS, iOS, Android

### CMake Build Infrastructure  
- Root `CMakeLists.txt` (C++20, Qt6 components)
- `src/risipsdk/CMakeLists.txt` (shared library definition, 33+ source files)
- Platform-specific configs:
  - `platforms/linux/platform.cmake` (dynamic PJSIP libs)
  - `platforms/macos/platform.cmake` (static libs, CoreAudio frameworks)
  - `platforms/ios/platform.cmake` (static libs, iOS frameworks)
  - `platforms/android/platform.cmake` (static libs, armeabi-v7a)
  - `platforms/win/platform.cmake` (stub)

### Qt6 API Updates (Partial)
- QRegExp → QRegularExpression (qqmlsortfilterproxymodel, filter)
- QVariant comparison operators → QVariant::compare + std::is_lt/is_gt
- QQmlListProperty callbacks: int → qsizetype (signatures updated)
- filterRegExp() → filterRegularExpression()
- setFilterRegExp() → setFilterRegularExpression()

## Phase 2: Remaining Work

### 1. QQmlListProperty Callbacks (3 files)

**risipaccount.cpp** (~line 169)
```cpp
// Current: return QQmlListProperty<RisipBuddy>(this, &m_buddies);
// Needs: Add static append_buddy, count_buddy, at_buddy, clear_buddy functions
// Reference: src/risipsdk/utils/qqmlsortfilterproxymodel.cpp has working pattern
```

**risipcontactmanager.cpp** (3 list properties: ~lines 185, 191, 197)
- buddyModels()
- contactHistoryModels()  
- phoneContacts()

Each needs 4 static callback functions matching QQmlListProperty Qt6 signature.

### 2. RegExpFilter Class (filter.cpp/h)

**Issues:**
- Line 161: `m_regExp.setPattern()` works but deprecated approach
- Line 193: `setCaseSensitivity()` - QRegularExpression doesn't have this; options are immutable
- Line 201: `m_regExp.indexIn()` → `m_regExp.match().hasMatch()` ✅ (already fixed)
- setPatternSyntax() - QRegularExpression doesn't have pattern syntax; uses pattern options instead

**Solution:** Reconstruct QRegularExpression when pattern/case/syntax changes instead of mutating.

### 3. QSortFilterProxyModel Deprecations (warnings, not errors)

**qqmlsortfilterproxymodel.cpp** (~line 204)
```cpp
// Current: QSortFilterProxyModel::invalidateFilter();
// Qt6 deprecation: Use beginFilterChange() / endFilterChange() instead
```

## Files to Update (Phase 2)

```
src/risipsdk/headers/risipaccount.h           (add callback declarations)
src/risipsdk/risipaccount.cpp                 (add callbacks + QQmlListProperty ctor)
src/risipsdk/headers/risipcontactmanager.h    (add 3×4 callback declarations)
src/risipsdk/risipcontactmanager.cpp          (add callbacks + QQmlListProperty ctors)
src/risipsdk/utils/filter.cpp                 (RegExpFilter refactor)
src/risipsdk/utils/qqmlsortfilterproxymodel.cpp (deprecation warnings)
```

## Build Status

### Success
- CMake configuration: ✅ Passes
- PJSIP header parsing: ✅ No throw() errors
- Utilities (filter, sorter, qqmlsortfilterproxymodel): ⚠️ Compiles with workarounds

### Blocked
- Core SDK library (risip, risipaccount, risipbuddy, etc): ❌ QQmlListProperty callbacks required

## Testing After Phase 2

```bash
cd /run/media/soloway/workspace/Devel/Projects/soloway/tools/communication/voip/risip
rm -rf build && mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Debug ..
cmake --build . --parallel
# Verify: build/src/risipsdk/librisipsdk.so produced
```

## Notes

- Throw() spec removal validated: no C++17 errors in compilation attempts
- QVariant comparison logic uses std::is_lt/is_gt from `<compare>` (C++20)
- Pattern syntax loss in QRegularExpression is intentional Qt6 design change
- QQmlListProperty API tightened in Qt6 to require explicit callbacks (better encapsulation)
