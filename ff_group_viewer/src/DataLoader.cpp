#include "DataLoader.h"

#include <QByteArray>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QRegularExpression>
#include <QSet>

#include <algorithm>
#include <cmath>
#include <limits>

namespace {

struct CsvRow {
    QString instanceName;
    QString cellType;
    QString truthLabel;
    float x = 0.0f;
    float y = 0.0f;
};

QVector<QByteArray> parseCsvRow(QByteArray line)
{
    while (!line.isEmpty() && (line.endsWith('\n') || line.endsWith('\r'))) {
        line.chop(1);
    }

    QVector<QByteArray> fields;
    QByteArray field;
    field.reserve(line.size());
    bool inQuotes = false;

    for (int i = 0; i < line.size(); ++i) {
        const char ch = line.at(i);

        if (ch == '"') {
            if (inQuotes && i + 1 < line.size() && line.at(i + 1) == '"') {
                field.append('"');
                ++i;
            } else {
                inQuotes = !inQuotes;
            }
        } else if (ch == ',' && !inQuotes) {
            fields.push_back(field);
            field.clear();
        } else {
            field.append(ch);
        }
    }

    fields.push_back(field);
    return fields;
}

bool isIgnoredCellType(const QString &cellType)
{
    const QString upper = cellType.trimmed().toUpper();
    return upper.startsWith(QStringLiteral("DHL"))
        || upper.startsWith(QStringLiteral("DLL"))
        || upper.startsWith(QStringLiteral("ICG"));
}

void buildSpatialHash(CoordinateData &data)
{
    data.spatialBuckets.clear();

    if (data.positions.isEmpty()) {
        return;
    }

    const double width = std::max(1.0, data.bounds.width());
    const double height = std::max(1.0, data.bounds.height());
    const double area = width * height;
    const double spacingEstimate = std::sqrt(area / std::max(1, data.positions.size()));
    const double span = std::max(width, height);

    data.spatialCellSize = std::max(span / 512.0, spacingEstimate * 2.5);
    if (!std::isfinite(data.spatialCellSize) || data.spatialCellSize <= 0.0) {
        data.spatialCellSize = 1.0;
    }

    data.spatialOriginX = data.bounds.left();
    data.spatialOriginY = data.bounds.top();
    data.spatialBuckets.reserve(data.positions.size() / 4 + 1);

    for (int i = 0; i < data.positions.size(); ++i) {
        const QVector2D &point = data.positions.at(i);
        const qint32 gx = qint32(std::floor(
            (double(point.x()) - data.spatialOriginX) / data.spatialCellSize));
        const qint32 gy = qint32(std::floor(
            (double(point.y()) - data.spatialOriginY) / data.spatialCellSize));
        data.spatialBuckets[spatialKey(gx, gy)].push_back(i);
    }
}

} // namespace

namespace DataLoader {

QString canonicalInstanceName(const QString &name)
{
    QString result = name.trimmed();

    // Verilog escaped identifiers can be written with a leading backslash and
    // terminating whitespace. CSV exporters and HAL/DANA do not always retain
    // those characters in the same way, so use this only as a fallback key.
    if (result.startsWith(QLatin1Char('\\'))) {
        result.remove(0, 1);
    }

    result.replace(QStringLiteral("\\["), QStringLiteral("["));
    result.replace(QStringLiteral("\\]"), QStringLiteral("]"));
    result.replace(QStringLiteral("\\/"), QStringLiteral("/"));
    result.replace(QStringLiteral("\\."), QStringLiteral("."));

    // Whitespace is not semantically part of ordinary instance names. Removing
    // it also normalizes spacing around escaped identifiers in text reports.
    result.remove(QRegularExpression(QStringLiteral("\\s+")));
    return result;
}

QString baseRegisterName(const QString &instanceName)
{
    QString result = instanceName.trimmed();

    // Remove only trailing numeric array dimensions:
    // reg[3]       -> reg
    // reg[3][12]   -> reg
    // block[4]/reg[7] -> block[4]/reg
    static const QRegularExpression trailingIndices(
        QStringLiteral(R"((?:\[\d+\])+$)")
    );

    result.remove(trailingIndices);
    return result;
}

QColor deterministicGroupColor(int index, int seedOffset)
{
    // Golden-ratio stepping avoids adjacent hues being visually similar and is
    // stable even when another file contains a different number of groups.
    constexpr double golden = 0.6180339887498948482;
    double hue = std::fmod((index + 1 + seedOffset * 17) * golden, 1.0);
    if (hue < 0.0) {
        hue += 1.0;
    }

    const double saturation = 0.68 + 0.10 * ((index + seedOffset) % 3) / 2.0;
    const double value = 0.82 + 0.12 * ((index + 2 * seedOffset) % 2);
    return QColor::fromHsvF(hue, saturation, std::min(0.96, value), 1.0);
}

std::shared_ptr<CoordinateData> loadCoordinateCsv(
    const QString &path,
    QString *errorMessage)
{
    if (errorMessage) {
        errorMessage->clear();
    }

    QFile file(path);
    if (!file.open(QIODevice::ReadOnly)) {
        if (errorMessage) {
            *errorMessage = QStringLiteral("Could not open CSV file: %1")
                .arg(file.errorString());
        }
        return nullptr;
    }

    if (file.atEnd()) {
        if (errorMessage) {
            *errorMessage = QStringLiteral("The CSV file is empty.");
        }
        return nullptr;
    }

    const QVector<QByteArray> headerFields = parseCsvRow(file.readLine());
    QHash<QString, int> columnIndex;
    for (int i = 0; i < headerFields.size(); ++i) {
        const QString header = QString::fromUtf8(headerFields.at(i))
            .trimmed()
            .toLower();
        columnIndex.insert(header, i);
    }

    const QStringList required = {
        QStringLiteral("instance_name"),
        QStringLiteral("x"),
        QStringLiteral("y")
    };

    QStringList missing;
    for (const QString &name : required) {
        if (!columnIndex.contains(name)) {
            missing.push_back(name);
        }
    }

    if (!missing.isEmpty()) {
        if (errorMessage) {
            *errorMessage = QStringLiteral("Missing required CSV column(s): %1")
                .arg(missing.join(QStringLiteral(", ")));
        }
        return nullptr;
    }

    const int instanceColumn = columnIndex.value(QStringLiteral("instance_name"));
    const int xColumn = columnIndex.value(QStringLiteral("x"));
    const int yColumn = columnIndex.value(QStringLiteral("y"));
    const int cellTypeColumn = columnIndex.value(QStringLiteral("cell_type"), -1);
    const int maxRequiredColumn = std::max(instanceColumn, std::max(xColumn, yColumn));

    QVector<CsvRow> rows;
    rows.reserve(65536);
    QSet<QString> truthLabelSet;

    int ignoredCount = 0;
    int invalidCount = 0;

    double minX = std::numeric_limits<double>::infinity();
    double maxX = -std::numeric_limits<double>::infinity();
    double minY = std::numeric_limits<double>::infinity();
    double maxY = -std::numeric_limits<double>::infinity();

    while (!file.atEnd()) {
        const QByteArray rawLine = file.readLine();
        if (rawLine.trimmed().isEmpty()) {
            continue;
        }

        const QVector<QByteArray> fields = parseCsvRow(rawLine);
        if (fields.size() <= maxRequiredColumn) {
            ++invalidCount;
            continue;
        }

        const QString instance = QString::fromUtf8(fields.at(instanceColumn)).trimmed();
        if (instance.isEmpty()) {
            ++invalidCount;
            continue;
        }

        bool xOk = false;
        bool yOk = false;
        const double x = fields.at(xColumn).trimmed().toDouble(&xOk);
        const double y = fields.at(yColumn).trimmed().toDouble(&yOk);
        if (!xOk || !yOk || !std::isfinite(x) || !std::isfinite(y)) {
            ++invalidCount;
            continue;
        }

        QString cellType;
        if (cellTypeColumn >= 0 && cellTypeColumn < fields.size()) {
            cellType = QString::fromUtf8(fields.at(cellTypeColumn)).trimmed();
            if (isIgnoredCellType(cellType)) {
                ++ignoredCount;
                continue;
            }
        }

        CsvRow row;
        row.instanceName = instance;
        row.cellType = cellType;
        row.truthLabel = baseRegisterName(instance);
        row.x = float(x);
        row.y = float(y);
        rows.push_back(row);
        truthLabelSet.insert(row.truthLabel);

        minX = std::min(minX, x);
        maxX = std::max(maxX, x);
        minY = std::min(minY, y);
        maxY = std::max(maxY, y);
    }

    if (rows.isEmpty()) {
        if (errorMessage) {
            *errorMessage = QStringLiteral(
                "No plottable rows remained after validation and cell filtering.");
        }
        return nullptr;
    }

    QStringList truthLabels = truthLabelSet.values();
    std::sort(truthLabels.begin(), truthLabels.end(),
              [](const QString &a, const QString &b) {
                  return QString::localeAwareCompare(a, b) < 0;
              });

    QHash<QString, int> truthLabelToId;
    truthLabelToId.reserve(truthLabels.size());

    std::shared_ptr<CoordinateData> data = std::make_shared<CoordinateData>();
    data->filePath = QFileInfo(path).absoluteFilePath();
    data->designName = QFileInfo(path).completeBaseName();
    data->ignoredCellCount = ignoredCount;
    data->invalidRowCount = invalidCount;

    data->truthGroups.resize(truthLabels.size());
    for (int i = 0; i < truthLabels.size(); ++i) {
        truthLabelToId.insert(truthLabels.at(i), i);
        data->truthGroups[i].label = truthLabels.at(i);
        data->truthGroups[i].sourceId = i;
        data->truthGroups[i].color = deterministicGroupColor(i, 0);
    }

    data->positions.reserve(rows.size());
    data->instanceNames.reserve(rows.size());
    data->cellTypes.reserve(rows.size());
    data->truthLabelsForPoints.reserve(rows.size());
    data->truthGroupIds.reserve(rows.size());
    data->predictedGroupIds.fill(-1.0f, rows.size());
    data->exactInstanceToIndex.reserve(rows.size());
    data->normalizedInstanceToIndices.reserve(rows.size());

    for (int i = 0; i < rows.size(); ++i) {
        const CsvRow &row = rows.at(i);
        const int groupId = truthLabelToId.value(row.truthLabel);

        data->positions.push_back(QVector2D(row.x, row.y));
        data->instanceNames.push_back(row.instanceName);
        data->cellTypes.push_back(row.cellType);
        data->truthLabelsForPoints.push_back(row.truthLabel);
        data->truthGroupIds.push_back(float(groupId));
        data->truthGroups[groupId].pointIndices.push_back(i);

        if (data->exactInstanceToIndex.contains(row.instanceName)) {
            ++data->duplicateInstanceCount;
        } else {
            data->exactInstanceToIndex.insert(row.instanceName, i);
        }

        const QString canonical = canonicalInstanceName(row.instanceName);
        data->normalizedInstanceToIndices[canonical].push_back(i);
    }

    double width = maxX - minX;
    double height = maxY - minY;
    if (width <= 0.0) {
        minX -= 0.5;
        maxX += 0.5;
    }
    if (height <= 0.0) {
        minY -= 0.5;
        maxY += 0.5;
    }

    data->bounds = QRectF(QPointF(minX, minY), QPointF(maxX, maxY)).normalized();
    buildSpatialHash(*data);
    return data;
}

std::shared_ptr<DanaData> loadDanaGroups(
    const QString &path,
    QString *errorMessage)
{
    if (errorMessage) {
        errorMessage->clear();
    }

    QFile file(path);
    if (!file.open(QIODevice::ReadOnly)) {
        if (errorMessage) {
            *errorMessage = QStringLiteral("Could not open DANA output: %1")
                .arg(file.errorString());
        }
        return nullptr;
    }

    const QRegularExpression headerExpression(
        QStringLiteral("^\\s*ID\\s*:\\s*(-?\\d+)\\s*,\\s*Size\\s*:\\s*(\\d+)"),
        QRegularExpression::CaseInsensitiveOption);
    const QRegularExpression memberExpression(
        QStringLiteral("^\\s*(.*?)\\s*,\\s*type\\s*:.*?,\\s*id\\s*:"),
        QRegularExpression::CaseInsensitiveOption);

    std::shared_ptr<DanaData> data = std::make_shared<DanaData>();
    data->filePath = QFileInfo(path).absoluteFilePath();

    DanaRawGroup *currentGroup = nullptr;

    while (!file.atEnd()) {
        const QString line = QString::fromUtf8(file.readLine());
        const QRegularExpressionMatch headerMatch = headerExpression.match(line);

        if (headerMatch.hasMatch()) {
            DanaRawGroup group;
            group.id = headerMatch.captured(1).toInt();
            group.declaredSize = headerMatch.captured(2).toInt();
            data->groups.push_back(group);
            currentGroup = &data->groups.last();
            continue;
        }

        if (!currentGroup) {
            continue;
        }

        const QRegularExpressionMatch memberMatch = memberExpression.match(line);
        if (memberMatch.hasMatch()) {
            const QString instanceName = memberMatch.captured(1).trimmed();
            if (!instanceName.isEmpty()) {
                currentGroup->members.push_back(instanceName);
            } else {
                ++data->malformedMemberLines;
            }
        }
    }

    if (data->groups.isEmpty()) {
        if (errorMessage) {
            *errorMessage = QStringLiteral(
                "No DANA groups were found. Expected lines beginning with 'ID:'.");
        }
        return nullptr;
    }

    for (const DanaRawGroup &group : data->groups) {
        if (group.declaredSize >= 0 && group.declaredSize != group.members.size()) {
            ++data->sizeMismatchCount;
        }
    }

    return data;
}

DanaMatchStats applyDanaGroups(
    CoordinateData &coordinates,
    const DanaData &dana)
{
    DanaMatchStats stats;
    coordinates.predictedGroups.clear();
    coordinates.predictedGroupIds.fill(-1.0f, coordinates.positions.size());

    QVector<int> assignment(coordinates.positions.size(), -1);

    for (const DanaRawGroup &rawGroup : dana.groups) {
        GroupInfo matchedGroup;
        matchedGroup.sourceId = rawGroup.id;
        matchedGroup.declaredSize = rawGroup.declaredSize;

        for (const QString &memberName : rawGroup.members) {
            int pointIndex = coordinates.exactInstanceToIndex.value(memberName, -1);

            if (pointIndex < 0) {
                const QString canonical = canonicalInstanceName(memberName);
                const QVector<int> candidates =
                    coordinates.normalizedInstanceToIndices.value(canonical);
                if (candidates.size() == 1) {
                    pointIndex = candidates.first();
                }
            }

            if (pointIndex < 0) {
                ++stats.unmatchedMembers;
                continue;
            }

            if (assignment.at(pointIndex) >= 0) {
                ++stats.duplicateMemberships;
                continue;
            }

            assignment[pointIndex] = coordinates.predictedGroups.size();
            matchedGroup.pointIndices.push_back(pointIndex);
            ++stats.matchedPoints;
        }

        if (matchedGroup.pointIndices.isEmpty()) {
            ++stats.emptyGroups;
            continue;
        }

        const int newGroupId = coordinates.predictedGroups.size();
        matchedGroup.label = QStringLiteral("DANA ID %1").arg(rawGroup.id);
        matchedGroup.color = deterministicGroupColor(newGroupId, 11);

        for (int pointIndex : matchedGroup.pointIndices) {
            coordinates.predictedGroupIds[pointIndex] = float(newGroupId);
        }

        coordinates.predictedGroups.push_back(matchedGroup);
    }

    stats.unassignedPoints = coordinates.positions.size() - stats.matchedPoints;
    return stats;
}

} // namespace DataLoader
