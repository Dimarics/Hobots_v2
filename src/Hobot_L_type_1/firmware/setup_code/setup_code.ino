#include <SoftwareSerial.h>

class HobotMotor {
public:
  HobotMotor(uint8_t dir_pin, uint8_t pwm) : m_dirPin(dir_pin), m_pwmPin(pwm) {
    pinMode(m_dirPin, OUTPUT);
    pinMode(m_pwmPin, OUTPUT);
    stop();
  }
  void rotate(bool dir, float speed) {
    if (dir) {
      digitalWrite(m_dirPin, HIGH);
      analogWrite(m_pwmPin, speed);
    } else {
      digitalWrite(m_dirPin, LOW);
      analogWrite(m_pwmPin, speed);
    }
  }
  void stop() {
    analogWrite(m_pwmPin, 0);
  }
private:
  uint8_t m_dirPin;
  uint8_t m_pwmPin;
};

uint8_t ports[6][2] {
    {  9,  4 },
    { 10,  7 },
    { A3, A2 },
    { A6, A1 },
    { 13, 12 },
    {  2,  8 },
};

HobotMotor motors[2] { HobotMotor(5, 3), HobotMotor(11, 6) };

void rotateMotor(uint8_t i, bool dir, uint8_t speed) {
  motors[i].rotate(dir, speed);
}

/*void setColor(uint8_t i, uint8_t r, uint8_t g, uint8_t b) {
  LedStrip.setPixelColor(i, LedStrip.Color(r, g, b));
  LedStrip.show();
}*/

void waitForBytesAvailable(HardwareSerial &port, int size) {
  //uint32_t timeout = millis();
  //while (port.available() < size && millis() - timeout >= 50) {}
}

/*void getColor(uint8_t i, uint8_t *r, uint8_t *g, uint8_t *b, uint16_t *c) {
  uint8_t package[5] = { 2, 0, 0, 0, 0 };
  ports[i].write(package, 5);
  waitForBytesAvailable(ports[i], 8);
  uint16_t red = (ports[i].read() << 8) | ports[i].read();
  uint16_t green = (ports[i].read() << 8) | ports[i].read();
  uint16_t blue = (ports[i].read() << 8) | ports[i].read();
  uint16_t clear = (ports[i].read() << 8) | ports[i].read();
  if (clear == 0) {
    *r = *g = *b = 0;
    return;
  }
  *r = (float)red / (float)clear * 255.f;
  *g = (float)green / (float)clear * 255.f;
  *b = (float)blue / (float)clear * 255.f;
  *c = clear;
}

uint8_t getRed(uint8_t i) {
  uint8_t r, g, b;
  uint16_t c;
  getColor(i, &r, &g, &b, &c);
  return r;
}

uint8_t getGreen(uint8_t i) {
  uint8_t r, g, b;
  uint16_t c;
  getColor(i, &r, &g, &b, &c);
  return g;
}

uint8_t getBlue(uint8_t i) {
  uint8_t r, g, b;
  uint16_t c;
  getColor(i, &r, &g, &b, &c);
  return b;
}

void setColorSensorBrightness(uint8_t i, uint8_t val) {
  uint8_t data[5] = { 3, val, 0, 0, 0 };
  ports[i].write(data, 5);
}

uint16_t getIlluminance(uint8_t i) {
  uint8_t r, g, b;
  uint16_t c;
  getColor(i, &r, &g, &b, &c);
  return c;
}

uint16_t getReflection(uint8_t i) {
  uint8_t r, g, b;
  uint16_t c;
  setColorSensorBrightness(i, 255);
  getColor(i, &r, &g, &b, &c);
  return c;
}*/

bool touchSensor(uint8_t i) {
  pinMode(ports[i][1], INPUT_PULLUP);
  return digitalRead(ports[i][1]);
}

float getDistance(uint8_t i, float scale) {
  const uint8_t trig_pin = ports[i][1];
  const uint8_t echo_pin = ports[i][0];
  pinMode(trig_pin, OUTPUT);
  pinMode(echo_pin, INPUT);
  digitalWrite(trig_pin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trig_pin, LOW);
  return 0.17 * pulseIn(echo_pin, HIGH) * scale;
}

void settings() {
}

void setup() {
  Serial.begin(9600);
}

void loop() {
  Serial.println(touchSensor(0));
  delay(200);
}