#include "runtimecontext.h"

#include <QGuiApplication>
#include <QSysInfo>

RuntimeContext::RuntimeContext(QObject *parent)
    : QObject(parent)
    , m_sessionType(qEnvironmentVariable("XDG_SESSION_TYPE", "unknown"))
    , m_desktopName(qEnvironmentVariable("XDG_CURRENT_DESKTOP", "unknown"))
    , m_platformName(QGuiApplication::platformName())
    , m_hostName(QSysInfo::machineHostName())
    , m_now(QDateTime::currentDateTime())
{
    m_clockTimer.setInterval(1000);
    m_clockTimer.setTimerType(Qt::VeryCoarseTimer);
    connect(&m_clockTimer, &QTimer::timeout, this,
            &RuntimeContext::refreshClock);
    m_clockTimer.start();
}

QString RuntimeContext::sessionType() const
{
    return m_sessionType;
}

QString RuntimeContext::desktopName() const
{
    return m_desktopName;
}

QString RuntimeContext::platformName() const
{
    return m_platformName;
}

QString RuntimeContext::hostName() const
{
    return m_hostName;
}

bool RuntimeContext::wayland() const
{
    return m_sessionType.compare(QStringLiteral("wayland"),
                                 Qt::CaseInsensitive) == 0
        && m_platformName.contains(QStringLiteral("wayland"),
                                   Qt::CaseInsensitive);
}

QDateTime RuntimeContext::now() const
{
    return m_now;
}

void RuntimeContext::refreshClock()
{
    const QDateTime current = QDateTime::currentDateTime();
    if (current.time().hour() == m_now.time().hour()
        && current.time().minute() == m_now.time().minute()
        && current.date() == m_now.date()) {
        return;
    }

    m_now = current;
    emit nowChanged();
}
