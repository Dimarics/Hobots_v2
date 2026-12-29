import QtQuick
import Hobots
import Components

HobotDevice {
    id: root
    availableProtocols: {
        switch (Qt.platform.os) {
        case "android": return ["Bluetooth"]
        default: return ["COM-порт"]
        }
    }
    onProtocolNameChanged: {
        var qml
        switch(protocolName) {
        case "COM-порт":
            qml = "import Hobots; SerialPortInterface{}"
            break
        case "Bluetooth":
            qml = "import Hobots; BluetoothSerialInterface { availableNames: ['HC-05', 'HC-06', 'HC-07'] }"
            break
        default: return
        }
        if (protocol) protocol.destroy()
        protocol = Qt.createQmlObject(qml, this)
    }
}
