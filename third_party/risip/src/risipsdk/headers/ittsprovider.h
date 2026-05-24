#ifndef ITTSPROVIDER_H
#define ITTSPROVIDER_H

#include "risipsdkglobal.h"
#include <QObject>

namespace risip {

class RISIP_VOIPSDK_EXPORT ITtsProvider : public QObject
{
    Q_OBJECT
public:
    explicit ITtsProvider(QObject *parent = nullptr) : QObject(parent) {}
    virtual ~ITtsProvider() = default;

    virtual void speak(const QString &text) = 0;
    virtual void stop() = 0;
    virtual bool isAvailable() const = 0;

signals:
    void speaking();
    void finished();
    void error(const QString &message);
};

} // namespace risip

#endif // ITTSPROVIDER_H
