#include "core/KeyboardController.hpp"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[]) {
  QGuiApplication app(argc, argv);

  QQmlApplicationEngine engine;

  KeyboardController chromaCore;

  engine.rootContext()->setContextProperty("ChromaCore", &chromaCore);

  engine.loadFromModule("Sitykha.Chroma.UI", "Main");

  if (engine.rootObjects().isEmpty())
    return -1;

  return app.exec();
}
