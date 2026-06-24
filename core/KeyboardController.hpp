#pragma once
#include <QObject>

class KeyboardController : public QObject {
  Q_OBJECT

public:
  explicit KeyboardController(QObject *parent = nullptr);

  Q_INVOKABLE void setKeyboardColor(int r, int g, int b);
  Q_INVOKABLE void setKeyboardBrightness(int brightness);

  Q_INVOKABLE int getKeyboardColorR();
  Q_INVOKABLE int getKeyboardColorG();
  Q_INVOKABLE int getKeyboardColorB();
  Q_INVOKABLE int getKeyboardBrightness();
};
