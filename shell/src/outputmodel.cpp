#include "outputmodel.h"

#include <QVariant>

OutputModel::OutputModel(QObject *parent)
    : OutputModel(new QtOutputProvider, parent)
{
    m_provider->setParent(this);
}

OutputModel::OutputModel(OutputProvider *provider, QObject *parent)
    : QAbstractListModel(parent)
    , m_provider(provider)
{
    Q_ASSERT(m_provider != nullptr);
    connect(m_provider, &OutputProvider::outputsChanged, this,
            &OutputModel::refreshOutputs);
    refreshOutputs();
}

int OutputModel::rowCount(const QModelIndex &parent) const
{
    return parent.isValid() ? 0 : m_outputs.size();
}

QVariant OutputModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.parent().isValid()
        || index.row() < 0 || index.row() >= m_outputs.size()) {
        return {};
    }

    const OutputState &output = m_outputs.at(index.row());
    switch (role) {
    case ConnectorRole:
        return output.connector;
    case ManufacturerRole:
        return output.manufacturer;
    case ModelRole:
        return output.model;
    case SerialNumberRole:
        return output.serialNumber;
    case GeometryRole:
        return output.geometry;
    case AvailableGeometryRole:
        return output.availableGeometry;
    case PhysicalSizeRole:
        return output.physicalSize;
    case LogicalDotsPerInchRole:
        return output.logicalDotsPerInch;
    case DevicePixelRatioRole:
        return output.devicePixelRatio;
    case RefreshRateRole:
        return output.refreshRate;
    case OrientationRole:
        return static_cast<int>(output.orientation);
    case PrimaryRole:
        return output.primary;
    default:
        return {};
    }
}

QHash<int, QByteArray> OutputModel::roleNames() const
{
    return {
        {ConnectorRole, "connector"},
        {ManufacturerRole, "manufacturer"},
        {ModelRole, "model"},
        {SerialNumberRole, "serialNumber"},
        {GeometryRole, "geometry"},
        {AvailableGeometryRole, "availableGeometry"},
        {PhysicalSizeRole, "physicalSize"},
        {LogicalDotsPerInchRole, "logicalDotsPerInch"},
        {DevicePixelRatioRole, "devicePixelRatio"},
        {RefreshRateRole, "refreshRate"},
        {OrientationRole, "orientation"},
        {PrimaryRole, "primary"},
    };
}

int OutputModel::count() const
{
    return m_outputs.size();
}

bool OutputModel::available() const
{
    return !m_outputs.isEmpty();
}

QString OutputModel::primaryName() const
{
    const OutputState *output = primaryOutput();
    return output == nullptr ? QString {} : output->connector;
}

qreal OutputModel::primaryDevicePixelRatio() const
{
    const OutputState *output = primaryOutput();
    return output == nullptr ? 0.0 : output->devicePixelRatio;
}

const OutputState *OutputModel::primaryOutput() const
{
    for (const OutputState &output : m_outputs) {
        if (output.primary) {
            return &output;
        }
    }

    return m_outputs.isEmpty() ? nullptr : &m_outputs.constFirst();
}

void OutputModel::refreshOutputs()
{
    QList<OutputState> nextOutputs = m_provider->outputs();
    if (nextOutputs == m_outputs) {
        return;
    }

    const int previousCount = count();
    const bool previouslyAvailable = available();
    const QString previousPrimaryName = primaryName();
    const qreal previousPrimaryScale = primaryDevicePixelRatio();

    beginResetModel();
    m_outputs = std::move(nextOutputs);
    endResetModel();

    if (count() != previousCount) {
        emit countChanged();
    }
    if (available() != previouslyAvailable) {
        emit availabilityChanged();
    }
    if (primaryName() != previousPrimaryName
        || !qFuzzyCompare(primaryDevicePixelRatio(), previousPrimaryScale)) {
        emit primaryOutputChanged();
    }
}
