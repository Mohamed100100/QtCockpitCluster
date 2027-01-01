#include "clusterbackend.h"

#include <QDateTime>
#include <QTime>
#include <QtGlobal>

ClusterBackend::ClusterBackend(QObject *parent)
    : QObject(parent)
{
    m_timeText = QTime::currentTime().toString(QStringLiteral("HH:mm"));

    m_clockTimer.setInterval(1000);
    connect(&m_clockTimer, &QTimer::timeout, this, [this]() {
        const QString now = QTime::currentTime().toString(QStringLiteral("HH:mm"));
        if (now != m_timeText) {
            m_timeText = now;
            emit timeTextChanged();
        }
    });
    m_clockTimer.start();

    m_checkTimer.setInterval(55);
    connect(&m_checkTimer, &QTimer::timeout, this, [this]() {
        if (m_systemCheckProgress >= 100) {
            m_checkTimer.stop();
            return;
        }

        setSystemCheckProgress(m_systemCheckProgress + 1);

        if (m_systemCheckProgress >= 100) {
            m_checkTimer.stop();
            if (!m_systemReady) {
                m_systemReady = true;
                emit systemReadyChanged();
            }
            // Let "SYSTEM READY" sit on screen briefly before the drive view.
            m_switchTimer.start(900);
        }
    });

    m_switchTimer.setSingleShot(true);
    connect(&m_switchTimer, &QTimer::timeout, this, [this]() {
        setScreen(QStringLiteral("drive"));
        setGear(QStringLiteral("D"));
    });

    m_checkTimer.start();
}

void ClusterBackend::setSpeedKmh(double value)
{
    if (qFuzzyCompare(m_speedKmh, value))
        return;
    m_speedKmh = value;
    emit speedKmhChanged();
}

void ClusterBackend::setPowerKwh(double value)
{
    if (qFuzzyCompare(m_powerKwh, value))
        return;
    m_powerKwh = value;
    emit powerKwhChanged();
}

void ClusterBackend::setRangeKm(int value)
{
    if (m_rangeKm == value)
        return;
    m_rangeKm = value;
    emit rangeKmChanged();
}

void ClusterBackend::setOdometerKm(int value)
{
    if (m_odometerKm == value)
        return;
    m_odometerKm = value;
    emit odometerKmChanged();
}

void ClusterBackend::setTripKm(double value)
{
    if (qFuzzyCompare(m_tripKm, value))
        return;
    m_tripKm = value;
    emit tripKmChanged();
}

void ClusterBackend::setAmbientTempC(int value)
{
    if (m_ambientTempC == value)
        return;
    m_ambientTempC = value;
    emit ambientTempCChanged();
}

void ClusterBackend::setGear(const QString &value)
{
    if (m_gear == value)
        return;
    m_gear = value;
    emit gearChanged();
}

void ClusterBackend::setSystemCheckProgress(int value)
{
    value = qBound(0, value, 100);
    if (m_systemCheckProgress == value)
        return;
    m_systemCheckProgress = value;
    emit systemCheckProgressChanged();
}

void ClusterBackend::setScreen(const QString &value)
{
    if (m_screen == value)
        return;
    m_screen = value;
    emit screenChanged();
}

void ClusterBackend::skipSystemCheck()
{
    m_checkTimer.stop();
    m_switchTimer.stop();
    setSystemCheckProgress(100);
    if (!m_systemReady) {
        m_systemReady = true;
        emit systemReadyChanged();
    }
    setGear(QStringLiteral("D"));
    setScreen(QStringLiteral("drive"));
}

void ClusterBackend::restartSystemCheck()
{
    m_checkTimer.stop();
    m_switchTimer.stop();
    if (m_systemReady) {
        m_systemReady = false;
        emit systemReadyChanged();
    }
    setSystemCheckProgress(0);
    setGear(QStringLiteral("P"));
    setScreen(QStringLiteral("check"));
    m_checkTimer.start();
}

void ClusterBackend::showDriveScreen()
{
    m_checkTimer.stop();
    m_switchTimer.stop();
    setSystemCheckProgress(100);
    if (!m_systemReady) {
        m_systemReady = true;
        emit systemReadyChanged();
    }
    setGear(QStringLiteral("D"));
    setScreen(QStringLiteral("drive"));
}
