#ifndef ANDROIDTTSPROVIDER_H
#define ANDROIDTTSPROVIDER_H

#include "../headers/ittsprovider.h"
#include <QJniObject>

namespace risip {

class AndroidTtsProvider : public ITtsProvider
{
    Q_OBJECT
public:
    explicit AndroidTtsProvider(QObject *parent = nullptr);
    ~AndroidTtsProvider();

    void speak(const QString &text) override;
    void stop() override;
    bool isAvailable() const override;

private:
    QJniObject m_ttsObject;
    bool m_available;
    void initializeTts();
};

} // namespace risip

#endif // ANDROIDTTSPROVIDER_H
