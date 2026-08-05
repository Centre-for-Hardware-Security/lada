#pragma once

#include "DataModel.h"
#include "PlotWidget.h"

#include <QMainWindow>

#include <memory>

class QCheckBox;
class QComboBox;
class QLabel;
class QLineEdit;
class QListWidget;
class QPushButton;
class QRadioButton;
class QSlider;

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    explicit MainWindow(
        const QString &initialCoordinateFolder,
        const QString &initialGroupsFolder,
        QWidget *parent = nullptr);

private slots:
    void browseCoordinateFolder();
    void browseGroupsFolder();
    void refreshCoordinateFiles();
    void refreshGroupFiles();
    void coordinateItemChanged();
    void groupItemChanged();
    void clearPrediction();

    void modeChanged();
    void highlightFromCombo();
    void nextGroup();
    void previousGroup();
    void showAllGroups();
    void onlySelectedChanged(bool checked);
    void pointSizeChanged(int value);

private:
    void buildUi();
    void installShortcuts();

    void setCoordinateFolder(const QString &folder);
    void setGroupsFolder(const QString &folder);
    void populateFileList(
        QListWidget *list,
        const QString &folder,
        const QStringList &filters,
        const QString &preferredPath = QString());

    void loadCoordinateFile(const QString &path);
    void loadGroupsFile(const QString &path);
    void applyCurrentPrediction();

    const QVector<GroupInfo> &activeGroups() const;
    int &activeSelectionReference();
    int activeSelection() const;
    void setActiveSelection(int groupIndex);
    void rebuildGroupCombo();
    void updateStatus();
    bool textEntryHasFocus() const;

    PlotWidget *plot_ = nullptr;

    QLineEdit *coordinateFolderEdit_ = nullptr;
    QListWidget *coordinateList_ = nullptr;
    QLineEdit *groupsFolderEdit_ = nullptr;
    QListWidget *groupsList_ = nullptr;
    QPushButton *clearPredictionButton_ = nullptr;

    QRadioButton *groundTruthRadio_ = nullptr;
    QRadioButton *predictedRadio_ = nullptr;
    QComboBox *groupCombo_ = nullptr;
    QCheckBox *onlySelectedCheck_ = nullptr;
    QSlider *pointSizeSlider_ = nullptr;
    QLabel *groupSummaryLabel_ = nullptr;

    std::shared_ptr<CoordinateData> coordinates_;
    std::shared_ptr<DanaData> dana_;
    DanaMatchStats danaStats_;

    int selectedTruthGroup_ = -1;
    int selectedPredictedGroup_ = -1;
};
