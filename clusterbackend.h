#pragma once

#include <QObject>
#include <QString>
#include <QTimer>

class ClusterBackend : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double speedKmh READ speedKmh WRITE setSpeedKmh NOTIFY speedKmhChanged)
    Q_PROPERTY(double powerKwh READ powerKwh WRITE setPowerKwh NOTIFY powerKwhChanged)
    Q_PROPERTY(int rangeKm READ rangeKm WRITE setRangeKm NOTIFY rangeKmChanged)
    Q_PROPERTY(int odometerKm READ odometerKm WRITE setOdometerKm NOTIFY odometerKmChanged)
    Q_PROPERTY(double tripKm READ tripKm WRITE setTripKm NOTIFY tripKmChanged)
    Q_PROPERTY(int ambientTempC READ ambientTempC WRITE setAmbientTempC NOTIFY ambientTempCChanged)
    Q_PROPERTY(QString timeText READ timeText NOTIFY timeTextChanged)
    Q_PROPERTY(QString gear READ gear WRITE setGear NOTIFY gearChanged)
    Q_PROPERTY(QString driveMode READ driveMode CONSTANT)
    Q_PROPERTY(QString energyMode READ energyMode CONSTANT)
    Q_PROPERTY(int navigationDistanceM READ navigationDistanceM CONSTANT)
    Q_PROPERTY(QString navigationRoad READ navigationRoad CONSTANT)
    Q_PROPERTY(double seatHeightFt READ seatHeightFt CONSTANT)
    Q_PROPERTY(int seatAngleDeg READ seatAngleDeg CONSTANT)
    Q_PROPERTY(int systemCheckProgress READ systemCheckProgress WRITE setSystemCheckProgress NOTIFY systemCheckProgressChanged)
    Q_PROPERTY(bool systemReady READ systemReady NOTIFY systemReadyChanged)
    Q_PROPERTY(QString screen READ screen NOTIFY screenChanged)

public:
    explicit ClusterBackend(QObject *parent = nullptr);

    double speedKmh() const { return m_speedKmh; }
    void setSpeedKmh(double value);

    double powerKwh() const { return m_powerKwh; }
    void setPowerKwh(double value);

    int rangeKm() const { return m_rangeKm; }
    void setRangeKm(int value);

    int odometerKm() const { return m_odometerKm; }
    void setOdometerKm(int value);

    double tripKm() const { return m_tripKm; }
    void setTripKm(double value);

    int ambientTempC() const { return m_ambientTempC; }
    void setAmbientTempC(int value);

    QString timeText() const { return m_timeText; }

    QString gear() const { return m_gear; }
    void setGear(const QString &value);

    QString driveMode() const { return m_driveMode; }
    QString energyMode() const { return m_energyMode; }
    int navigationDistanceM() const { return m_navigationDistanceM; }
    QString navigationRoad() const { return m_navigationRoad; }
    double seatHeightFt() const { return m_seatHeightFt; }
    int seatAngleDeg() const { return m_seatAngleDeg; }

    int systemCheckProgress() const { return m_systemCheckProgress; }
    void setSystemCheckProgress(int value);

    bool systemReady() const { return m_systemReady; }
    QString screen() const { return m_screen; }

    // Demo controls: skip the welcome check or replay it.
    Q_INVOKABLE void skipSystemCheck();
    Q_INVOKABLE void restartSystemCheck();
    Q_INVOKABLE void showDriveScreen();

signals:
    void speedKmhChanged();
    void powerKwhChanged();
    void rangeKmChanged();
    void odometerKmChanged();
    void tripKmChanged();
    void ambientTempCChanged();
    void timeTextChanged();
    void gearChanged();
    void systemCheckProgressChanged();
    void systemReadyChanged();
    void screenChanged();

private:
    void setScreen(const QString &value);

    double m_speedKmh = 90.0;
    double m_powerKwh = 8.6;
    int m_rangeKm = 395;
    int m_odometerKm = 23995;
    double m_tripKm = 89.0;
    int m_ambientTempC = 28;
    QString m_timeText;

    QString m_gear = QStringLiteral("P");
    const QString m_driveMode = QStringLiteral("HEV");
    const QString m_energyMode = QStringLiteral("ECO");
    const int m_navigationDistanceM = 302;
    const QString m_navigationRoad = QStringLiteral("Nanjing East Rd");
    const double m_seatHeightFt = 1.4;
    const int m_seatAngleDeg = 115;

    int m_systemCheckProgress = 0;
    bool m_systemReady = false;
    QString m_screen = QStringLiteral("check");

    QTimer m_checkTimer;
    QTimer m_switchTimer;
    QTimer m_clockTimer;
};
