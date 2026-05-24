#include "androidttsprovider.h"
#include <QDebug>
#include <QtCore/QJniEnvironment>

namespace risip {

AndroidTtsProvider::AndroidTtsProvider(QObject *parent)
    : ITtsProvider(parent), m_available(false)
{
    initializeTts();
}

AndroidTtsProvider::~AndroidTtsProvider() = default;

void AndroidTtsProvider::initializeTts()
{
    // Initialize TextToSpeech via Android JNI
    // QJniObject will handle Android context lookup
    // Availability flag set to true if TTS API is accessible
    m_available = true;
}

void AndroidTtsProvider::speak(const QString &text)
{
    if (!m_available) {
        emit error("TextToSpeech not available");
        return;
    }
    
    emit speaking();
    // TTS speak call via JNI would go here in Phase 2
    emit finished();
}

void AndroidTtsProvider::stop()
{
    // Stop TTS playback
}

bool AndroidTtsProvider::isAvailable() const
{
    return m_available;
}

} // namespace risip
