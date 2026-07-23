#pragma once

#include "outputprovider.h"

#include <QAbstractListModel>
#include <QtQml/qqmlregistration.h>

class OutputModel final : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(int count READ count NOTIFY countChanged)
    Q_PROPERTY(bool available READ available NOTIFY availabilityChanged)
    Q_PROPERTY(QString primaryName READ primaryName NOTIFY primaryOutputChanged)
    Q_PROPERTY(qreal primaryDevicePixelRatio READ primaryDevicePixelRatio
                   NOTIFY primaryOutputChanged)

public:
    enum Role {
        ConnectorRole = Qt::UserRole + 1,
        ManufacturerRole,
        ModelRole,
        SerialNumberRole,
        GeometryRole,
        AvailableGeometryRole,
        PhysicalSizeRole,
        LogicalDotsPerInchRole,
        DevicePixelRatioRole,
        RefreshRateRole,
        OrientationRole,
        PrimaryRole,
    };
    Q_ENUM(Role)

    explicit OutputModel(QObject *parent = nullptr);
    explicit OutputModel(OutputProvider *provider, QObject *parent = nullptr);

    [[nodiscard]] int rowCount(
        const QModelIndex &parent = QModelIndex()) const override;
    [[nodiscard]] QVariant data(const QModelIndex &index,
                                int role = Qt::DisplayRole) const override;
    [[nodiscard]] QHash<int, QByteArray> roleNames() const override;

    [[nodiscard]] int count() const;
    [[nodiscard]] bool available() const;
    [[nodiscard]] QString primaryName() const;
    [[nodiscard]] qreal primaryDevicePixelRatio() const;

signals:
    void countChanged();
    void availabilityChanged();
    void primaryOutputChanged();

private:
    [[nodiscard]] const OutputState *primaryOutput() const;
    void refreshOutputs();

    OutputProvider *m_provider = nullptr;
    QList<OutputState> m_outputs;
};
