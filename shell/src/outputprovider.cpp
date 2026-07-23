#include "outputprovider.h"

#include <QGuiApplication>
#include <QScreen>

QtOutputProvider::QtOutputProvider(QObject *parent)
    : OutputProvider(parent)
{
    auto *application = qobject_cast<QGuiApplication *>(
        QCoreApplication::instance());
    Q_ASSERT(application != nullptr);

    connect(application, &QGuiApplication::screenAdded, this,
            [this](QScreen *screen) {
                connectScreen(screen);
                emit outputsChanged();
            });
    connect(application, &QGuiApplication::screenRemoved, this,
            [this](QScreen *screen) {
                m_connectedScreens.remove(screen);
                emit outputsChanged();
            });
    connect(application, &QGuiApplication::primaryScreenChanged, this,
            [this] { emit outputsChanged(); });

    for (QScreen *screen : QGuiApplication::screens()) {
        connectScreen(screen);
    }
}

QList<OutputState> QtOutputProvider::outputs() const
{
    const QList<QScreen *> screens = QGuiApplication::screens();
    QList<OutputState> states;
    states.reserve(screens.size());

    const QScreen *primaryScreen = QGuiApplication::primaryScreen();
    for (const QScreen *screen : screens) {
        states.append(OutputState {
            .connector = screen->name(),
            .manufacturer = screen->manufacturer(),
            .model = screen->model(),
            .serialNumber = screen->serialNumber(),
            .geometry = screen->geometry(),
            .availableGeometry = screen->availableGeometry(),
            .physicalSize = screen->physicalSize(),
            .logicalDotsPerInch = screen->logicalDotsPerInch(),
            .devicePixelRatio = screen->devicePixelRatio(),
            .refreshRate = screen->refreshRate(),
            .orientation = screen->orientation(),
            .primary = screen == primaryScreen,
        });
    }

    return states;
}

void QtOutputProvider::connectScreen(QScreen *screen)
{
    if (screen == nullptr || m_connectedScreens.contains(screen)) {
        return;
    }

    m_connectedScreens.insert(screen);
    const auto relayChange = [this] { emit outputsChanged(); };

    connect(screen, &QScreen::geometryChanged, this, relayChange);
    connect(screen, &QScreen::availableGeometryChanged, this, relayChange);
    connect(screen, &QScreen::physicalSizeChanged, this, relayChange);
    connect(screen, &QScreen::physicalDotsPerInchChanged, this, relayChange);
    connect(screen, &QScreen::logicalDotsPerInchChanged, this, relayChange);
    connect(screen, &QScreen::orientationChanged, this, relayChange);
    connect(screen, &QScreen::refreshRateChanged, this, relayChange);
    connect(screen, &QObject::destroyed, this, [this, screen] {
        m_connectedScreens.remove(screen);
    });
}
