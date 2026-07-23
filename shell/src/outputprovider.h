#pragma once

#include <QList>
#include <QObject>
#include <QRect>
#include <QSet>
#include <QSizeF>
#include <QString>

class QScreen;

struct OutputState
{
    QString connector;
    QString manufacturer;
    QString model;
    QString serialNumber;
    QRect geometry;
    QRect availableGeometry;
    QSizeF physicalSize;
    qreal logicalDotsPerInch = 0.0;
    qreal devicePixelRatio = 0.0;
    qreal refreshRate = 0.0;
    Qt::ScreenOrientation orientation = Qt::PrimaryOrientation;
    bool primary = false;

    bool operator==(const OutputState &) const = default;
};

class OutputProvider : public QObject
{
    Q_OBJECT

public:
    using QObject::QObject;

    [[nodiscard]] virtual QList<OutputState> outputs() const = 0;

signals:
    void outputsChanged();
};

class QtOutputProvider final : public OutputProvider
{
    Q_OBJECT

public:
    explicit QtOutputProvider(QObject *parent = nullptr);

    [[nodiscard]] QList<OutputState> outputs() const override;

private:
    void connectScreen(QScreen *screen);

    QSet<QScreen *> m_connectedScreens;
};
