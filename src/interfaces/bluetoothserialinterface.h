#ifndef BLUETOOTHSERIALINTERFACE_H
#define BLUETOOTHSERIALINTERFACE_H

#include "hobotsprotocolinterface.h"
#include <QBluetoothDeviceDiscoveryAgent>
#include <QBluetoothSocket>

class BluetoothSerialInterface : public HobotsProtocolInterface
{
    Q_OBJECT
    QML_ELEMENT
    //Q_PROPERTY(QStringList connectionParameters READ connectionParameters NOTIFY connectionParametersChanged)
public:
    BluetoothSerialInterface();
    void requestPermissions();
    bool bluetoothRequest(void(BluetoothSerialInterface::*func)());
    Q_INVOKABLE void startSearch();
    Q_INVOKABLE void stopSearch();
    Q_INVOKABLE void changeDevice(int index);
    void connectDevice() override;
    void disconnectDevice() override;
    void send(const QByteArray &data) override;

    //inline QStringList connectionParameters() { return m_connectionParameters; }

private:
    QStringList m_connectionParameters;
    QBluetoothDeviceInfo m_deviceInfo;
    QList<QBluetoothDeviceInfo> m_deviceInfoList;
    QBluetoothDeviceDiscoveryAgent *m_discoveryAgent;
    QBluetoothSocket *m_bluetoothSocket;

signals:
    void deviceDiscovered(const QString &name, const QString &address);
    void finished();
    //void connectionParametersChanged();
};

#endif // BLUETOOTHSERIALINTERFACE_H
