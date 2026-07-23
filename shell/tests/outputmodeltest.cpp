#include "outputmodel.h"

#include <QSignalSpy>
#include <QTest>

class FakeOutputProvider final : public OutputProvider
{
    Q_OBJECT

public:
    using OutputProvider::OutputProvider;

    [[nodiscard]] QList<OutputState> outputs() const override
    {
        return m_outputs;
    }

    void setOutputs(QList<OutputState> outputs)
    {
        m_outputs = std::move(outputs);
        emit outputsChanged();
    }

private:
    QList<OutputState> m_outputs;
};

class OutputModelTest final : public QObject
{
    Q_OBJECT

private:
    static OutputState makeOutput(const QString &connector, bool primary,
                                  qreal scale = 1.0)
    {
        return OutputState {
            .connector = connector,
            .manufacturer = QStringLiteral("Modern Displays"),
            .model = QStringLiteral("Reference"),
            .serialNumber = QStringLiteral("TEST-001"),
            .geometry = QRect(0, 0, 2560, 1440),
            .availableGeometry = QRect(0, 40, 2560, 1400),
            .physicalSize = QSizeF(600.0, 340.0),
            .logicalDotsPerInch = 96.0,
            .devicePixelRatio = scale,
            .refreshRate = 60.0,
            .orientation = Qt::LandscapeOrientation,
            .primary = primary,
        };
    }

private slots:
    void exposesExplicitUnavailableState()
    {
        FakeOutputProvider provider;
        OutputModel model(&provider);

        QCOMPARE(model.count(), 0);
        QVERIFY(!model.available());
        QVERIFY(model.primaryName().isEmpty());
        QCOMPARE(model.primaryDevicePixelRatio(), 0.0);
        QCOMPARE(model.roleNames().value(OutputModel::ConnectorRole),
                 QByteArray("connector"));
    }

    void reflectsOutputAddAndRemoveTransitions()
    {
        FakeOutputProvider provider;
        OutputModel model(&provider);
        QSignalSpy countSpy(&model, &OutputModel::countChanged);
        QSignalSpy availabilitySpy(&model, &OutputModel::availabilityChanged);
        QSignalSpy primarySpy(&model, &OutputModel::primaryOutputChanged);

        provider.setOutputs({makeOutput(QStringLiteral("DP-1"), true, 1.25)});

        QCOMPARE(model.count(), 1);
        QVERIFY(model.available());
        QCOMPARE(model.primaryName(), QStringLiteral("DP-1"));
        QCOMPARE(model.primaryDevicePixelRatio(), 1.25);
        QCOMPARE(countSpy.count(), 1);
        QCOMPARE(availabilitySpy.count(), 1);
        QCOMPARE(primarySpy.count(), 1);

        const QModelIndex first = model.index(0, 0);
        QCOMPARE(model.data(first, OutputModel::GeometryRole).toRect(),
                 QRect(0, 0, 2560, 1440));
        QCOMPARE(model.data(first, OutputModel::PrimaryRole).toBool(), true);
        QCOMPARE(model.data(first, OutputModel::RefreshRateRole).toReal(), 60.0);

        provider.setOutputs({});

        QCOMPARE(model.count(), 0);
        QVERIFY(!model.available());
        QCOMPARE(countSpy.count(), 2);
        QCOMPARE(availabilitySpy.count(), 2);
        QCOMPARE(primarySpy.count(), 2);
    }

    void tracksPrimaryOutputAndMetricChanges()
    {
        FakeOutputProvider provider;
        provider.setOutputs({
            makeOutput(QStringLiteral("DP-1"), true),
            makeOutput(QStringLiteral("HDMI-A-1"), false, 2.0),
        });
        OutputModel model(&provider);
        QSignalSpy primarySpy(&model, &OutputModel::primaryOutputChanged);
        QSignalSpy resetSpy(&model, &QAbstractItemModel::modelReset);

        provider.setOutputs({
            makeOutput(QStringLiteral("DP-1"), false),
            makeOutput(QStringLiteral("HDMI-A-1"), true, 2.0),
        });

        QCOMPARE(model.count(), 2);
        QCOMPARE(model.primaryName(), QStringLiteral("HDMI-A-1"));
        QCOMPARE(model.primaryDevicePixelRatio(), 2.0);
        QCOMPARE(primarySpy.count(), 1);
        QCOMPARE(resetSpy.count(), 1);

        provider.setOutputs(provider.outputs());
        QCOMPARE(resetSpy.count(), 1);
    }
};

QTEST_GUILESS_MAIN(OutputModelTest)

#include "outputmodeltest.moc"
