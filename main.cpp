#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "clusterbackend.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    ClusterBackend backend;

    if (qEnvironmentVariable("CLUSTER_START_SCREEN") == QStringLiteral("drive")) {
        backend.showDriveScreen();
    }

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("backend", &backend);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("QtCockpitCluster", "Main");

    return app.exec();
}
