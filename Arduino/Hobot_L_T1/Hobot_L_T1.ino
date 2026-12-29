#include <SoftwareSerial.h>
#include "HobotDevice.h"
#include "HobotMotorV2.h"

const uint8_t motors_count = 2;

//SoftwareSerial bluetoothSerial(10, 11); // rx, tx;
SoftwareSerial bluetoothSerial(2, 8); // порт 6

HobotMotor* motors[motors_count] {
  new HobotMotorV2(5, 3),
  new HobotMotorV2(6, 11),
  //new HobotMotorV2(7, 6),
  //new HobotMotorV2(4, 5),
};

HobotDevice device("Хобот L");

void setup() {
  bluetoothSerial.begin(9600);
  device.setSerial(bluetoothSerial);
  device.setMotors(motors, motors_count);
}

void loop() {
  device.poll();
}
