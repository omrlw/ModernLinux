#pragma once

#include <QDateTime>
#include <QObject>
#include <QString>
#include <QTimer>
#include <QtQml/qqmlregistration.h>

class RuntimeContext final : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString sessionType READ sessionType CONSTANT)
    Q_PROPERTY(QString desktopName READ desktopName CONSTANT)
    Q_PROPERTY(QString platformName READ platformName CONSTANT)
    Q_PROPERTY(QString hostName READ hostName CONSTANT)
    Q_PROPERTY(bool wayland READ wayland CONSTANT)
    Q_PROPERTY(QDateTime now READ now NOTIFY nowChanged)

public:
    explicit RuntimeContext(QObject *parent = nullptr);

    [[nodiscard]] QString sessionType() const;
    [[nodiscard]] QString desktopName() const;
    [[nodiscard]] QString platformName() const;
    [[nodiscard]] QString hostName() const;
    [[nodiscard]] bool wayland() const;
    [[nodiscard]] QDateTime now() const;

signals:
    void nowChanged();

private:
    void refreshClock();

    QString m_sessionType;
    QString m_desktopName;
    QString m_platformName;
    QString m_hostName;
    QDateTime m_now;
    QTimer m_clockTimer;
};
