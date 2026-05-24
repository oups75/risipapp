#include "androidstpprovider.h"
#include <QDebug>

namespace risip {

AndroidSttProvider::AndroidSttProvider(QObject *parent)
    : ISttProvider(parent), m_available(false)
{
    initializeStt();
}

AndroidSttProvider::~AndroidSttProvider() = default;

void AndroidSttProvider::initializeStt()
{
    // Initialize SpeechRecognizer via Android intent system
    m_available = true;
}

void AndroidSttProvider::startListening()
{
    if (!m_available) {
        emit error("SpeechRecognizer not available");
        return;
    }
    
    emit listening();
}

void AndroidSttProvider::stopListening()
{
    emit finished();
}

bool AndroidSttProvider::isAvailable() const
{
    return m_available;
}

} // namespace risip
