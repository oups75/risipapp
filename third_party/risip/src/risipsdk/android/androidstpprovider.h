#ifndef ANDROIDSTPPROVIDER_H
#define ANDROIDSTPPROVIDER_H

#include "../headers/isttprovider.h"

namespace risip {

class AndroidSttProvider : public ISttProvider
{
    Q_OBJECT
public:
    explicit AndroidSttProvider(QObject *parent = nullptr);
    ~AndroidSttProvider();

    void startListening() override;
    void stopListening() override;
    bool isAvailable() const override;

private:
    bool m_available;
    void initializeStt();
};

} // namespace risip

#endif // ANDROIDSTPPROVIDER_H
