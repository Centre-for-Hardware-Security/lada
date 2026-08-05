#pragma once

#include "DataModel.h"

#include <QOpenGLBuffer>
#include <QOpenGLFunctions>
#include <QOpenGLShaderProgram>
#include <QOpenGLWidget>
#include <QPoint>

#include <memory>

class PlotWidget : public QOpenGLWidget, protected QOpenGLFunctions
{
    Q_OBJECT

public:
    enum class GroupMode {
        GroundTruth = 0,
        Predicted = 1
    };

    explicit PlotWidget(QWidget *parent = nullptr);
    ~PlotWidget() override;

    void setData(const std::shared_ptr<CoordinateData> &data);
    void updatePredictedGroups();

    void setGroupMode(GroupMode mode);
    GroupMode groupMode() const { return mode_; }

    void setSelectedGroup(int groupIndex);
    int selectedGroup() const { return selectedGroup_; }

    void setOnlySelected(bool enabled);
    void setPointSize(float size);
    void fitToData();

protected:
    void initializeGL() override;
    void resizeGL(int width, int height) override;
    void paintGL() override;

    void mousePressEvent(QMouseEvent *event) override;
    void mouseMoveEvent(QMouseEvent *event) override;
    void mouseReleaseEvent(QMouseEvent *event) override;
    void wheelEvent(QWheelEvent *event) override;
    void leaveEvent(QEvent *event) override;

private:
    void uploadAllBuffers();
    void uploadPredictedBuffer();
    void uploadActivePalette();
    void destroyPaletteTexture();

    QRectF visibleWorldRect() const;
    QPointF screenToWorld(const QPointF &screenPoint) const;
    int activeGroupAt(int pointIndex) const;
    int nearestVisiblePoint(const QPointF &screenPoint) const;
    void updateHover(const QPointF &screenPoint);
    QString tooltipForPoint(int pointIndex) const;

    std::shared_ptr<CoordinateData> data_;

    QOpenGLShaderProgram shader_;
    QOpenGLBuffer positionBuffer_;
    QOpenGLBuffer truthGroupBuffer_;
    QOpenGLBuffer predictedGroupBuffer_;

    GLuint paletteTexture_ = 0;
    int paletteWidth_ = 1;
    int paletteHeight_ = 1;

    bool glReady_ = false;
    GroupMode mode_ = GroupMode::GroundTruth;
    int selectedGroup_ = -1;
    bool onlySelected_ = false;
    float pointSize_ = 6.0f;

    double viewCenterX_ = 0.0;
    double viewCenterY_ = 0.0;
    double viewHalfHeight_ = 1.0;

    bool panning_ = false;
    QPoint lastMousePosition_;
    int hoveredPoint_ = -1;
};
