#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <consolehandler.h>
#include <camerahandler.h>

int main(int argc, char *argv[])
{
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
#endif
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    ConsoleHandler consoleHandler;
    engine.rootContext()->setContextProperty("ConsoleHandler", &consoleHandler);
    qmlRegisterType<camerahandler>("camhan", 1, 0, "CameraHandler");
    const QUrl url(QStringLiteral("qrc:/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}
