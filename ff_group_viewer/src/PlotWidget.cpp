#include "PlotWidget.h"

#include <QApplication>
#include <QMatrix4x4>
#include <QMouseEvent>
#include <QPainter>
#include <QToolTip>
#include <QWheelEvent>

#include <algorithm>
#include <cmath>
#include <limits>

namespace {

const char *vertexShaderSource = R"GLSL(
#version 120
attribute vec2 aPosition;
attribute float aTruthGroup;
attribute float aPredictedGroup;

uniform mat4 uMvp;
uniform int uMode;
uniform float uSelectedGroup;
uniform float uOnlySelected;
uniform float uPointSize;

varying float vGroup;
varying float vState;
varying float vAlpha;

void main()
{
    float groupId = (uMode == 0) ? aTruthGroup : aPredictedGroup;
    vGroup = groupId;

    if (uSelectedGroup < -0.5) {
        vState = 0.0;
        vAlpha = (groupId < -0.5) ? 0.32 : 0.92;
        gl_PointSize = uPointSize;
    } else if (abs(groupId - uSelectedGroup) < 0.25) {
        vState = 1.0;
        vAlpha = 1.0;
        gl_PointSize = uPointSize * 1.75;
    } else if (uOnlySelected > 0.5) {
        vState = 3.0;
        vAlpha = 0.0;
        gl_PointSize = 1.0;
    } else {
        vState = 2.0;
        vAlpha = 0.15;
        gl_PointSize = max(1.0, uPointSize * 0.65);
    }

    gl_Position = uMvp * vec4(aPosition, 0.0, 1.0);
}
)GLSL";

const char *fragmentShaderSource = R"GLSL(
#version 120
uniform sampler2D uPalette;
uniform float uPaletteWidth;
uniform float uPaletteHeight;

varying float vGroup;
varying float vState;
varying float vAlpha;

vec4 groupColor(float groupId)
{
    if (groupId < -0.5) {
        return vec4(0.42, 0.42, 0.42, 1.0);
    }

    float integerId = floor(groupId + 0.5);
    float x = mod(integerId, uPaletteWidth);
    float y = floor(integerId / uPaletteWidth);
    vec2 uv = vec2(
        (x + 0.5) / uPaletteWidth,
        (y + 0.5) / uPaletteHeight
    );
    return texture2D(uPalette, uv);
}

void main()
{
    if (vState > 2.5 || vAlpha <= 0.001) {
        discard;
    }

    vec4 color;
    if (vState > 1.5) {
        color = vec4(0.58, 0.58, 0.58, 1.0);
    } else {
        color = groupColor(vGroup);
    }

    gl_FragColor = vec4(color.rgb, color.a * vAlpha);
}
)GLSL";

} // namespace

PlotWidget::PlotWidget(QWidget *parent)
    : QOpenGLWidget(parent),
      positionBuffer_(QOpenGLBuffer::VertexBuffer),
      truthGroupBuffer_(QOpenGLBuffer::VertexBuffer),
      predictedGroupBuffer_(QOpenGLBuffer::VertexBuffer)
{
    setMinimumSize(640, 480);
    setMouseTracking(true);
    setFocusPolicy(Qt::StrongFocus);
}

PlotWidget::~PlotWidget()
{
    if (context()) {
        makeCurrent();
        destroyPaletteTexture();
        positionBuffer_.destroy();
        truthGroupBuffer_.destroy();
        predictedGroupBuffer_.destroy();
        doneCurrent();
    }
}

void PlotWidget::setData(const std::shared_ptr<CoordinateData> &data)
{
    data_ = data;
    selectedGroup_ = -1;
    hoveredPoint_ = -1;

    if (glReady_) {
        makeCurrent();
        uploadAllBuffers();
        uploadActivePalette();
        doneCurrent();
    }

    fitToData();
    update();
}

void PlotWidget::updatePredictedGroups()
{
    if (glReady_) {
        makeCurrent();
        uploadPredictedBuffer();
        if (mode_ == GroupMode::Predicted) {
            uploadActivePalette();
        }
        doneCurrent();
    }
    update();
}

void PlotWidget::setGroupMode(GroupMode mode)
{
    if (mode_ == mode) {
        return;
    }

    mode_ = mode;
    hoveredPoint_ = -1;

    if (glReady_) {
        makeCurrent();
        uploadActivePalette();
        doneCurrent();
    }
    update();
}

void PlotWidget::setSelectedGroup(int groupIndex)
{
    selectedGroup_ = groupIndex;
    hoveredPoint_ = -1;
    update();
}

void PlotWidget::setOnlySelected(bool enabled)
{
    onlySelected_ = enabled;
    hoveredPoint_ = -1;
    update();
}

void PlotWidget::setPointSize(float size)
{
    pointSize_ = std::max(1.0f, size);
    update();
}

void PlotWidget::fitToData()
{
    if (!data_ || data_->positions.isEmpty()) {
        viewCenterX_ = 0.0;
        viewCenterY_ = 0.0;
        viewHalfHeight_ = 1.0;
        update();
        return;
    }

    const double aspect = width() > 0 && height() > 0
        ? double(width()) / double(height())
        : 1.0;

    const QRectF bounds = data_->bounds;
    viewCenterX_ = bounds.center().x();
    viewCenterY_ = bounds.center().y();

    const double requiredHalfHeight = std::max(
        bounds.height() * 0.5,
        bounds.width() * 0.5 / std::max(0.01, aspect));

    viewHalfHeight_ = std::max(1e-6, requiredHalfHeight * 1.08);
    update();
}

void PlotWidget::initializeGL()
{
    initializeOpenGLFunctions();

    glDisable(GL_DEPTH_TEST);
    glEnable(GL_BLEND);
    glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    // GL_VERTEX_PROGRAM_POINT_SIZE, available in OpenGL 2.x and later.
    glEnable(0x8642);

    shader_.addShaderFromSourceCode(QOpenGLShader::Vertex, vertexShaderSource);
    shader_.addShaderFromSourceCode(QOpenGLShader::Fragment, fragmentShaderSource);
    shader_.bindAttributeLocation("aPosition", 0);
    shader_.bindAttributeLocation("aTruthGroup", 1);
    shader_.bindAttributeLocation("aPredictedGroup", 2);
    shader_.link();

    positionBuffer_.create();
    truthGroupBuffer_.create();
    predictedGroupBuffer_.create();

    glReady_ = true;
    uploadAllBuffers();
    uploadActivePalette();
}

void PlotWidget::resizeGL(int, int)
{
    update();
}

void PlotWidget::paintGL()
{
    glClearColor(0.975f, 0.975f, 0.98f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);

    if (data_ && !data_->positions.isEmpty() && shader_.isLinked()) {
        const QRectF world = visibleWorldRect();
        QMatrix4x4 mvp;
        mvp.ortho(
            float(world.left()),
            float(world.right()),
            float(world.top()),
            float(world.bottom()),
            -1.0f,
            1.0f);

        shader_.bind();
        shader_.setUniformValue("uMvp", mvp);
        shader_.setUniformValue("uMode", int(mode_));
        shader_.setUniformValue("uSelectedGroup", float(selectedGroup_));
        shader_.setUniformValue("uOnlySelected", onlySelected_ ? 1.0f : 0.0f);
        shader_.setUniformValue(
            "uPointSize",
            pointSize_ * float(devicePixelRatioF()));
        shader_.setUniformValue("uPalette", 0);
        shader_.setUniformValue("uPaletteWidth", float(paletteWidth_));
        shader_.setUniformValue("uPaletteHeight", float(paletteHeight_));

        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, paletteTexture_);

        positionBuffer_.bind();
        shader_.enableAttributeArray(0);
        shader_.setAttributeBuffer(0, GL_FLOAT, 0, 2, sizeof(QVector2D));

        truthGroupBuffer_.bind();
        shader_.enableAttributeArray(1);
        shader_.setAttributeBuffer(1, GL_FLOAT, 0, 1, sizeof(float));

        predictedGroupBuffer_.bind();
        shader_.enableAttributeArray(2);
        shader_.setAttributeBuffer(2, GL_FLOAT, 0, 1, sizeof(float));

        glDrawArrays(GL_POINTS, 0, data_->positions.size());

        shader_.disableAttributeArray(0);
        shader_.disableAttributeArray(1);
        shader_.disableAttributeArray(2);
        predictedGroupBuffer_.release();
        shader_.release();
        glBindTexture(GL_TEXTURE_2D, 0);
    }

    QPainter painter(this);
    painter.setRenderHint(QPainter::TextAntialiasing, true);
    painter.setPen(QColor(75, 75, 80));
    painter.drawRect(rect().adjusted(0, 0, -1, -1));

    if (!data_ || data_->positions.isEmpty()) {
        painter.setPen(QColor(90, 90, 95));
        painter.drawText(
            rect(),
            Qt::AlignCenter,
            QStringLiteral("Select a coordinate CSV file to begin."));
    } else {
        const QString modeName = mode_ == GroupMode::GroundTruth
            ? QStringLiteral("Ground truth")
            : QStringLiteral("DANA prediction");
        const QString overlay = QStringLiteral(
            "%1  |  %2 points  |  %3\n"
            "Mouse wheel: zoom   Left drag: pan   F: fit")
            .arg(data_->designName)
            .arg(data_->positions.size())
            .arg(modeName);

        const QRect textRect = rect().adjusted(10, 8, -10, -8);
        painter.setPen(QColor(45, 45, 50, 210));
        painter.drawText(textRect, Qt::AlignLeft | Qt::AlignTop, overlay);
    }
}

void PlotWidget::mousePressEvent(QMouseEvent *event)
{
    if (event->button() == Qt::LeftButton) {
        panning_ = true;
        lastMousePosition_ = event->pos();
        setCursor(Qt::ClosedHandCursor);
        event->accept();
        return;
    }
    QOpenGLWidget::mousePressEvent(event);
}

void PlotWidget::mouseMoveEvent(QMouseEvent *event)
{
    if (panning_) {
        const QPoint delta = event->pos() - lastMousePosition_;
        lastMousePosition_ = event->pos();

        const QRectF world = visibleWorldRect();
        viewCenterX_ -= double(delta.x()) / std::max(1, width()) * world.width();
        viewCenterY_ += double(delta.y()) / std::max(1, height()) * world.height();
        update();
        event->accept();
        return;
    }

    updateHover(event->localPos());
    QOpenGLWidget::mouseMoveEvent(event);
}

void PlotWidget::mouseReleaseEvent(QMouseEvent *event)
{
    if (event->button() == Qt::LeftButton && panning_) {
        panning_ = false;
        unsetCursor();
        event->accept();
        return;
    }
    QOpenGLWidget::mouseReleaseEvent(event);
}

void PlotWidget::wheelEvent(QWheelEvent *event)
{
    if (!data_) {
        event->ignore();
        return;
    }

#if QT_VERSION >= QT_VERSION_CHECK(6, 0, 0)
    const QPointF mousePosition = event->position();
#else
    const QPointF mousePosition = event->posF();
#endif

    const QPointF worldBefore = screenToWorld(mousePosition);
    const double steps = double(event->angleDelta().y()) / 120.0;
    const double factor = std::pow(0.82, steps);
    viewHalfHeight_ = std::max(1e-12, viewHalfHeight_ * factor);
    const QPointF worldAfter = screenToWorld(mousePosition);

    viewCenterX_ += worldBefore.x() - worldAfter.x();
    viewCenterY_ += worldBefore.y() - worldAfter.y();

    update();
    event->accept();
}

void PlotWidget::leaveEvent(QEvent *event)
{
    hoveredPoint_ = -1;
    QToolTip::hideText();
    QOpenGLWidget::leaveEvent(event);
}

void PlotWidget::uploadAllBuffers()
{
    if (!glReady_ || !data_) {
        return;
    }

    positionBuffer_.bind();
    positionBuffer_.setUsagePattern(QOpenGLBuffer::StaticDraw);
    positionBuffer_.allocate(
        data_->positions.constData(),
        data_->positions.size() * int(sizeof(QVector2D)));
    positionBuffer_.release();

    truthGroupBuffer_.bind();
    truthGroupBuffer_.setUsagePattern(QOpenGLBuffer::StaticDraw);
    truthGroupBuffer_.allocate(
        data_->truthGroupIds.constData(),
        data_->truthGroupIds.size() * int(sizeof(float)));
    truthGroupBuffer_.release();

    uploadPredictedBuffer();
}

void PlotWidget::uploadPredictedBuffer()
{
    if (!glReady_ || !data_) {
        return;
    }

    predictedGroupBuffer_.bind();
    predictedGroupBuffer_.setUsagePattern(QOpenGLBuffer::DynamicDraw);
    predictedGroupBuffer_.allocate(
        data_->predictedGroupIds.constData(),
        data_->predictedGroupIds.size() * int(sizeof(float)));
    predictedGroupBuffer_.release();
}

void PlotWidget::uploadActivePalette()
{
    if (!glReady_) {
        return;
    }

    const QVector<GroupInfo> *groups = nullptr;
    if (data_) {
        groups = mode_ == GroupMode::GroundTruth
            ? &data_->truthGroups
            : &data_->predictedGroups;
    }

    const int colorCount = groups ? groups->size() : 0;
    const int maximumWidth = 1024;
    paletteWidth_ = std::max(1, std::min(maximumWidth, colorCount));
    paletteHeight_ = std::max(1, (colorCount + paletteWidth_ - 1) / paletteWidth_);

    QByteArray pixels;
    pixels.resize(paletteWidth_ * paletteHeight_ * 4);
    pixels.fill(char(0));

    for (int i = 0; i < colorCount; ++i) {
        const QColor color = groups->at(i).color;
        const int offset = i * 4;
        pixels[offset + 0] = char(color.red());
        pixels[offset + 1] = char(color.green());
        pixels[offset + 2] = char(color.blue());
        pixels[offset + 3] = char(255);
    }

    if (colorCount == 0) {
        pixels[0] = char(105);
        pixels[1] = char(105);
        pixels[2] = char(105);
        pixels[3] = char(255);
    }

    if (!paletteTexture_) {
        glGenTextures(1, &paletteTexture_);
    }

    glBindTexture(GL_TEXTURE_2D, paletteTexture_);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glTexImage2D(
        GL_TEXTURE_2D,
        0,
        GL_RGBA,
        paletteWidth_,
        paletteHeight_,
        0,
        GL_RGBA,
        GL_UNSIGNED_BYTE,
        pixels.constData());
    glBindTexture(GL_TEXTURE_2D, 0);
}

void PlotWidget::destroyPaletteTexture()
{
    if (paletteTexture_) {
        glDeleteTextures(1, &paletteTexture_);
        paletteTexture_ = 0;
    }
}

QRectF PlotWidget::visibleWorldRect() const
{
    const double aspect = width() > 0 && height() > 0
        ? double(width()) / double(height())
        : 1.0;
    const double halfWidth = viewHalfHeight_ * aspect;

    // QRectF's top is the numerically smaller Y value. The OpenGL call uses
    // top() as the bottom plane and bottom() as the top plane, preserving the
    // conventional upward-positive Cartesian Y axis.
    return QRectF(
        viewCenterX_ - halfWidth,
        viewCenterY_ - viewHalfHeight_,
        2.0 * halfWidth,
        2.0 * viewHalfHeight_);
}

QPointF PlotWidget::screenToWorld(const QPointF &screenPoint) const
{
    const QRectF world = visibleWorldRect();
    const double xFraction = screenPoint.x() / std::max(1, width());
    const double yFraction = screenPoint.y() / std::max(1, height());

    return QPointF(
        world.left() + xFraction * world.width(),
        world.bottom() - yFraction * world.height());
}

int PlotWidget::activeGroupAt(int pointIndex) const
{
    if (!data_ || pointIndex < 0 || pointIndex >= data_->positions.size()) {
        return -1;
    }

    const float value = mode_ == GroupMode::GroundTruth
        ? data_->truthGroupIds.at(pointIndex)
        : data_->predictedGroupIds.at(pointIndex);
    return value < -0.5f ? -1 : int(std::floor(value + 0.5f));
}

int PlotWidget::nearestVisiblePoint(const QPointF &screenPoint) const
{
    if (!data_ || data_->positions.isEmpty()) {
        return -1;
    }

    const QPointF worldPoint = screenToWorld(screenPoint);
    const QRectF world = visibleWorldRect();
    const double radius = 11.0 * world.width() / std::max(1, width());
    const double radiusSquared = radius * radius;

    const qint32 centerX = qint32(std::floor(
        (worldPoint.x() - data_->spatialOriginX) / data_->spatialCellSize));
    const qint32 centerY = qint32(std::floor(
        (worldPoint.y() - data_->spatialOriginY) / data_->spatialCellSize));
    const int cellRadius = std::max(
        1,
        int(std::ceil(radius / data_->spatialCellSize)));

    int bestIndex = -1;
    double bestDistance = radiusSquared;

    for (int dx = -cellRadius; dx <= cellRadius; ++dx) {
        for (int dy = -cellRadius; dy <= cellRadius; ++dy) {
            const QVector<int> candidates = data_->spatialBuckets.value(
                spatialKey(centerX + dx, centerY + dy));

            for (int pointIndex : candidates) {
                if (onlySelected_ && selectedGroup_ >= 0
                    && activeGroupAt(pointIndex) != selectedGroup_) {
                    continue;
                }

                const QVector2D &point = data_->positions.at(pointIndex);
                const double xDifference = double(point.x()) - worldPoint.x();
                const double yDifference = double(point.y()) - worldPoint.y();
                const double distance =
                    xDifference * xDifference + yDifference * yDifference;

                if (distance < bestDistance) {
                    bestDistance = distance;
                    bestIndex = pointIndex;
                }
            }
        }
    }

    return bestIndex;
}

void PlotWidget::updateHover(const QPointF &screenPoint)
{
    const int pointIndex = nearestVisiblePoint(screenPoint);
    if (pointIndex == hoveredPoint_) {
        return;
    }

    hoveredPoint_ = pointIndex;
    if (pointIndex < 0) {
        QToolTip::hideText();
        return;
    }

    QToolTip::showText(
        mapToGlobal(screenPoint.toPoint() + QPoint(14, 14)),
        tooltipForPoint(pointIndex),
        this);
}

QString PlotWidget::tooltipForPoint(int pointIndex) const
{
    if (!data_ || pointIndex < 0 || pointIndex >= data_->positions.size()) {
        return QString();
    }

    const QVector2D &point = data_->positions.at(pointIndex);
    const int predictedId = data_->predictedGroupIds.at(pointIndex) < -0.5f
        ? -1
        : int(data_->predictedGroupIds.at(pointIndex) + 0.5f);

    QString predictedLabel = QStringLiteral("Unassigned");
    if (predictedId >= 0 && predictedId < data_->predictedGroups.size()) {
        predictedLabel = data_->predictedGroups.at(predictedId).label;
    }

    QString cellLine;
    if (pointIndex < data_->cellTypes.size()
        && !data_->cellTypes.at(pointIndex).isEmpty()) {
        cellLine = QStringLiteral("<br>Cell: %1")
            .arg(data_->cellTypes.at(pointIndex).toHtmlEscaped());
    }

    return QStringLiteral(
        "<b>%1</b>"
        "<br>Ground truth: %2"
        "<br>Predicted: %3"
        "%4"
        "<br>X: %5"
        "<br>Y: %6")
        .arg(data_->instanceNames.at(pointIndex).toHtmlEscaped())
        .arg(data_->truthLabelsForPoints.at(pointIndex).toHtmlEscaped())
        .arg(predictedLabel.toHtmlEscaped())
        .arg(cellLine)
        .arg(point.x(), 0, 'g', 10)
        .arg(point.y(), 0, 'g', 10);
}
