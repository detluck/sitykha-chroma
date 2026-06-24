#include "KeyboardController.hpp"
#include <fstream>
#include <iostream>

KeyboardController::KeyboardController(QObject *parent) : QObject(parent) {}

void KeyboardController::setKeyboardColor(int r, int g, int b) {
  std::ofstream file("/sys/class/leds/rgb:kbd_backlight/multi_intensity");
  if (file.is_open()) {
    file << r << " " << g << " " << b;
    file.close();
  } else {
    std::cerr << "Failed to open hardware control file.\n";
  }
}

void KeyboardController::setKeyboardBrightness(int level) {
  std::ofstream file("/sys/class/leds/rgb:kbd_backlight/brightness");
  if (file.is_open()) {
    file << level;
    file.close();
  }
}

int KeyboardController::getKeyboardColorR() {
  std::ifstream file("/sys/class/leds/rgb:kbd_backlight/multi_intensity");
  int r = 255, g = 255, b = 255;
  if (file.is_open()) {
    file >> r >> g >> b;
    file.close();
  }
  return r;
}

int KeyboardController::getKeyboardColorG() {
  std::ifstream file("/sys/class/leds/rgb:kbd_backlight/multi_intensity");
  int r = 255, g = 255, b = 255;
  if (file.is_open()) {
    file >> r >> g >> b;
    file.close();
  }
  return g;
}

int KeyboardController::getKeyboardColorB() {
  std::ifstream file("/sys/class/leds/rgb:kbd_backlight/multi_intensity");
  int r = 255, g = 255, b = 255;
  if (file.is_open()) {
    file >> r >> g >> b;
    file.close();
  }
  return b;
}

int KeyboardController::getKeyboardBrightness() {
  std::ifstream file("/sys/class/leds/rgb:kbd_backlight/brightness");
  int level = 100;
  if (file.is_open()) {
    file >> level;
    file.close();
  }
  return level;
}
