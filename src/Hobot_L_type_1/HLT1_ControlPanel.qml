import QtQuick
import QtQuick.Layouts
import App
import Hobots
import Components

Item {
    id: root
    anchors.verticalCenter: parent.verticalCenter
    implicitHeight: layout.implicitHeight + layout.anchors.topMargin + layout.anchors.bottomMargin
    implicitWidth: 350
    //width: parent.width
    component CPText: Text {
        horizontalAlignment: Qt.AlignRight
        Layout.preferredWidth: 80; Layout.alignment: Qt.AlignVCenter
    }
    ColumnLayout {
        id: layout
        spacing: 16
        anchors.fill: parent; anchors.margins: 16
        RowLayout {
            id: joints
            //width: parent.width
            //Layout.preferredWidth: parent.width
            Layout.alignment: Qt.AlignHCenter
            spacing: 40
            Joystick {
                //leftText: "🡰"; rightText: "🡲"; topText: "🡱"; bottomText: "🡳"
                leftText: "◄"; rightText: "►"; topText: "▲"; bottomText: "▼"
                onLeftPressed: {
                    App.device.rotateMotor(1, 1, speed.value)
                    App.device.rotateMotor(2, 0, speed.value)
                }
                onRightPressed: {
                    App.device.rotateMotor(1, 0, speed.value)
                    App.device.rotateMotor(2, 1, speed.value)
                }
                onTopPressed: {
                    App.device.rotateMotor(1, 1, speed.value)
                    App.device.rotateMotor(2, 1, speed.value)
                }
                onBottomPressed: {
                    App.device.rotateMotor(1, 0, speed.value)
                    App.device.rotateMotor(2, 0, speed.value)
                }
                onLeftReleased: {
                    App.device.stopMotor(1)
                    App.device.stopMotor(2)
                }
                onRightReleased: {
                    App.device.stopMotor(1)
                    App.device.stopMotor(2)
                }
                onTopReleased: {
                    App.device.stopMotor(1)
                    App.device.stopMotor(2)
                }
                onBottomReleased: {
                    App.device.stopMotor(1)
                    App.device.stopMotor(2)
                }
            }
        }
        Text { text: "Скорость:"; Layout.topMargin: 20 }
        Volume {
            id: speed
            min: 70; max: 255; value: 150
            decimals: 0
            spacing: parent.spacing
            Layout.fillWidth: true
        }
    }
    /*Connections {
        target: App.device
        ignoreUnknownSignals: true
        function onSpeedChanged() {
            speed.value = App.device.speed
        }
    }
    Connections {
        target: App.device.protocol
        ignoreUnknownSignals: true
        function onJointChanged(id, value) {
            jointFields.itemAt(id - 1).setValue(value)
        }
        function onStateChanged(state) {
            if (state === HobotInterface.Unconnected) {
                for (let i = 0; i < jointFields.count; ++i) {
                    jointFields.itemAt(i).clear()
                }
            }
        }
    }*/
}
