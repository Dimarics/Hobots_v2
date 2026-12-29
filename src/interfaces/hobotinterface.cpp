#include "hobotinterface.h"

HobotInterface::HobotInterface() : m_state(Unconnected) {}

void HobotInterface::setDeviceName(const QString &deviceName) {
    if (deviceName == m_deviceName) return;
    m_deviceName = deviceName;
    emit deviceNameChanged();
}

void HobotInterface::setAvailableNames(const QStringList availableNames) {
    if (availableNames == m_availableNames) return;
    m_availableNames = availableNames;
    emit availableNamesChanged();
}

void HobotInterface::connectDevice() {}
void HobotInterface::disconnectDevice() {}

void HobotInterface::setState(State state)
{
    if (state == m_state) return;
    m_state = state;
    emit stateChanged(state);
}

void HobotInterface::moveToX(qreal) {}
void HobotInterface::moveToY(qreal) {}
void HobotInterface::moveToZ(qreal) {}
void HobotInterface::moveToXY(qreal, qreal) {}
void HobotInterface::moveToXYZ(qreal, qreal, qreal) {}
void HobotInterface::rotateJoint(quint8, bool) {}
void HobotInterface::stopJoint(quint8){}
void HobotInterface::rotateMotor(quint8, bool, float) {}
void HobotInterface::stopMotor(quint8){}
void HobotInterface::setJoint(quint8, float) {}
void HobotInterface::stay() {}
void HobotInterface::stay(quint8) {}
void HobotInterface::stop() {}
void HobotInterface::goHome() {}
void HobotInterface::setSpeed(qreal) {}
void HobotInterface::setAccel(qreal) {}
void HobotInterface::setDecel(qreal) {}
void HobotInterface::setGrabEnabled(bool) {}
void HobotInterface::setPompEnabled(bool) {}
void HobotInterface::setLaserEnabled(bool) {}
void HobotInterface::setPWM(quint8, quint8) {}
void HobotInterface::repeatLastAction() {}
