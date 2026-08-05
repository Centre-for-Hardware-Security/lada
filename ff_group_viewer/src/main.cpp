#include "MainWindow.h"

#include <QApplication>
#include <QCommandLineOption>
#include <QCommandLineParser>
#include <QCoreApplication>
#include <QSurfaceFormat>

#include <cstring>

int main(int argc, char *argv[])
{
    bool useSoftwareOpenGl = false;
    for (int i = 1; i < argc; ++i) {
        if (std::strcmp(argv[i], "--software-gl") == 0) {
            useSoftwareOpenGl = true;
            break;
        }
    }

    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QCoreApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
    if (useSoftwareOpenGl) {
        QCoreApplication::setAttribute(Qt::AA_UseSoftwareOpenGL);
    }

    QSurfaceFormat format;
    format.setRenderableType(QSurfaceFormat::OpenGL);
    format.setVersion(2, 1);
    format.setDepthBufferSize(0);
    format.setStencilBufferSize(0);
    format.setSamples(4);
    format.setSwapInterval(1);
    QSurfaceFormat::setDefaultFormat(format);

    QApplication application(argc, argv);
    QApplication::setOrganizationName(QStringLiteral("HardwareSecurity"));
    QApplication::setApplicationName(QStringLiteral("FFGroupViewer"));
    QApplication::setApplicationDisplayName(
        QStringLiteral("FF Ground-Truth / DANA Group Viewer"));

    QCommandLineParser parser;
    parser.setApplicationDescription(QStringLiteral(
        "High-performance flip-flop placement viewer with ground-truth and "
        "DANA-predicted grouping modes."));
    parser.addHelpOption();
    parser.addVersionOption();

    QCommandLineOption coordinatesOption(
        QStringList() << QStringLiteral("c") << QStringLiteral("coords-folder"),
        QStringLiteral("Initial folder containing coordinate CSV files."),
        QStringLiteral("folder"));
    QCommandLineOption groupsOption(
        QStringList() << QStringLiteral("g") << QStringLiteral("groups-folder"),
        QStringLiteral("Initial folder containing DANA text outputs."),
        QStringLiteral("folder"));
    QCommandLineOption softwareOption(
        QStringLiteral("software-gl"),
        QStringLiteral(
            "Use Qt's software OpenGL backend. Useful over remote desktop or "
            "when the GPU driver is unavailable."));

    parser.addOption(coordinatesOption);
    parser.addOption(groupsOption);
    parser.addOption(softwareOption);
    parser.process(application);

    MainWindow window(
        parser.value(coordinatesOption),
        parser.value(groupsOption));
    window.show();

    return application.exec();
}
