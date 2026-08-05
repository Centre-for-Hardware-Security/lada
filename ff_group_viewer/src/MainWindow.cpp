#include "MainWindow.h"

#include "DataLoader.h"

#include <QApplication>
#include <QButtonGroup>
#include <QCheckBox>
#include <QComboBox>
#include <QDir>
#include <QFileDialog>
#include <QFileInfo>
#include <QEventLoop>
#include <QFormLayout>
#include <QGroupBox>
#include <QHBoxLayout>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QMessageBox>
#include <QPushButton>
#include <QRadioButton>
#include <QSettings>
#include <QShortcut>
#include <QSlider>
#include <QSplitter>
#include <QStatusBar>
#include <QVBoxLayout>
#include <QWidget>

#include <algorithm>
#include <functional>

namespace {

class OverrideCursorGuard
{
public:
    OverrideCursorGuard() { QApplication::setOverrideCursor(Qt::WaitCursor); }
    ~OverrideCursorGuard() { QApplication::restoreOverrideCursor(); }
};

QString absoluteExistingDirectory(const QString &path)
{
    const QFileInfo info(path);
    if (!info.exists() || !info.isDir()) {
        return QString();
    }
    return QDir(path).absolutePath();
}

} // namespace

MainWindow::MainWindow(
    const QString &initialCoordinateFolder,
    const QString &initialGroupsFolder,
    QWidget *parent)
    : QMainWindow(parent)
{
    buildUi();
    installShortcuts();

    QSettings settings;
    QString coordinateFolder = absoluteExistingDirectory(initialCoordinateFolder);
    QString groupsFolder = absoluteExistingDirectory(initialGroupsFolder);

    if (coordinateFolder.isEmpty()) {
        coordinateFolder = absoluteExistingDirectory(
            settings.value(QStringLiteral("coordinateFolder")).toString());
    }
    if (coordinateFolder.isEmpty()) {
        coordinateFolder = QDir::currentPath();
    }

    if (groupsFolder.isEmpty()) {
        groupsFolder = absoluteExistingDirectory(
            settings.value(QStringLiteral("groupsFolder")).toString());
    }
    if (groupsFolder.isEmpty()) {
        groupsFolder = coordinateFolder;
    }

    setCoordinateFolder(coordinateFolder);
    setGroupsFolder(groupsFolder);

    resize(1450, 900);
    setWindowTitle(QStringLiteral("FF Ground-Truth / DANA Group Viewer"));
    updateStatus();
}

void MainWindow::buildUi()
{
    QWidget *central = new QWidget(this);
    QHBoxLayout *centralLayout = new QHBoxLayout(central);
    centralLayout->setContentsMargins(0, 0, 0, 0);

    QSplitter *splitter = new QSplitter(Qt::Horizontal, central);
    centralLayout->addWidget(splitter);

    QWidget *sidebar = new QWidget(splitter);
    sidebar->setMinimumWidth(340);
    sidebar->setMaximumWidth(500);
    QVBoxLayout *sidebarLayout = new QVBoxLayout(sidebar);
    sidebarLayout->setContentsMargins(10, 10, 10, 10);
    sidebarLayout->setSpacing(9);

    QGroupBox *coordinateBox = new QGroupBox(
        QStringLiteral("1. Coordinate CSV files"), sidebar);
    QVBoxLayout *coordinateLayout = new QVBoxLayout(coordinateBox);
    QHBoxLayout *coordinateFolderLayout = new QHBoxLayout();
    coordinateFolderEdit_ = new QLineEdit(coordinateBox);
    QPushButton *coordinateBrowse = new QPushButton(QStringLiteral("..."), coordinateBox);
    coordinateBrowse->setFixedWidth(34);
    QPushButton *coordinateRefresh = new QPushButton(
        QStringLiteral("Refresh"), coordinateBox);
    coordinateFolderLayout->addWidget(coordinateFolderEdit_, 1);
    coordinateFolderLayout->addWidget(coordinateBrowse);
    coordinateFolderLayout->addWidget(coordinateRefresh);
    coordinateLayout->addLayout(coordinateFolderLayout);

    coordinateList_ = new QListWidget(coordinateBox);
    coordinateList_->setSelectionMode(QAbstractItemView::SingleSelection);
    coordinateList_->setAlternatingRowColors(true);
    coordinateList_->setMinimumHeight(160);
    coordinateLayout->addWidget(coordinateList_);
    sidebarLayout->addWidget(coordinateBox, 1);

    QGroupBox *groupsBox = new QGroupBox(
        QStringLiteral("2. DANA group-output files"), sidebar);
    QVBoxLayout *groupsLayout = new QVBoxLayout(groupsBox);
    QHBoxLayout *groupsFolderLayout = new QHBoxLayout();
    groupsFolderEdit_ = new QLineEdit(groupsBox);
    QPushButton *groupsBrowse = new QPushButton(QStringLiteral("..."), groupsBox);
    groupsBrowse->setFixedWidth(34);
    QPushButton *groupsRefresh = new QPushButton(QStringLiteral("Refresh"), groupsBox);
    groupsFolderLayout->addWidget(groupsFolderEdit_, 1);
    groupsFolderLayout->addWidget(groupsBrowse);
    groupsFolderLayout->addWidget(groupsRefresh);
    groupsLayout->addLayout(groupsFolderLayout);

    groupsList_ = new QListWidget(groupsBox);
    groupsList_->setSelectionMode(QAbstractItemView::SingleSelection);
    groupsList_->setAlternatingRowColors(true);
    groupsList_->setMinimumHeight(160);
    groupsLayout->addWidget(groupsList_);

    clearPredictionButton_ = new QPushButton(
        QStringLiteral("Clear selected prediction"), groupsBox);
    clearPredictionButton_->setEnabled(false);
    groupsLayout->addWidget(clearPredictionButton_);
    sidebarLayout->addWidget(groupsBox, 1);

    QGroupBox *controlsBox = new QGroupBox(
        QStringLiteral("3. Group display"), sidebar);
    QVBoxLayout *controlsLayout = new QVBoxLayout(controlsBox);

    QHBoxLayout *modeLayout = new QHBoxLayout();
    groundTruthRadio_ = new QRadioButton(QStringLiteral("Ground truth"), controlsBox);
    predictedRadio_ = new QRadioButton(QStringLiteral("DANA predicted"), controlsBox);
    groundTruthRadio_->setChecked(true);
    predictedRadio_->setEnabled(false);
    QButtonGroup *modeGroup = new QButtonGroup(controlsBox);
    modeGroup->addButton(groundTruthRadio_);
    modeGroup->addButton(predictedRadio_);
    modeLayout->addWidget(groundTruthRadio_);
    modeLayout->addWidget(predictedRadio_);
    modeLayout->addStretch(1);
    controlsLayout->addLayout(modeLayout);

    groupCombo_ = new QComboBox(controlsBox);
    groupCombo_->setEditable(true);
    groupCombo_->setInsertPolicy(QComboBox::NoInsert);
    groupCombo_->setMaxVisibleItems(24);
    groupCombo_->lineEdit()->setPlaceholderText(
        QStringLiteral("Type or choose a group"));
    controlsLayout->addWidget(groupCombo_);

    QHBoxLayout *buttonRow = new QHBoxLayout();
    QPushButton *highlightButton = new QPushButton(QStringLiteral("Highlight"), controlsBox);
    QPushButton *previousButton = new QPushButton(QStringLiteral("Previous"), controlsBox);
    QPushButton *nextButton = new QPushButton(QStringLiteral("Next"), controlsBox);
    QPushButton *showAllButton = new QPushButton(QStringLiteral("Show all"), controlsBox);
    buttonRow->addWidget(highlightButton);
    buttonRow->addWidget(previousButton);
    buttonRow->addWidget(nextButton);
    buttonRow->addWidget(showAllButton);
    controlsLayout->addLayout(buttonRow);

    onlySelectedCheck_ = new QCheckBox(
        QStringLiteral("Render only the selected group"), controlsBox);
    controlsLayout->addWidget(onlySelectedCheck_);

    QHBoxLayout *pointSizeRow = new QHBoxLayout();
    pointSizeRow->addWidget(new QLabel(QStringLiteral("Point size:"), controlsBox));
    pointSizeSlider_ = new QSlider(Qt::Horizontal, controlsBox);
    pointSizeSlider_->setRange(1, 14);
    pointSizeSlider_->setValue(6);
    pointSizeRow->addWidget(pointSizeSlider_, 1);
    QPushButton *fitButton = new QPushButton(QStringLiteral("Fit view"), controlsBox);
    pointSizeRow->addWidget(fitButton);
    controlsLayout->addLayout(pointSizeRow);

    groupSummaryLabel_ = new QLabel(controlsBox);
    groupSummaryLabel_->setWordWrap(true);
    groupSummaryLabel_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    controlsLayout->addWidget(groupSummaryLabel_);

    QLabel *keyboardHelp = new QLabel(
        QStringLiteral(
            "Keys: N/Right = next, P/Left = previous, Esc = show all, "
            "G = ground truth, D = prediction, F = fit"),
        controlsBox);
    keyboardHelp->setWordWrap(true);
    keyboardHelp->setStyleSheet(QStringLiteral("color: #555;"));
    controlsLayout->addWidget(keyboardHelp);
    sidebarLayout->addWidget(controlsBox);

    plot_ = new PlotWidget(splitter);
    splitter->addWidget(sidebar);
    splitter->addWidget(plot_);
    splitter->setStretchFactor(0, 0);
    splitter->setStretchFactor(1, 1);
    splitter->setSizes(QList<int>() << 390 << 1060);

    setCentralWidget(central);
    statusBar()->setSizeGripEnabled(true);

    connect(coordinateBrowse, &QPushButton::clicked,
            this, &MainWindow::browseCoordinateFolder);
    connect(coordinateRefresh, &QPushButton::clicked,
            this, &MainWindow::refreshCoordinateFiles);
    connect(coordinateFolderEdit_, &QLineEdit::editingFinished, this, [this]() {
        setCoordinateFolder(coordinateFolderEdit_->text());
    });
    connect(coordinateList_, &QListWidget::itemSelectionChanged,
            this, &MainWindow::coordinateItemChanged);

    connect(groupsBrowse, &QPushButton::clicked,
            this, &MainWindow::browseGroupsFolder);
    connect(groupsRefresh, &QPushButton::clicked,
            this, &MainWindow::refreshGroupFiles);
    connect(groupsFolderEdit_, &QLineEdit::editingFinished, this, [this]() {
        setGroupsFolder(groupsFolderEdit_->text());
    });
    connect(groupsList_, &QListWidget::itemSelectionChanged,
            this, &MainWindow::groupItemChanged);
    connect(clearPredictionButton_, &QPushButton::clicked,
            this, &MainWindow::clearPrediction);

    connect(groundTruthRadio_, &QRadioButton::toggled,
            this, &MainWindow::modeChanged);
    connect(predictedRadio_, &QRadioButton::toggled,
            this, &MainWindow::modeChanged);
    connect(highlightButton, &QPushButton::clicked,
            this, &MainWindow::highlightFromCombo);
    connect(groupCombo_->lineEdit(), &QLineEdit::returnPressed,
            this, &MainWindow::highlightFromCombo);
    connect(groupCombo_, QOverload<int>::of(&QComboBox::activated),
            this, [this](int index) {
                if (index >= 0) {
                    setActiveSelection(groupCombo_->itemData(index).toInt());
                }
            });
    connect(previousButton, &QPushButton::clicked,
            this, &MainWindow::previousGroup);
    connect(nextButton, &QPushButton::clicked,
            this, &MainWindow::nextGroup);
    connect(showAllButton, &QPushButton::clicked,
            this, &MainWindow::showAllGroups);
    connect(onlySelectedCheck_, &QCheckBox::toggled,
            this, &MainWindow::onlySelectedChanged);
    connect(pointSizeSlider_, &QSlider::valueChanged,
            this, &MainWindow::pointSizeChanged);
    connect(fitButton, &QPushButton::clicked,
            plot_, &PlotWidget::fitToData);
}

void MainWindow::installShortcuts()
{
    auto addShortcut = [this](const QKeySequence &sequence, const std::function<void()> &action) {
        QShortcut *shortcut = new QShortcut(sequence, this);
        shortcut->setContext(Qt::WindowShortcut);
        connect(shortcut, &QShortcut::activated, this, [this, action]() {
            if (!textEntryHasFocus()) {
                action();
            }
        });
    };

    addShortcut(QKeySequence(Qt::Key_N), [this]() { nextGroup(); });
    addShortcut(QKeySequence(Qt::Key_Right), [this]() { nextGroup(); });
    addShortcut(QKeySequence(Qt::Key_P), [this]() { previousGroup(); });
    addShortcut(QKeySequence(Qt::Key_Left), [this]() { previousGroup(); });
    addShortcut(QKeySequence(Qt::Key_Escape), [this]() { showAllGroups(); });
    addShortcut(QKeySequence(Qt::Key_F), [this]() { plot_->fitToData(); });
    addShortcut(QKeySequence(Qt::Key_G), [this]() {
        groundTruthRadio_->setChecked(true);
    });
    addShortcut(QKeySequence(Qt::Key_D), [this]() {
        if (predictedRadio_->isEnabled()) {
            predictedRadio_->setChecked(true);
        }
    });
}

void MainWindow::browseCoordinateFolder()
{
    const QString folder = QFileDialog::getExistingDirectory(
        this,
        QStringLiteral("Select coordinate CSV folder"),
        coordinateFolderEdit_->text());
    if (!folder.isEmpty()) {
        setCoordinateFolder(folder);
    }
}

void MainWindow::browseGroupsFolder()
{
    const QString folder = QFileDialog::getExistingDirectory(
        this,
        QStringLiteral("Select DANA output folder"),
        groupsFolderEdit_->text());
    if (!folder.isEmpty()) {
        setGroupsFolder(folder);
    }
}

void MainWindow::refreshCoordinateFiles()
{
    const QString preferred = coordinateList_->currentItem()
        ? coordinateList_->currentItem()->data(Qt::UserRole).toString()
        : QString();
    populateFileList(
        coordinateList_,
        coordinateFolderEdit_->text(),
        QStringList() << QStringLiteral("*.csv") << QStringLiteral("*.CSV"),
        preferred);
}

void MainWindow::refreshGroupFiles()
{
    const QString preferred = groupsList_->currentItem()
        ? groupsList_->currentItem()->data(Qt::UserRole).toString()
        : QString();
    populateFileList(
        groupsList_,
        groupsFolderEdit_->text(),
        QStringList()
            << QStringLiteral("*.txt") << QStringLiteral("*.TXT")
            << QStringLiteral("*.groups") << QStringLiteral("*.GROUPS")
            << QStringLiteral("*.out") << QStringLiteral("*.OUT"),
        preferred);
}

void MainWindow::coordinateItemChanged()
{
    QListWidgetItem *item = coordinateList_->currentItem();
    if (item) {
        loadCoordinateFile(item->data(Qt::UserRole).toString());
    }
}

void MainWindow::groupItemChanged()
{
    QListWidgetItem *item = groupsList_->currentItem();
    if (item) {
        loadGroupsFile(item->data(Qt::UserRole).toString());
    }
}

void MainWindow::clearPrediction()
{
    dana_.reset();
    danaStats_ = DanaMatchStats();
    selectedPredictedGroup_ = -1;

    if (coordinates_) {
        coordinates_->predictedGroups.clear();
        coordinates_->predictedGroupIds.fill(-1.0f, coordinates_->positions.size());
        plot_->updatePredictedGroups();
    }

    groupsList_->blockSignals(true);
    groupsList_->clearSelection();
    groupsList_->setCurrentItem(nullptr);
    groupsList_->blockSignals(false);

    predictedRadio_->setEnabled(false);
    groundTruthRadio_->setChecked(true);
    clearPredictionButton_->setEnabled(false);
    rebuildGroupCombo();
    updateStatus();
}

void MainWindow::modeChanged()
{
    if (!coordinates_) {
        return;
    }

    if (predictedRadio_->isChecked()) {
        if (coordinates_->predictedGroups.isEmpty()) {
            groundTruthRadio_->setChecked(true);
            return;
        }
        plot_->setGroupMode(PlotWidget::GroupMode::Predicted);
    } else {
        plot_->setGroupMode(PlotWidget::GroupMode::GroundTruth);
    }

    rebuildGroupCombo();
    plot_->setSelectedGroup(activeSelection());
    updateStatus();
}

void MainWindow::highlightFromCombo()
{
    if (!coordinates_) {
        return;
    }

    const int currentIndex = groupCombo_->currentIndex();
    if (currentIndex >= 0
        && groupCombo_->currentText() == groupCombo_->itemText(currentIndex)) {
        setActiveSelection(groupCombo_->itemData(currentIndex).toInt());
        return;
    }

    const QString typed = groupCombo_->currentText().trimmed();
    if (typed.isEmpty()) {
        showAllGroups();
        return;
    }

    const QVector<GroupInfo> &groups = activeGroups();
    for (int i = 0; i < groups.size(); ++i) {
        const GroupInfo &group = groups.at(i);
        if (group.label.compare(typed, Qt::CaseInsensitive) == 0
            || QString::number(group.sourceId) == typed
            || QStringLiteral("DANA ID %1").arg(group.sourceId)
                .compare(typed, Qt::CaseInsensitive) == 0) {
            setActiveSelection(i);
            return;
        }
    }

    QMessageBox::information(
        this,
        QStringLiteral("Group not found"),
        QStringLiteral("No group named '%1' exists in the active mode.").arg(typed));
}

void MainWindow::nextGroup()
{
    const QVector<GroupInfo> &groups = activeGroups();
    if (groups.isEmpty()) {
        return;
    }

    int next = activeSelection();
    next = next < 0 ? 0 : (next + 1) % groups.size();
    setActiveSelection(next);
}

void MainWindow::previousGroup()
{
    const QVector<GroupInfo> &groups = activeGroups();
    if (groups.isEmpty()) {
        return;
    }

    int previous = activeSelection();
    previous = previous < 0
        ? groups.size() - 1
        : (previous - 1 + groups.size()) % groups.size();
    setActiveSelection(previous);
}

void MainWindow::showAllGroups()
{
    setActiveSelection(-1);
}

void MainWindow::onlySelectedChanged(bool checked)
{
    plot_->setOnlySelected(checked);
    updateStatus();
}

void MainWindow::pointSizeChanged(int value)
{
    plot_->setPointSize(float(value));
}

void MainWindow::setCoordinateFolder(const QString &folder)
{
    const QString absolute = absoluteExistingDirectory(folder);
    if (absolute.isEmpty()) {
        QMessageBox::warning(
            this,
            QStringLiteral("Folder not found"),
            QStringLiteral("The coordinate folder does not exist:\n%1").arg(folder));
        return;
    }

    coordinateFolderEdit_->setText(absolute);
    QSettings().setValue(QStringLiteral("coordinateFolder"), absolute);
    refreshCoordinateFiles();
}

void MainWindow::setGroupsFolder(const QString &folder)
{
    const QString absolute = absoluteExistingDirectory(folder);
    if (absolute.isEmpty()) {
        QMessageBox::warning(
            this,
            QStringLiteral("Folder not found"),
            QStringLiteral("The DANA-output folder does not exist:\n%1").arg(folder));
        return;
    }

    groupsFolderEdit_->setText(absolute);
    QSettings().setValue(QStringLiteral("groupsFolder"), absolute);
    refreshGroupFiles();
}

void MainWindow::populateFileList(
    QListWidget *list,
    const QString &folder,
    const QStringList &filters,
    const QString &preferredPath)
{
    QDir directory(folder);
    const QFileInfoList files = directory.entryInfoList(
        filters,
        QDir::Files | QDir::Readable | QDir::NoDotAndDotDot,
        QDir::Name | QDir::IgnoreCase);

    list->blockSignals(true);
    list->clear();
    QListWidgetItem *preferredItem = nullptr;

    for (const QFileInfo &file : files) {
        QListWidgetItem *item = new QListWidgetItem(file.fileName(), list);
        item->setData(Qt::UserRole, file.absoluteFilePath());
        item->setToolTip(QStringLiteral("%1\n%2 bytes")
            .arg(file.absoluteFilePath())
            .arg(file.size()));
        if (!preferredPath.isEmpty()
            && QFileInfo(preferredPath).absoluteFilePath() == file.absoluteFilePath()) {
            preferredItem = item;
        }
    }

    if (preferredItem) {
        list->setCurrentItem(preferredItem);
    }
    list->blockSignals(false);
}

void MainWindow::loadCoordinateFile(const QString &path)
{
    OverrideCursorGuard cursor;
    statusBar()->showMessage(QStringLiteral("Loading %1...").arg(QFileInfo(path).fileName()));
    QApplication::processEvents(QEventLoop::ExcludeUserInputEvents);

    QString error;
    std::shared_ptr<CoordinateData> loaded = DataLoader::loadCoordinateCsv(path, &error);
    if (!loaded) {
        QMessageBox::critical(
            this,
            QStringLiteral("Could not load coordinates"),
            error);
        updateStatus();
        return;
    }

    coordinates_ = loaded;
    selectedTruthGroup_ = -1;
    selectedPredictedGroup_ = -1;

    if (dana_) {
        danaStats_ = DataLoader::applyDanaGroups(*coordinates_, *dana_);
    } else {
        danaStats_ = DanaMatchStats();
    }

    plot_->setData(coordinates_);

    const bool predictionAvailable = !coordinates_->predictedGroups.isEmpty();
    predictedRadio_->setEnabled(predictionAvailable);
    if (dana_ && predictionAvailable) {
        predictedRadio_->setChecked(true);
    } else if (predictedRadio_->isChecked() && !predictionAvailable) {
        groundTruthRadio_->setChecked(true);
    }

    plot_->setGroupMode(predictedRadio_->isChecked()
        ? PlotWidget::GroupMode::Predicted
        : PlotWidget::GroupMode::GroundTruth);
    rebuildGroupCombo();
    updateStatus();
    setWindowTitle(QStringLiteral("%1 — FF Ground-Truth / DANA Group Viewer")
        .arg(coordinates_->designName));
}

void MainWindow::loadGroupsFile(const QString &path)
{
    OverrideCursorGuard cursor;
    statusBar()->showMessage(QStringLiteral("Loading %1...").arg(QFileInfo(path).fileName()));
    QApplication::processEvents(QEventLoop::ExcludeUserInputEvents);

    QString error;
    std::shared_ptr<DanaData> loaded = DataLoader::loadDanaGroups(path, &error);
    if (!loaded) {
        QMessageBox::critical(
            this,
            QStringLiteral("Could not load DANA groups"),
            error);
        updateStatus();
        return;
    }

    dana_ = loaded;
    selectedPredictedGroup_ = -1;
    clearPredictionButton_->setEnabled(true);
    applyCurrentPrediction();
}

void MainWindow::applyCurrentPrediction()
{
    if (!coordinates_ || !dana_) {
        updateStatus();
        return;
    }

    danaStats_ = DataLoader::applyDanaGroups(*coordinates_, *dana_);
    plot_->updatePredictedGroups();

    const bool predictionAvailable = !coordinates_->predictedGroups.isEmpty();
    predictedRadio_->setEnabled(predictionAvailable);

    if (predictionAvailable) {
        predictedRadio_->setChecked(true);
        plot_->setGroupMode(PlotWidget::GroupMode::Predicted);
        plot_->setSelectedGroup(-1);
    } else {
        groundTruthRadio_->setChecked(true);
        QMessageBox::warning(
            this,
            QStringLiteral("No matching flip-flops"),
            QStringLiteral(
                "The DANA file was parsed, but none of its instance names matched "
                "the currently loaded coordinate CSV."));
    }

    rebuildGroupCombo();
    updateStatus();
}

const QVector<GroupInfo> &MainWindow::activeGroups() const
{
    static const QVector<GroupInfo> empty;
    if (!coordinates_) {
        return empty;
    }
    return predictedRadio_->isChecked()
        ? coordinates_->predictedGroups
        : coordinates_->truthGroups;
}

int &MainWindow::activeSelectionReference()
{
    return predictedRadio_->isChecked()
        ? selectedPredictedGroup_
        : selectedTruthGroup_;
}

int MainWindow::activeSelection() const
{
    return predictedRadio_->isChecked()
        ? selectedPredictedGroup_
        : selectedTruthGroup_;
}

void MainWindow::setActiveSelection(int groupIndex)
{
    const QVector<GroupInfo> &groups = activeGroups();
    if (groupIndex < -1 || groupIndex >= groups.size()) {
        groupIndex = -1;
    }

    activeSelectionReference() = groupIndex;
    plot_->setSelectedGroup(groupIndex);

    groupCombo_->blockSignals(true);
    groupCombo_->setCurrentIndex(groupIndex + 1);
    groupCombo_->blockSignals(false);
    updateStatus();
}

void MainWindow::rebuildGroupCombo()
{
    groupCombo_->blockSignals(true);
    groupCombo_->clear();
    groupCombo_->addItem(QStringLiteral("Show all groups"), -1);

    const QVector<GroupInfo> &groups = activeGroups();
    for (int i = 0; i < groups.size(); ++i) {
        const GroupInfo &group = groups.at(i);
        groupCombo_->addItem(
            QStringLiteral("%1  (%2 FFs)")
                .arg(group.label)
                .arg(group.pointIndices.size()),
            i);
    }

    int selection = activeSelection();
    if (selection >= groups.size()) {
        activeSelectionReference() = -1;
        selection = -1;
    }

    groupCombo_->setCurrentIndex(selection + 1);
    groupCombo_->blockSignals(false);
}

void MainWindow::updateStatus()
{
    if (!coordinates_) {
        groupSummaryLabel_->setText(QStringLiteral(
            "Choose a CSV file. Ground-truth groups are inferred from each "
            "instance name by removing its bit index."));
        statusBar()->showMessage(QStringLiteral("No coordinate file loaded."));
        return;
    }

    const QVector<GroupInfo> &groups = activeGroups();
    const int selection = activeSelection();
    const QString modeName = predictedRadio_->isChecked()
        ? QStringLiteral("DANA predicted")
        : QStringLiteral("ground truth");

    QString selectionText;
    if (selection >= 0 && selection < groups.size()) {
        const GroupInfo &group = groups.at(selection);
        selectionText = QStringLiteral(
            "%1: %2 FFs; group %3 of %4.")
            .arg(group.label)
            .arg(group.pointIndices.size())
            .arg(selection + 1)
            .arg(groups.size());
    } else {
        selectionText = QStringLiteral(
            "Showing all %1 %2 groups.")
            .arg(groups.size())
            .arg(modeName);
    }

    QString predictionText;
    if (dana_) {
        if (coordinates_->predictedGroups.isEmpty()) {
            predictionText = QStringLiteral(
                " DANA file loaded; no members matched this CSV.");
        } else {
            predictionText = QStringLiteral(
                " DANA: %1 matched, %2 CSV points unassigned, %3 report members "
                "unmatched, %4 duplicate memberships ignored.")
                .arg(danaStats_.matchedPoints)
                .arg(danaStats_.unassignedPoints)
                .arg(danaStats_.unmatchedMembers)
                .arg(danaStats_.duplicateMemberships);
        }
    }

    groupSummaryLabel_->setText(selectionText + predictionText);

    statusBar()->showMessage(QStringLiteral(
        "%1 points | %2 truth groups | ignored cells: %3 | invalid rows: %4%5")
        .arg(coordinates_->positions.size())
        .arg(coordinates_->truthGroups.size())
        .arg(coordinates_->ignoredCellCount)
        .arg(coordinates_->invalidRowCount)
        .arg(predictionText));
}

bool MainWindow::textEntryHasFocus() const
{
    QWidget *focused = QApplication::focusWidget();
    return qobject_cast<QLineEdit *>(focused) != nullptr;
}
