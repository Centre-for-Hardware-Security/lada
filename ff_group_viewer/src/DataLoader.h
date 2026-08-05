#pragma once

#include "DataModel.h"

#include <memory>

namespace DataLoader {

std::shared_ptr<CoordinateData> loadCoordinateCsv(
    const QString &path,
    QString *errorMessage);

std::shared_ptr<DanaData> loadDanaGroups(
    const QString &path,
    QString *errorMessage);

DanaMatchStats applyDanaGroups(
    CoordinateData &coordinates,
    const DanaData &dana);

QString canonicalInstanceName(const QString &name);
QString baseRegisterName(const QString &instanceName);
QColor deterministicGroupColor(int index, int seedOffset = 0);

} // namespace DataLoader
