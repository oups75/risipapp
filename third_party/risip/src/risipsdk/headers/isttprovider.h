#ifndef ISTTPROVIDER_H
#define ISTTPROVIDER_H

#include "risipsdkglobal.h"
#include <QObject>

namespace risip {

class RISIP_VOIPSDK_EXPORT ISttProvider : public QObject
{
    Q_OBJECT
public:
    explicit ISttProvider(QObject *parent = nullptr) : QObject(parent) {}
    virtual ~ISttProvider() = default;

    virtual void startListening() = 0;
    virtual void stopListening() = 0;
    virtual bool isAvailable() const = 0;

signals:
    void listening();
    void finished();
    void textReceived(const QString &text);
    void error(const QString &message);
};

} // namespace risip

#endif // ISTTPROVIDER_H
