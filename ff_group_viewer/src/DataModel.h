#pragma once

#include <QColor>
#include <QHash>
#include <QRectF>
#include <QString>
#include <QStringList>
#include <QVector>
#include <QVector2D>

#include <limits>

struct GroupInfo {
    QString label;
    int sourceId = -1;
    int declaredSize = -1;
    QColor color;
    QVector<int> pointIndices;
};

struct CoordinateData {
    QString filePath;
    QString designName;

    QVector<QVector2D> positions;
    QStringList instanceNames;
    QStringList cellTypes;
    QStringList truthLabelsForPoints;

    // Stored as floats because they are sent directly to the GPU as vertex
    // attributes. Integer group IDs remain exact for the expected data sizes.
    QVector<float> truthGroupIds;
    QVector<float> predictedGroupIds;

    QVector<GroupInfo> truthGroups;
    QVector<GroupInfo> predictedGroups;

    QHash<QString, int> exactInstanceToIndex;
    QHash<QString, QVector<int>> normalizedInstanceToIndices;

    QRectF bounds;

    int ignoredCellCount = 0;
    int invalidRowCount = 0;
    int duplicateInstanceCount = 0;

    // Spatial hash used only for hover hit-testing. Rendering itself remains a
    // single GPU draw call.
    double spatialCellSize = 1.0;
    double spatialOriginX = 0.0;
    double spatialOriginY = 0.0;
    QHash<quint64, QVector<int>> spatialBuckets;
};

struct DanaRawGroup {
    int id = -1;
    int declaredSize = -1;
    QStringList members;
};

struct DanaData {
    QString filePath;
    QVector<DanaRawGroup> groups;
    int malformedMemberLines = 0;
    int sizeMismatchCount = 0;
};

struct DanaMatchStats {
    int matchedPoints = 0;
    int unmatchedMembers = 0;
    int unassignedPoints = 0;
    int duplicateMemberships = 0;
    int emptyGroups = 0;
};

inline quint64 spatialKey(qint32 x, qint32 y)
{
    return (quint64(quint32(x)) << 32) | quint64(quint32(y));
}
