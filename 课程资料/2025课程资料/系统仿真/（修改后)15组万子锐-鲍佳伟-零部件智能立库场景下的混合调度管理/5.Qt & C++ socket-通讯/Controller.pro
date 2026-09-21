QT       += core gui network core5compat  # 添加Qt模块：核心功能、图形界面、网络、Qt 5兼容模块

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets  # 如果Qt版本大于4，则添加widgets模块（桌面应用）

CONFIG += c++11  # 启用C++11标准

# 如果你想禁用Qt 6.0.0之前的过时API，可以取消以下行的注释
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000

SOURCES += \
    main.cpp \
    controller.cpp  # 添加源文件（实现文件）

HEADERS += \
    controller.h  # 添加头文件

FORMS += \
    controller.ui  # 添加UI文件

# 部署规则：设置程序安装的默认路径
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target  # 设置安装路径

RESOURCES += \
    res.qrc  # 添加资源文件（图片、图标等）

RC_ICONS = icon.ico  # 设置程序图标
