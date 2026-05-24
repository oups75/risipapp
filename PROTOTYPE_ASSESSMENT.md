# Risipapp Android/iOS Prototype Assessment

**Date:** 2026-05-24  
**Status:** Prototype build infrastructure modernized; linking blocked on incomplete Qt6 modernization

---

## Build Status Summary

| Component | Status | Notes |
|-----------|--------|-------|
| CMake infrastructure | ✅ Complete | Converted risipapp from qmake → CMake; added risip as subdirectory |
| Qt6.11.1 environment | ✅ Complete | qtchooser configured; custom Qt at `/run/media/soloway/workspace/Devel/Tools/Qt/6.11.1/gcc_64` |
| CMake configuration | ✅ Passes | Both risip and risipapp configure without errors |
| Source compilation | ⚠️ Partial | Compiles to object files; ~50 source files built successfully |
| Linking | ❌ Blocked | 100+ undefined symbol references in risipsdk.so |

---

## Blockers

### 1. Qt6 Modernization Phase 2 Incomplete (Critical)

**Issue:** Risip's Qt6 port removed old Qt5 API but did not implement required Qt6 callbacks for `QQmlListProperty`.

**Affected files (6):**
- `src/risipsdk/risipaccount.cpp` (~169): buddyModels() list property needs 4 static callbacks
- `src/risipsdk/risipcontactmanager.cpp` (~185, 191, 197): 3 list properties need 4 callbacks each
- `src/risipsdk/utils/filter.cpp` (~161–201): RegExpFilter pattern/case-sensitivity reconstruction needed
- `src/risipsdk/utils/qqmlsortfilterproxymodel.cpp` (~204): QSortFilterProxyModel deprecation workaround

**Solution:** Implement Phase 2 per `QT6_MODERNIZATION.md`. Est. effort: **2–3 hours**.

**Impact:** Without this, risipsdk.so cannot link and risipapp cannot launch.

### 2. PJSUA2 Library Not Found

**Issue:** Build environment missing PJSIP C++ bindings (libpjsua2.so.2).

**Solution:** Install pjsua2-dev or link pre-built PJSIP from build environment (see `platforms/*/platform.cmake`).

**Impact:** Even if Qt6 phase 2 completes, runtime will fail if PJSIP C++ library is not available.

### 3. Missing Resources (Minor, Workaround applied)

- `flagicons.qrc`: ~150 country flag images missing (optional; disabled in CMakeLists for prototype)
- `images.qrc`: UI icons missing (optional; disabled for prototype)
- `configs/countries`: Created minimal file with 8 test countries

---

## AI Integration Points (Identified)

### **Integration Point 1: Call State to Backend**
- **Location:** `src/risipsdk/risipcall.cpp` + `risipapp/src/main.cpp`
- **Purpose:** When call state changes (ringing, answered, ended), POST to backend AI for:
  - Live conversation transcription (voice-to-text)
  - Bot response generation (call routing, advice)
  - Call logging/analysis
- **API Contract:**
  ```cpp
  // Emit when call connected
  signal onCallConnected(RisipCall* call);
  
  // Backend endpoint: POST /api/call/start
  {
    "caller_id": "sip:user@server",
    "callee_id": "sip:target@server",
    "media_stream": "rtc://...",
    "timestamp": "2026-05-24T..."
  }
  ```

### **Integration Point 2: Audio/Voice Processing**
- **Location:** `src/risipsdk/risipmedia.cpp` (audio receiver) + `src/risipsdk/audio/` (codec handling)
- **Purpose:** Intercept audio stream before/after PJSIP codec for:
  - Real-time voice-to-text (STT) via backend
  - Voice activity detection (VAD)
  - Audio quality metrics
- **API Contract:**
  ```cpp
  // Audio frame available
  void onAudioFrame(const QByteArray& pcmFrame, int sampleRate);
  
  // Backend: POST /api/stt/process
  {
    "audio_data": "base64-encoded-pcm",
    "sample_rate": 16000,
    "timestamp": "..."
  }
  ```

### **Integration Point 3: Contact/Buddy Management**
- **Location:** `src/risipsdk/risipbuddy.cpp` + `src/risipsdk/risipcontactmanager.cpp`
- **Purpose:** Enrich buddy list with AI-powered suggestions:
  - Buddy presence scoring (likelihood to answer)
  - Call recommendation ranking (best time to call)
  - Conversation history summarization
- **API Contract:**
  ```cpp
  // When buddy list loads
  void onBuddyListReady(QList<RisipBuddy*> buddies);
  
  // Backend: POST /api/buddies/enrich
  {
    "buddies": [{"sip_uri": "...", "name": "...", "last_contact": "..."}],
    "user_id": "..."
  }
  // Returns: [{"sip_uri": "...", "score": 0.85, "recommendation": "..."}]
  ```

### **Integration Point 4: Account Settings & Call Preferences**
- **Location:** `src/risipsdk/risipaccount.cpp` + `risipapp/ui/base/settingspages/`
- **Purpose:** Store user preferences for AI behavior:
  - Preferred language for transcription
  - Call routing rules (forward to bot vs. human)
  - Privacy level (record calls? share with backend?)
  - Preferred AI model (fast/cheap vs. high-quality)
- **API Contract:**
  ```cpp
  // Account configuration
  RisipAccountConfiguration config;
  config.setProperty("ai_stm_model", "fast");  // or "accurate"
  config.setProperty("ai_call_routing", "auto_forward_to_bot");
  config.setProperty("ai_transcription_enabled", true);
  config.save();
  
  // Backend: POST /api/account/preferences
  {
    "user_id": "...",
    "preferences": {
      "stt_model": "fast",
      "routing_mode": "auto_forward_to_bot",
      "transcription": true
    }
  }
  ```

### **Integration Point 5: UI State & Notifications**
- **Location:** `risipapp/ui/base/CallPage.qml` + `risipapp/ui/base/callpages/CallPageForm.qml`
- **Purpose:** Display AI-generated insights during call:
  - Live transcription transcript (read-only pane)
  - Bot-generated call advice ("Ask for order confirmation")
  - Next-best-action suggestions ("Transfer to sales team")
  - Real-time sentiment analysis (caller mood: happy/frustrated/neutral)
- **UI Signals:**
  ```qml
  // Listen for backend responses
  onTranscriptionUpdate: updateTranscriptPane(text)
  onBotAdvice: showAdvisoryBanner(advice)
  onCallScored: showQualityMetrics(sentiment, duration, outcome)
  ```

---

## Architecture for Modern Rewrite

### **Recommended Pattern (Post-Prototype)**

```
┌─────────────────────────────────────────────────────┐
│  Risipapp UI (QML, fast iteration, all platforms)   │
├─────────────────────────────────────────────────────┤
│  QML Bridge Layer                                    │
│  - Signals: onCallConnected, onAudioFrame,          │
│    onBuddyListReady, onAccountChanged               │
├─────────────────────────────────────────────────────┤
│  C++ Session Manager (thin wrapper)                 │
│  - Emits QML signals, routes to backend             │
├─────────────────────────────────────────────────────┤
│  Backend AI Gateway (HTTP/gRPC)                     │
│  - Hermes/OpenClaw/Codex integration                │
│  - Async STT, bot responses, routing                │
├─────────────────────────────────────────────────────┤
│  PJSIP SIP Stack (unchanged)                        │
│  - Audio/RTP, codec, protocol                       │
└─────────────────────────────────────────────────────┘
```

### **Key Design Choices**

1. **Keep SIP core unchanged** — PJSIP + PJSUA2 handle protocol; don't refactor
2. **Async backend calls** — All AI calls (STT, bot, routing) go async to HTTP backend
3. **QML for UI** — Desktop (Linux) + Mobile (iOS/Android) from single QML codebase
4. **Modular accounts** — Each SIP account is a Risip::Account; each can have different AI settings
5. **Stateless AI** — Backend AI state lives on server; app just sends events and renders responses

---

## Effort Estimate (Modern Rewrite)

| Phase | Task | Duration | Blocker? |
|-------|------|----------|----------|
| **Phase 0** | Complete Qt6 modernization (QQmlListProperty) | 2–3h | YES |
| **Phase 1** | Link risipapp with completed risip | 1h | Depends on Phase 0 |
| **Phase 2** | Test SIP discovery + audio on Android emulator | 4–6h | Depends on Phase 1 |
| **Phase 3** | Add AI integration signals to SIP events | 8–12h | Independent |
| **Phase 4** | Backend API gateway (Hermes integration) | 12–16h | Independent |
| **Phase 5** | QML UI for transcription + bot advice | 8–12h | Independent |
| **Phase 6** | Test end-to-end on device | 4h | Depends on Phase 5 |

**Total:** ~40–60 hours (1–2 weeks, single developer)

---

## Next Steps (Priority Order)

1. **CRITICAL:** Complete risip Qt6 Phase 2 (QQmlListProperty callbacks)
   - Then: Re-link risipapp and verify binary launches on Linux desktop
   - Then: Android/iOS cross-compile setup (NDK, iOS SDK paths)

2. **HIGH:** Secure PJSIP C++ bindings for target platforms (Android/iOS)
   - Risip platforms/ cmake configs assume static PJSIP libs per platform
   - Verify libs exist or build them

3. **MEDIUM:** Android emulator + iOS simulator setup
   - Test prototype SIP discovery + call in emulated environment
   - Validate audio codec support (Opus, PCMU, etc.)

4. **MEDIUM:** Design backend AI gateway contract
   - Define /api/stt/*, /api/call/*, /api/buddies/*, /api/account/* endpoints
   - Implement Hermes integration (or fallback to REST)

5. **LOW:** Extend QML with AI-aware UI components
   - Transcript pane, bot advice banner, call scoring display
   - Can be started in parallel with backend work

---

## Recommendations

### For User (Deborah/Owner)

- ✅ **Architecture is sound** — SIP core separate, AI bolted on at app layer
- ✅ **Multiplatform is feasible** — QML + Qt 6 handles iOS/Android with same code
- ⚠️ **Qt6 modernization is not optional** — Phase 2 must complete before any platform can link
- ⚠️ **Resource intensive** — ~60 hours to production-ready prototype; budget accordingly

### For Developers

- **Start with Phase 0** (Qt6 callbacks) — unblocks everything else
- **Use Hermes as backend** — already configured for this project; reuse existing integration
- **Test frequently on emulator** — Android audio/SIP can be finicky; early validation prevents surprises
- **Keep SIP logic isolated** — don't scatter AI logic through protocol code; use signals/slots

---

## Deliverables (This Cycle)

- ✅ CMake build infrastructure for risipapp (converted from qmake)
- ✅ Risip + risipapp linked as subdirectory (compiles, linking blocked)
- ✅ AI integration points mapped (5 identified, documented)
- ✅ Modern rewrite architecture sketched
- ✅ Effort estimate and blockers documented
- ✅ This assessment report

---

**Prepared by:** Claude Code  
**For:** Risipapp Android/iOS Prototype Project  
**Status:** Ready for Phase 0 implementation (Qt6 modernization completion)
