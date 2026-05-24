# risipsdk Object Library Migration

**Date:** 2026-05-24  
**Status:** Design Approved  
**Objective:** Unblock desktop prototype launch by resolving Qt6 AUTOMOC integration issues in risipsdk shared library build.

---

## Problem Statement

risipsdk built as SHARED library (.so) contains 30+ Qt classes with Q_OBJECT signals/slots. Qt's AUTOMOC system fails to integrate moc_*.cpp files into the shared library, resulting in 100+ undefined symbol errors (vtable, metaObject, qt_metacall, typeinfo) when RisipApp links against it.

Current state: Desktop binary cannot link. Blocker for prototype demo.

---

## Solution: Object Library Pattern

Migrate risipsdk from SHARED library to OBJECT library. Object libraries skip intermediate .so/.a compilation step, allowing AUTOMOC to generate and directly link moc_*.cpp into RisipApp executable.

### Architecture

```
risipsdk (OBJECT library)
  ├─ add_library(risipsdk_obj OBJECT ${RISIPSDK_SOURCES})
  ├─ CMAKE_AUTOMOC ON (inherited from parent)
  ├─ Generates moc_*.cpp for all Q_OBJECT classes
  ├─ Compiles all source + moc files → .o object files
  └─ Exposes headers via target_include_directories(PUBLIC ...)

RisipApp (executable)
  ├─ target_link_libraries(RisipApp risipsdk_obj)
  ├─ Linker combines risipsdk_obj .o files + Qt6 + PJSIP libs
  └─ Single binary: RisipApp + risipsdk code + all dependencies
```

### Changes Required

**File: `third_party/risip/src/risipsdk/CMakeLists.txt`**

Line 42 (before):
```cmake
qt_add_library(risipsdk SHARED ${RISIPSDK_SOURCES})
```

Line 42 (after):
```cmake
add_library(risipsdk_obj OBJECT ${RISIPSDK_SOURCES})
```

Line 64-70 (before):
```cmake
target_link_libraries(risipsdk
    PUBLIC
        Qt6::Gui Qt6::Core Qt6::Network Qt6::Qml Qt6::Quick Qt6::QuickControls2
        ${RISIP_PJSIP_LIBRARIES}
        ${RISIP_PLATFORM_LINK_FLAGS}
)
```

Line 64-70 (after):
```cmake
target_link_libraries(risipsdk_obj
    PUBLIC
        Qt6::Gui Qt6::Core Qt6::Network Qt6::Qml Qt6::Quick Qt6::QuickControls2
        ${RISIP_PJSIP_LIBRARIES}
        ${RISIP_PLATFORM_LINK_FLAGS}
)
```

**File: `CMakeLists.txt` (RisipApp root)**  
No changes required. Already specifies `target_link_libraries(RisipApp risipsdk)` — will auto-resolve to `risipsdk_obj`.

### Build Flow

1. `cmake -DCMAKE_PREFIX_PATH=... ..` → CMake detects object library
2. `cmake --build .` → Compiles risipsdk source + moc_*.cpp → risipsdk .o files
3. Links risipsdk .o + RisipApp.o → bin/RisipApp executable
4. No intermediate .so step, no undefined symbols, AUTOMOC integrated natively

### Testing & Validation

**Success criteria:**
- `cmake --build .` completes without linker errors
- `bin/RisipApp` executable exists (size ~20-30MB with debug symbols)
- Application launches and connects to SIP endpoint

**Manual test:**
```bash
cd risipapp/build && rm -rf * && \
cmake -DCMAKE_PREFIX_PATH=/run/media/.../Qt/6.11.1/gcc_64 .. && \
cmake --build . && \
./bin/RisipApp
```

---

## Trade-offs & Constraints

| Aspect | Impact | Mitigation |
|--------|--------|-----------|
| **No separate SDK library** | risipsdk only exists as part of RisipApp; future apps duplicate code | Post-prototype: convert to static library + separate SDK if multi-app needed |
| **Binary size** | Larger single executable (~25-30MB) vs modular .so approach | Acceptable for desktop prototype; mobile can revisit post-demo |
| **Code generation** | AUTOMOC runs per-app, not once per SDK | Minor rebuild impact; not a blocker for prototype |
| **Mobile ports (Android/iOS)** | Object library approach less ideal for multi-app embedded scenarios | Architecture remains sound; can refactor to static SDK later |

---

## Rationale

**Why not static library (.a)?**
- Static library also works, but involves intermediate .a file creation
- Object library skips that step → faster compile + simpler CMake

**Why not fix AUTOMOC in shared library?**
- Requires deep Qt6 CMake expertise + 1-2 hours debugging
- Object library is battle-tested pattern in Qt projects
- Unblocks demo today vs. prototype in 2 days

**Why object library instead of direct source linking?**
- Object library is a CMake abstraction that isolates SDK from app
- Easier to refactor to static library post-prototype
- Cleaner dependency declaration

---

## Scope & Out-of-Scope

**In scope:** Migrate risipsdk to object library, rebuild desktop binary, launch prototype

**Out of scope:** 
- Android/iOS builds (addressed post-prototype if needed)
- Multi-app SDK architecture (addressed post-prototype)
- PJSIP linking optimization (addressed if audio issues arise at runtime)

---

## Implementation Plan

Will be detailed in writing-plans output. High-level:
1. Edit CMakeLists.txt (2 files, ~10 lines)
2. Rebuild (5 min)
3. Test launch (2 min)

**Estimated time:** 10 minutes  
**Risk:** Very low (reversible; no API changes, CMake-only)

---

## Sign-Off

✅ Architecture approved  
✅ Changes specified  
✅ Trade-offs understood  
Ready for implementation planning.
