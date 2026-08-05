QT += core gui widgets opengl

CONFIG += c++17 release
CONFIG -= app_bundle
TEMPLATE = app
TARGET = ff_group_viewer

SOURCES += \
    src/main.cpp \
    src/MainWindow.cpp \
    src/PlotWidget.cpp \
    src/DataLoader.cpp

HEADERS += \
    src/MainWindow.h \
    src/PlotWidget.h \
    src/DataLoader.h \
    src/DataModel.h

QMAKE_CXXFLAGS_RELEASE += -O3 -march=native -flto
QMAKE_LFLAGS_RELEASE += -flto
