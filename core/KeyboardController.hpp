#pragma once
#include <QObject>

class KeyboardController : public QObject {
  Q_OBJECT

public:
  explicit KeyboardController(QObject *parent = nullptr);

  Q_INVOKABLE void setKeyboardColor(int r, int g, int b);
  Q_INVOKABLE void setKeyboardBrightness(int brightness);
};
