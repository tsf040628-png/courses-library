/********************************************************************************
** Form generated from reading UI file 'controller.ui'
**
** Created by: Qt User Interface Compiler version 6.5.3
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_CONTROLLER_H
#define UI_CONTROLLER_H

#include <QtCore/QVariant>
#include <QtWidgets/QApplication>
#include <QtWidgets/QDoubleSpinBox>
#include <QtWidgets/QGroupBox>
#include <QtWidgets/QLCDNumber>
#include <QtWidgets/QLabel>
#include <QtWidgets/QMainWindow>
#include <QtWidgets/QMenuBar>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QSpinBox>
#include <QtWidgets/QStatusBar>
#include <QtWidgets/QTextEdit>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_Controller
{
public:
    QWidget *centralwidget;
    QGroupBox *groupBox;
    QPushButton *pushButton;
    QPushButton *pushButton_3;
    QPushButton *pushButton_4;
    QLabel *label;
    QLCDNumber *StatusNum;
    QPushButton *pushButton_2;
    QLabel *StatusLED;
    QGroupBox *groupBox_2;
    QLabel *label_5;
    QDoubleSpinBox *CheckTime;
    QSpinBox *Good;
    QDoubleSpinBox *DisassembleTime;
    QDoubleSpinBox *RemitTime;
    QLabel *label_8;
    QDoubleSpinBox *CompressorTime;
    QLabel *label_9;
    QDoubleSpinBox *OtherTime;
    QLabel *label_6;
    QLabel *label_7;
    QLabel *label_13;
    QDoubleSpinBox *Bad;
    QLabel *label_2;
    QDoubleSpinBox *ArriveTime;
    QLabel *label_3;
    QLabel *label_4;
    QDoubleSpinBox *LoadTime;
    QTextEdit *Status;
    QMenuBar *menubar;
    QStatusBar *statusbar;

    void setupUi(QMainWindow *Controller)
    {
        if (Controller->objectName().isEmpty())
            Controller->setObjectName("Controller");
        Controller->resize(889, 634);
        centralwidget = new QWidget(Controller);
        centralwidget->setObjectName("centralwidget");
        groupBox = new QGroupBox(centralwidget);
        groupBox->setObjectName("groupBox");
        groupBox->setGeometry(QRect(0, 0, 401, 291));
        QFont font;
        font.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\346\245\267\344\275\223")});
        font.setPointSize(15);
        font.setBold(true);
        groupBox->setFont(font);
        groupBox->setAlignment(Qt::AlignCenter);
        pushButton = new QPushButton(groupBox);
        pushButton->setObjectName("pushButton");
        pushButton->setGeometry(QRect(30, 40, 331, 71));
        QSizePolicy sizePolicy(QSizePolicy::Fixed, QSizePolicy::Fixed);
        sizePolicy.setHorizontalStretch(0);
        sizePolicy.setVerticalStretch(0);
        sizePolicy.setHeightForWidth(pushButton->sizePolicy().hasHeightForWidth());
        pushButton->setSizePolicy(sizePolicy);
        QFont font1;
        font1.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\346\245\267\344\275\223")});
        font1.setPointSize(20);
        font1.setBold(true);
        pushButton->setFont(font1);
        pushButton->setMouseTracking(false);
        pushButton->setAcceptDrops(false);
        pushButton_3 = new QPushButton(groupBox);
        pushButton_3->setObjectName("pushButton_3");
        pushButton_3->setGeometry(QRect(10, 120, 171, 81));
        QSizePolicy sizePolicy1(QSizePolicy::Minimum, QSizePolicy::Expanding);
        sizePolicy1.setHorizontalStretch(0);
        sizePolicy1.setVerticalStretch(0);
        sizePolicy1.setHeightForWidth(pushButton_3->sizePolicy().hasHeightForWidth());
        pushButton_3->setSizePolicy(sizePolicy1);
        QFont font2;
        font2.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font2.setPointSize(20);
        font2.setBold(true);
        font2.setStyleStrategy(QFont::PreferAntialias);
        font2.setHintingPreference(QFont::PreferDefaultHinting);
        pushButton_3->setFont(font2);
        pushButton_4 = new QPushButton(groupBox);
        pushButton_4->setObjectName("pushButton_4");
        pushButton_4->setGeometry(QRect(200, 120, 181, 80));
        sizePolicy1.setHeightForWidth(pushButton_4->sizePolicy().hasHeightForWidth());
        pushButton_4->setSizePolicy(sizePolicy1);
        QFont font3;
        font3.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font3.setPointSize(20);
        font3.setBold(true);
        pushButton_4->setFont(font3);
        label = new QLabel(groupBox);
        label->setObjectName("label");
        label->setGeometry(QRect(30, 220, 41, 41));
        QFont font4;
        font4.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\346\245\267\344\275\223")});
        font4.setPointSize(12);
        font4.setBold(true);
        label->setFont(font4);
        StatusNum = new QLCDNumber(groupBox);
        StatusNum->setObjectName("StatusNum");
        StatusNum->setGeometry(QRect(120, 210, 41, 51));
        StatusNum->setDigitCount(2);
        StatusNum->setSegmentStyle(QLCDNumber::Filled);
        StatusNum->setProperty("intValue", QVariant(0));
        pushButton_2 = new QPushButton(groupBox);
        pushButton_2->setObjectName("pushButton_2");
        pushButton_2->setGeometry(QRect(200, 210, 161, 51));
        QFont font5;
        font5.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font5.setPointSize(12);
        font5.setBold(true);
        pushButton_2->setFont(font5);
        StatusLED = new QLabel(groupBox);
        StatusLED->setObjectName("StatusLED");
        StatusLED->setGeometry(QRect(70, 220, 41, 41));
        QFont font6;
        font6.setFamilies({QString::fromUtf8("Times New Roman")});
        font6.setPointSize(12);
        font6.setBold(true);
        font6.setItalic(false);
        StatusLED->setFont(font6);
        groupBox_2 = new QGroupBox(centralwidget);
        groupBox_2->setObjectName("groupBox_2");
        groupBox_2->setGeometry(QRect(400, 0, 471, 691));
        QSizePolicy sizePolicy2(QSizePolicy::Expanding, QSizePolicy::Expanding);
        sizePolicy2.setHorizontalStretch(0);
        sizePolicy2.setVerticalStretch(100);
        sizePolicy2.setHeightForWidth(groupBox_2->sizePolicy().hasHeightForWidth());
        groupBox_2->setSizePolicy(sizePolicy2);
        QFont font7;
        font7.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font7.setPointSize(15);
        font7.setBold(true);
        font7.setUnderline(false);
        font7.setHintingPreference(QFont::PreferDefaultHinting);
        groupBox_2->setFont(font7);
        groupBox_2->setFocusPolicy(Qt::NoFocus);
        groupBox_2->setContextMenuPolicy(Qt::NoContextMenu);
        groupBox_2->setLayoutDirection(Qt::LeftToRight);
        groupBox_2->setAlignment(Qt::AlignCenter);
        label_5 = new QLabel(groupBox_2);
        label_5->setObjectName("label_5");
        label_5->setGeometry(QRect(10, 110, 301, 30));
        QFont font8;
        font8.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\346\245\267\344\275\223")});
        font8.setPointSize(14);
        font8.setBold(true);
        font8.setUnderline(false);
        font8.setHintingPreference(QFont::PreferDefaultHinting);
        label_5->setFont(font8);
        label_5->setTextFormat(Qt::AutoText);
        label_5->setAlignment(Qt::AlignCenter);
        CheckTime = new QDoubleSpinBox(groupBox_2);
        CheckTime->setObjectName("CheckTime");
        CheckTime->setGeometry(QRect(300, 110, 100, 30));
        QFont font9;
        font9.setFamilies({QString::fromUtf8("Times New Roman")});
        font9.setPointSize(12);
        font9.setBold(true);
        font9.setUnderline(false);
        font9.setHintingPreference(QFont::PreferDefaultHinting);
        CheckTime->setFont(font9);
        CheckTime->setDecimals(1);
        CheckTime->setMinimum(0.000000000000000);
        CheckTime->setMaximum(1000.000000000000000);
        CheckTime->setSingleStep(0.100000000000000);
        CheckTime->setValue(1.000000000000000);
        Good = new QSpinBox(groupBox_2);
        Good->setObjectName("Good");
        Good->setEnabled(false);
        Good->setGeometry(QRect(340, 0, 16, 16));
        QFont font10;
        font10.setFamilies({QString::fromUtf8("Times New Roman")});
        font10.setPointSize(2);
        font10.setBold(false);
        font10.setUnderline(false);
        font10.setKerning(false);
        font10.setHintingPreference(QFont::PreferDefaultHinting);
        Good->setFont(font10);
        Good->setFrame(false);
        Good->setKeyboardTracking(true);
        Good->setMinimum(1);
        Good->setMaximum(10);
        Good->setStepType(QAbstractSpinBox::AdaptiveDecimalStepType);
        Good->setValue(2);
        DisassembleTime = new QDoubleSpinBox(groupBox_2);
        DisassembleTime->setObjectName("DisassembleTime");
        DisassembleTime->setGeometry(QRect(300, 170, 100, 30));
        DisassembleTime->setFont(font9);
        DisassembleTime->setDecimals(1);
        DisassembleTime->setMinimum(0.000000000000000);
        DisassembleTime->setMaximum(1000.000000000000000);
        DisassembleTime->setSingleStep(0.100000000000000);
        DisassembleTime->setValue(2.000000000000000);
        RemitTime = new QDoubleSpinBox(groupBox_2);
        RemitTime->setObjectName("RemitTime");
        RemitTime->setGeometry(QRect(300, 240, 100, 30));
        RemitTime->setFont(font9);
        RemitTime->setDecimals(1);
        RemitTime->setMinimum(0.000000000000000);
        RemitTime->setMaximum(1000.000000000000000);
        RemitTime->setSingleStep(0.100000000000000);
        RemitTime->setValue(2.000000000000000);
        label_8 = new QLabel(groupBox_2);
        label_8->setObjectName("label_8");
        label_8->setGeometry(QRect(10, 310, 301, 30));
        label_8->setFont(font8);
        label_8->setAlignment(Qt::AlignCenter);
        CompressorTime = new QDoubleSpinBox(groupBox_2);
        CompressorTime->setObjectName("CompressorTime");
        CompressorTime->setGeometry(QRect(300, 310, 100, 30));
        CompressorTime->setFont(font9);
        CompressorTime->setDecimals(1);
        CompressorTime->setMinimum(1.000000000000000);
        CompressorTime->setMaximum(1000.000000000000000);
        CompressorTime->setSingleStep(0.100000000000000);
        CompressorTime->setValue(10.000000000000000);
        label_9 = new QLabel(groupBox_2);
        label_9->setObjectName("label_9");
        label_9->setGeometry(QRect(10, 380, 301, 30));
        label_9->setFont(font8);
        label_9->setAlignment(Qt::AlignCenter);
        OtherTime = new QDoubleSpinBox(groupBox_2);
        OtherTime->setObjectName("OtherTime");
        OtherTime->setGeometry(QRect(300, 380, 100, 30));
        OtherTime->setFont(font9);
        OtherTime->setDecimals(1);
        OtherTime->setMinimum(0.000000000000000);
        OtherTime->setMaximum(1000.000000000000000);
        OtherTime->setSingleStep(0.100000000000000);
        OtherTime->setValue(0.000000000000000);
        label_6 = new QLabel(groupBox_2);
        label_6->setObjectName("label_6");
        label_6->setGeometry(QRect(10, 170, 301, 30));
        label_6->setFont(font8);
        label_6->setAlignment(Qt::AlignCenter);
        label_7 = new QLabel(groupBox_2);
        label_7->setObjectName("label_7");
        label_7->setGeometry(QRect(10, 240, 301, 30));
        label_7->setFont(font8);
        label_7->setAlignment(Qt::AlignCenter);
        label_13 = new QLabel(groupBox_2);
        label_13->setObjectName("label_13");
        label_13->setGeometry(QRect(30, 50, 261, 30));
        QFont font11;
        font11.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font11.setPointSize(14);
        font11.setBold(true);
        font11.setUnderline(false);
        font11.setHintingPreference(QFont::PreferDefaultHinting);
        label_13->setFont(font11);
        label_13->setAlignment(Qt::AlignCenter);
        Bad = new QDoubleSpinBox(groupBox_2);
        Bad->setObjectName("Bad");
        Bad->setGeometry(QRect(300, 50, 101, 31));
        Bad->setFont(font9);
        Bad->setDecimals(1);
        Bad->setMinimum(0.500000000000000);
        Bad->setMaximum(10.000000000000000);
        Bad->setSingleStep(0.100000000000000);
        Bad->setValue(1.000000000000000);
        label_2 = new QLabel(centralwidget);
        label_2->setObjectName("label_2");
        label_2->setGeometry(QRect(10, 340, 291, 30));
        sizePolicy.setHeightForWidth(label_2->sizePolicy().hasHeightForWidth());
        label_2->setSizePolicy(sizePolicy);
        QFont font12;
        font12.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\346\245\267\344\275\223")});
        font12.setPointSize(14);
        font12.setBold(true);
        label_2->setFont(font12);
        label_2->setAlignment(Qt::AlignCenter);
        ArriveTime = new QDoubleSpinBox(centralwidget);
        ArriveTime->setObjectName("ArriveTime");
        ArriveTime->setGeometry(QRect(290, 340, 100, 30));
        sizePolicy.setHeightForWidth(ArriveTime->sizePolicy().hasHeightForWidth());
        ArriveTime->setSizePolicy(sizePolicy);
        QFont font13;
        font13.setFamilies({QString::fromUtf8("Times New Roman")});
        font13.setPointSize(12);
        font13.setBold(true);
        ArriveTime->setFont(font13);
        ArriveTime->setLayoutDirection(Qt::LeftToRight);
        ArriveTime->setDecimals(0);
        ArriveTime->setMinimum(1.000000000000000);
        ArriveTime->setMaximum(9999.000000000000000);
        ArriveTime->setSingleStep(100.000000000000000);
        ArriveTime->setValue(2000.000000000000000);
        label_3 = new QLabel(centralwidget);
        label_3->setObjectName("label_3");
        label_3->setGeometry(QRect(100, 300, 201, 30));
        QFont font14;
        font14.setFamilies({QString::fromUtf8("\346\245\267\344\275\223")});
        font14.setPointSize(15);
        font14.setBold(true);
        font14.setItalic(false);
        font14.setUnderline(false);
        label_3->setFont(font14);
        label_3->setAlignment(Qt::AlignCenter);
        label_4 = new QLabel(centralwidget);
        label_4->setObjectName("label_4");
        label_4->setGeometry(QRect(10, 390, 301, 30));
        label_4->setFont(font12);
        label_4->setAlignment(Qt::AlignCenter);
        LoadTime = new QDoubleSpinBox(centralwidget);
        LoadTime->setObjectName("LoadTime");
        LoadTime->setGeometry(QRect(290, 390, 100, 30));
        LoadTime->setFont(font13);
        LoadTime->setDecimals(0);
        LoadTime->setMinimum(100.000000000000000);
        LoadTime->setMaximum(10000.000000000000000);
        LoadTime->setSingleStep(100.000000000000000);
        LoadTime->setValue(1000.000000000000000);
        Status = new QTextEdit(centralwidget);
        Status->setObjectName("Status");
        Status->setEnabled(true);
        Status->setGeometry(QRect(0, 440, 841, 191));
        QSizePolicy sizePolicy3(QSizePolicy::Expanding, QSizePolicy::Fixed);
        sizePolicy3.setHorizontalStretch(0);
        sizePolicy3.setVerticalStretch(0);
        sizePolicy3.setHeightForWidth(Status->sizePolicy().hasHeightForWidth());
        Status->setSizePolicy(sizePolicy3);
        Status->setMinimumSize(QSize(0, 0));
        QFont font15;
        font15.setFamilies({QString::fromUtf8("\345\215\216\346\226\207\347\273\206\351\273\221")});
        font15.setPointSize(12);
        Status->setFont(font15);
        Status->setReadOnly(true);
        Controller->setCentralWidget(centralwidget);
        menubar = new QMenuBar(Controller);
        menubar->setObjectName("menubar");
        menubar->setGeometry(QRect(0, 0, 889, 25));
        Controller->setMenuBar(menubar);
        statusbar = new QStatusBar(Controller);
        statusbar->setObjectName("statusbar");
        Controller->setStatusBar(statusbar);

        retranslateUi(Controller);

        QMetaObject::connectSlotsByName(Controller);
    } // setupUi

    void retranslateUi(QMainWindow *Controller)
    {
        Controller->setWindowTitle(QCoreApplication::translate("Controller", "Controller", nullptr));
        groupBox->setTitle(QCoreApplication::translate("Controller", "\347\225\214\351\235\242\345\217\202\346\225\260\346\216\247\345\210\266", nullptr));
        pushButton->setText(QCoreApplication::translate("Controller", "\345\274\200\345\247\213\350\277\236\346\216\245Flexsim\357\274\201", nullptr));
        pushButton_3->setText(QCoreApplication::translate("Controller", "\345\217\202\346\225\260\346\233\264\346\226\260", nullptr));
        pushButton_4->setText(QCoreApplication::translate("Controller", "\345\217\202\346\225\260\344\277\256\346\224\271", nullptr));
        label->setText(QCoreApplication::translate("Controller", "\347\212\266\346\200\201", nullptr));
        pushButton_2->setText(QCoreApplication::translate("Controller", "\346\270\205\351\231\244\350\276\223\345\207\272", nullptr));
        StatusLED->setText(QCoreApplication::translate("Controller", "LED", nullptr));
        groupBox_2->setTitle(QCoreApplication::translate("Controller", "\346\227\266\351\227\264\345\217\202\346\225\260\344\277\256\346\224\271\346\250\241\345\235\227", nullptr));
        label_5->setText(QCoreApplication::translate("Controller", "AVG\344\270\212\344\270\213\350\264\247\346\227\266\351\227\264\357\274\232", nullptr));
        CheckTime->setSuffix(QCoreApplication::translate("Controller", " s", nullptr));
        Good->setSuffix(QString());
        DisassembleTime->setSuffix(QCoreApplication::translate("Controller", "s", nullptr));
        RemitTime->setSuffix(QCoreApplication::translate("Controller", " s", nullptr));
        label_8->setText(QCoreApplication::translate("Controller", "\346\265\201\346\260\264\347\272\277\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        CompressorTime->setSuffix(QCoreApplication::translate("Controller", " s", nullptr));
        label_9->setText(QCoreApplication::translate("Controller", "\350\207\252\345\212\250\345\214\226\345\255\230\345\217\226\347\263\273\347\273\237\357\274\232", nullptr));
        OtherTime->setSuffix(QCoreApplication::translate("Controller", " s", nullptr));
        label_6->setText(QCoreApplication::translate("Controller", "\345\217\211\350\275\246\344\270\212\344\270\213\350\264\247\347\211\251\346\227\266\351\227\264\357\274\232", nullptr));
        label_7->setText(QCoreApplication::translate("Controller", "CTU\344\270\212\344\270\213\350\264\247\346\227\266\351\227\264\357\274\232", nullptr));
        label_13->setText(QCoreApplication::translate("Controller", "\345\207\272\350\264\247\345\210\260\350\276\276\346\227\266\351\227\264\351\227\264\351\232\224\357\274\232", nullptr));
        label_2->setText(QCoreApplication::translate("Controller", "AVG\346\234\200\345\244\247\351\200\237\345\272\246\357\274\232", nullptr));
        ArriveTime->setPrefix(QString());
        ArriveTime->setSuffix(QString());
        label_3->setText(QCoreApplication::translate("Controller", "\351\200\237\345\272\246\345\217\202\346\225\260\344\277\256\346\224\271\346\250\241\345\235\227", nullptr));
        label_4->setText(QCoreApplication::translate("Controller", "\345\217\211\350\275\246\346\234\200\345\244\247\351\200\237\345\272\246\357\274\232", nullptr));
        LoadTime->setSuffix(QString());
    } // retranslateUi

};

namespace Ui {
    class Controller: public Ui_Controller {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_CONTROLLER_H
