#include "hobotsprotocolinterface.h"
#include "appbackend.h"

HobotsProtocolInterface::HobotsProtocolInterface()
{
}

void HobotsProtocolInterface::messageHandler(quint8 function_code, const QByteArray &data)
{
    switch(function_code) {
    case MessageAccepted:
        //emit messageAccepted();
        break;
    case ModelName:
        if (data == AppBackend::instance()->deviceName()) {
            setState(Online);
        } else {
            disconnectDevice();
            //setState(Unconnected);
        }
        break;
    case JointsValues: {
        quint8 count = data.at(0);
        const float* joint_values = reinterpret_cast<const float*>(&data.data()[1]);
        for (quint8 i = 1, j = 0; i <= count; ++i, ++j) {
            emit jointChanged(i, joint_values[j]);
        }
    }   break;
    default:
        qDebug() << "неизвестный код функции";
        return;
    }
    emit messageAccepted();
}

void HobotsProtocolInterface::setJoint(quint8 id, float value)
{
    QByteArray data;
    data.append(id);
    data.append(reinterpret_cast<char*>(&value), sizeof(value));
    createPacket(SetJoint, data);
}

void HobotsProtocolInterface::rotateMotor(quint8 id, bool dir, float speed)
{
    QByteArray data;
    data.append(id);
    data.append(dir);
    data.append(reinterpret_cast<char*>(&speed), sizeof(float));
    createPacket(RotateMotor, data);
}

void HobotsProtocolInterface::stopMotor(quint8 id) { createPacket(StopMotor, QByteArray(1, id)); }

void HobotsProtocolInterface::createPacket(quint8 function_code, const QByteArray &data) {
    QByteArray header;
    header.append(function_code);
    header.append(data.size());
    send(header + data);
}

void HobotsProtocolInterface::send(const QByteArray&) {}

void HobotsProtocolInterface::stay() { createPacket(Stay); }

void HobotsProtocolInterface::stop() { createPacket(Stop); }

void HobotsProtocolInterface::goHome() { createPacket(GoHome); }
