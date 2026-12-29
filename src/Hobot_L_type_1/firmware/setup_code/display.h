/*
 * hl_classic_internal_oled_display_128x64_check
 * 
 * Проверка встроенного OLED дисплея ХЛ Классический
 * 
 * Ссылка на библиотеку дисплея https://github.com/adafruit/Adafruit_SSD1306/
 * 
 * Инструменты → Плата → Arduino Uno
 * 
 * Copyright (C) 2025. v1.0 / MES
 */

// Подключение файла с библиотекой графических примитивов
#include <Adafruit_GFX.h>
// Подключение файла с библиотекой для дисплея
#include <Adafruit_SSD1306.h>

// Количество пикселей по ширине дисплея
const uint8_t SCREEN_WIDTH = 128;
// Количество пикселей по высоте дисплея
const uint8_t SCREEN_HEIGHT = 64;

// Адрес дисплея на шине I2C
const uint8_t SCREEN_ADDRESS = 0x3C;

// Создание объекта для работы с дисплеем
Adafruit_SSD1306 display(SCREEN_WIDTH, SCREEN_HEIGHT, &Wire, -1); // -1 чтобы не использовать контакт RESET у дисплея

void setDisplayText(const char *text) {
  display.clearDisplay();
  display.setTextColor(SSD1306_WHITE);
  display.setCursor(0, 17);
  display.setTextSize(2); // Размер шрифта
  display.println(text); // Выводимый текст
  display.display();
}

void setup() {
  // Попытка иницализации объекта дисплея
  if(!display.begin(SSD1306_SWITCHCAPVCC, SCREEN_ADDRESS)) {
    Serial.println(F("SSD1306 allocation failed"));
  }
  display.clearDisplay();
  setDisplayText("hobots L");
}

void loop() {
}