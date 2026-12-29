#include "bluetoothserialinterface.h"
#include <QBluetoothLocalDevice>

BluetoothSerialInterface::BluetoothSerialInterface() :
    m_discoveryAgent(new QBluetoothDeviceDiscoveryAgent(this)),
    m_bluetoothSocket(new QBluetoothSocket(QBluetoothServiceInfo::RfcommProtocol, this))
{
    requestPermissions();
    connect(m_discoveryAgent, &QBluetoothDeviceDiscoveryAgent::deviceDiscovered,
            this, [this](QBluetoothDeviceInfo deviceInfo) {
        for (const QString &availableName : availableNames()) {
            if (deviceInfo.name() == availableName) {
                m_deviceInfoList << deviceInfo;
                emit deviceDiscovered(deviceInfo.name(), deviceInfo.address().toString());
                //qDebug() << "device:" << deviceInfo.name() << deviceInfo.address() << deviceInfo.serviceClasses();
            }
        }
    });
    connect(m_discoveryAgent, &QBluetoothDeviceDiscoveryAgent::finished, this, &BluetoothSerialInterface::finished);
    connect(m_bluetoothSocket, &QBluetoothSocket::stateChanged, this, [this](QBluetoothSocket::SocketState state) {
        switch (state) {
        case QBluetoothSocket::SocketState::ConnectedState:
            setState(Connected);
            createPacket(GetModelName);
            break;
        default:
            break;
        }
    });
    connect(m_bluetoothSocket, &QBluetoothSocket::errorOccurred, this, [this](QBluetoothSocket::SocketError error) {
        qDebug() << error;
        switch (error) {
        case QBluetoothSocket::SocketError::UnknownSocketError:
        case QBluetoothSocket::SocketError::HostNotFoundError:
        case QBluetoothSocket::SocketError::ServiceNotFoundError:
        case QBluetoothSocket::SocketError::NetworkError:
        case QBluetoothSocket::SocketError::UnsupportedProtocolError:
        case QBluetoothSocket::SocketError::RemoteHostClosedError:
            setState(Unconnected);
            break;
        default:
            break;
        }
    });
    connect(m_bluetoothSocket, &QBluetoothSocket::readyRead, this, [this] {
        char function_code, size;
        m_bluetoothSocket->getChar(&function_code);
        m_bluetoothSocket->getChar(&size);
        messageHandler(function_code, m_bluetoothSocket->readAll());
    });
}

void BluetoothSerialInterface::requestPermissions()
{
    QBluetoothPermission permission{};
    permission.setCommunicationModes(QBluetoothPermission::Access);
    switch (qApp->checkPermission(permission)) {
    case Qt::PermissionStatus::Undetermined:
        qApp->requestPermission(permission, this, &BluetoothSerialInterface::requestPermissions);
        return;
    case Qt::PermissionStatus::Denied:
        qDebug() << "Bluetooth permissions not granted!";
        return;
    case Qt::PermissionStatus::Granted:
        break;
    }
}

void BluetoothSerialInterface::send(const QByteArray &data) {
    //qDebug() << data.size();
    m_bluetoothSocket->write(data);
    //for (const char &c : data) qDebug() << int(c);
}

bool BluetoothSerialInterface::bluetoothRequest(void (BluetoothSerialInterface::*func)())
{
    QBluetoothLocalDevice *localDevice = new QBluetoothLocalDevice(this);
    if (localDevice->hostMode() == QBluetoothLocalDevice::HostPoweredOff) {
        localDevice->powerOn();
        auto connection = connect(localDevice, &QBluetoothLocalDevice::hostModeStateChanged,
                                  localDevice, [localDevice, this, &func](QBluetoothLocalDevice::HostMode mode) {
            if (mode == QBluetoothLocalDevice::HostConnectable) (*this.*func)();
            localDevice->deleteLater();
        });
        return false;
    } else {
        localDevice->deleteLater();
    }
    return true;
}

void BluetoothSerialInterface::startSearch() {
    stopSearch();
    if (!bluetoothRequest(&BluetoothSerialInterface::startSearch)) return;

#ifdef Q_OS_ANDROID
    // проверка включена ли геопозиция
    QJniObject context = QNativeInterface::QAndroidApplication::context();
    QJniObject locationManager = context.callObjectMethod(
        "getSystemService",
        "(Ljava/lang/String;)Ljava/lang/Object;",
        QJniObject::fromString("location").object()
    );
    if (!locationManager.callMethod<jboolean>("isLocationEnabled", "()Z")) {
        QJniObject activity = QNativeInterface::QAndroidApplication::context();

        // отправка toast уведомления
        QNativeInterface::QAndroidApplication::runOnAndroidMainThread([activity] {
            QJniObject::callStaticObjectMethod("android/widget/Toast",
                "makeText",
                "(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;",
                activity.object(),
                QJniObject::fromString("Для поиска устройств нужен доступ к геопозиции").object(),
                jint(1)
            ).callMethod<void>("show");
        });

        // открытие настроек местоположения
        QJniObject intent("android/content/Intent", "(Ljava/lang/String;)V",
                          QJniObject::fromString("android.settings.LOCATION_SOURCE_SETTINGS").object());
        activity.callMethod<void>("startActivity", "(Landroid/content/Intent;)V", intent.object());
    }
#endif

    m_deviceInfoList.clear();
    m_discoveryAgent->start(QBluetoothDeviceDiscoveryAgent::ClassicMethod);
}

void BluetoothSerialInterface::stopSearch() {
    if (m_discoveryAgent->isActive())
        m_discoveryAgent->stop();
}

void BluetoothSerialInterface::changeDevice(int index) {
    if (m_deviceInfoList.isEmpty()) {
        qDebug() << "список устройств пуст";
        return;
    } else if (m_deviceInfoList.size() <= index) {
        qDebug() << "некорректно сформирован список устройств";
        return;
    }
    m_deviceInfo = m_deviceInfoList.at(index);
}

void BluetoothSerialInterface::connectDevice()
{
    if (!m_deviceInfo.isValid()) {
        qDebug() << "устойство недоступно";
        return;
    }
    if (!bluetoothRequest(&BluetoothSerialInterface::connectDevice)) return;
    stopSearch();
    m_bluetoothSocket->connectToService(m_deviceInfo.address(), QBluetoothUuid(QBluetoothUuid::ServiceClassUuid::SerialPort));
    setState(Connecting);
}

void BluetoothSerialInterface::disconnectDevice()
{
    if (m_bluetoothSocket->state() != QBluetoothSocket::SocketState::UnconnectedState) {
        m_bluetoothSocket->disconnectFromService();
    }
    setState(Unconnected);
}
