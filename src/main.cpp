#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QCoreApplication>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QCoreApplication::setApplicationName("Dnevvnick");
    QCoreApplication::setApplicationVersion("0.1.0");
    QCoreApplication::setOrganizationName("Dnevvnick");

    QQmlApplicationEngine engine;
    engine.loadFromModule("Dnevvnick", "Main");

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
