#include <LayerShellQt/window.h>

#include <QCommandLineOption>
#include <QCommandLineParser>
#include <QGuiApplication>
#include <QMargins>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QSize>
#include <QString>
#include <QVariantMap>

namespace {

constexpr int PanelHeight = 48;
constexpr int PanelTopMargin = 8;
constexpr int DockWidth = 548;
constexpr int DockHeight = 72;
constexpr int DockBottomMargin = 16;

enum class SurfaceMode {
    Laboratory,
    Panel,
    Dock,
};

bool hasArgument(int argc, char *argv[], const char *argument)
{
    for (int index = 1; index < argc; ++index) {
        if (qstrcmp(argv[index], argument) == 0) {
            return true;
        }
    }
    return false;
}

void configureLayerShellSurface(QQuickWindow *window, SurfaceMode mode)
{
    auto *layerWindow = LayerShellQt::Window::get(window);
    LayerShellQt::Window::Anchors anchors;

    if (mode == SurfaceMode::Panel) {
        anchors.setFlag(LayerShellQt::Window::AnchorTop);
        anchors.setFlag(LayerShellQt::Window::AnchorLeft);
        anchors.setFlag(LayerShellQt::Window::AnchorRight);
        layerWindow->setDesiredSize(QSize(0, PanelHeight));
        layerWindow->setMargins(QMargins(12, PanelTopMargin, 12, 0));
        layerWindow->setExclusiveEdge(LayerShellQt::Window::AnchorTop);
        layerWindow->setExclusiveZone(PanelHeight + PanelTopMargin);
        layerWindow->setScope(QStringLiteral("modernlinux-panel"));
    } else {
        anchors.setFlag(LayerShellQt::Window::AnchorBottom);
        layerWindow->setDesiredSize(QSize(DockWidth, DockHeight));
        layerWindow->setMargins(QMargins(0, 0, 0, DockBottomMargin));
        layerWindow->setExclusiveZone(0);
        layerWindow->setScope(QStringLiteral("modernlinux-dock"));
    }

    layerWindow->setAnchors(anchors);
    layerWindow->setLayer(LayerShellQt::Window::LayerTop);
    layerWindow->setKeyboardInteractivity(
        LayerShellQt::Window::KeyboardInteractivityNone);
}

} // namespace

int main(int argc, char *argv[])
{
    const bool requestedSelfTest = hasArgument(argc, argv, "--self-test");
    if (requestedSelfTest && qEnvironmentVariableIsEmpty("QT_QPA_PLATFORM")) {
        qputenv("QT_QPA_PLATFORM", "offscreen");
    }

    QGuiApplication application(argc, argv);
    QGuiApplication::setOrganizationName(QStringLiteral("ModernLinux"));
    QGuiApplication::setApplicationName(QStringLiteral("ModernShell"));
    QGuiApplication::setApplicationDisplayName(QStringLiteral("ModernShell"));
    QGuiApplication::setApplicationVersion(QStringLiteral(MODERN_LINUX_VERSION));

    QCommandLineParser parser;
    parser.setApplicationDescription(
        QStringLiteral("ModernLinux shell development runtime"));
    parser.addHelpOption();
    parser.addVersionOption();

    QCommandLineOption panelOption(
        QStringLiteral("panel"),
        QStringLiteral("Run as a native Wayland layer-shell top panel."));
    QCommandLineOption dockOption(
        QStringLiteral("dock"),
        QStringLiteral("Run as a native Wayland layer-shell dock."));
    QCommandLineOption selfTestOption(
        QStringLiteral("self-test"),
        QStringLiteral("Load the QML scene offscreen and exit."));
    parser.addOption(panelOption);
    parser.addOption(dockOption);
    parser.addOption(selfTestOption);
    parser.process(application);

    if (parser.isSet(panelOption) && parser.isSet(dockOption)) {
        qCritical("Choose either --panel or --dock, not both.");
        return 2;
    }

    const SurfaceMode surfaceMode = parser.isSet(panelOption)
        ? SurfaceMode::Panel
        : parser.isSet(dockOption) ? SurfaceMode::Dock
                                   : SurfaceMode::Laboratory;
    const bool selfTestMode = parser.isSet(selfTestOption);

    if (!selfTestMode && surfaceMode != SurfaceMode::Laboratory
        && !QGuiApplication::platformName().contains(QStringLiteral("wayland"),
                                                      Qt::CaseInsensitive)) {
        qCritical("Native shell surfaces require the Qt Wayland platform plugin.");
        return 2;
    }

    const QString surfaceName = surfaceMode == SurfaceMode::Panel
        ? QStringLiteral("panel")
        : surfaceMode == SurfaceMode::Dock ? QStringLiteral("dock")
                                           : QStringLiteral("laboratory");

    QQmlApplicationEngine engine;
    engine.setInitialProperties(QVariantMap {
        {QStringLiteral("surfaceMode"), surfaceName},
        {QStringLiteral("shellVersion"), QStringLiteral(MODERN_LINUX_VERSION)},
    });

    engine.loadFromModule(QStringLiteral("ModernLinux.Shell"),
                          QStringLiteral("Main"));

    if (engine.rootObjects().isEmpty()) {
        qCritical("ModernShell could not load its root QML object.");
        return 3;
    }

    auto *window = qobject_cast<QQuickWindow *>(engine.rootObjects().constFirst());
    if (window == nullptr) {
        qCritical("ModernShell root object is not a QQuickWindow.");
        return 4;
    }

    if (!selfTestMode && surfaceMode != SurfaceMode::Laboratory) {
        configureLayerShellSurface(window, surfaceMode);
    }

    if (selfTestMode) {
        qInfo("ModernShell QML smoke test passed (version %s).",
              MODERN_LINUX_VERSION);
        return 0;
    }

    window->show();
    return application.exec();
}
