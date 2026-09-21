/********************************************************************************
** Form generated from reading UI file 'controller.ui'
**
** Created by: Qt User Interface Compiler version 5.12.12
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
    QGroupBox *groupBox_2;
    QDoubleSpinBox *LoadTime;
    QLabel *label_5;
    QDoubleSpinBox *CheckTime;
    QDoubleSpinBox *ArriveTime;
    QLabel *label_2;
    QLabel *label_3;
    QSpinBox *Good;
    QDoubleSpinBox *DisassembleTime;
    QDoubleSpinBox *RemitTime;
    QLabel *label_8;
    QDoubleSpinBox *CompressorTime;
    QLabel *label_9;
    QDoubleSpinBox *OtherTime;
    QDoubleSpinBox *RepairTime;
    QLabel *label_11;
    QDoubleSpinBox *CleanTime;
    QLabel *label_4;
    QLabel *label_6;
    QLabel *label_7;
    QLabel *label_10;
    QLabel *label_12;
    QLabel *label_13;
    QSpinBox *Bad;
    QTextEdit *Status;
    QPushButton *pushButton_2;
    QLabel *label;
    QLabel *StatusLED;
    QLCDNumber *StatusNum;
    QMenuBar *menubar;
    QStatusBar *statusbar;

    void setupUi(QMainWindow *Controller)
    {
        if (Controller->objectName().isEmpty())
            Controller->setObjectName(QString::fromUtf8("Controller"));
        Controller->resize(720, 580);
        centralwidget = new QWidget(Controller);
        centralwidget->setObjectName(QString::fromUtf8("centralwidget"));
        groupBox = new QGroupBox(centralwidget);
        groupBox->setObjectName(QString::fromUtf8("groupBox"));
        groupBox->setGeometry(QRect(10, 0, 320, 230));
        QFont font;
        font.setFamily(QString::fromUtf8("\345\215\216\346\226\207\347\273\206\351\273\221"));
        font.setPointSize(12);
        groupBox->setFont(font);
        pushButton = new QPushButton(groupBox);
        pushButton->setObjectName(QString::fromUtf8("pushButton"));
        pushButton->setGeometry(QRect(10, 30, 300, 100));
        QSizePolicy sizePolicy(QSizePolicy::Fixed, QSizePolicy::Fixed);
        sizePolicy.setHorizontalStretch(0);
        sizePolicy.setVerticalStretch(0);
        sizePolicy.setHeightForWidth(pushButton->sizePolicy().hasHeightForWidth());
        pushButton->setSizePolicy(sizePolicy);
        QFont font1;
        font1.setFamily(QString::fromUtf8("Times New Roman"));
        font1.setPointSize(20);
        font1.setBold(false);
        font1.setWeight(50);
        pushButton->setFont(font1);
        pushButton_3 = new QPushButton(groupBox);
        pushButton_3->setObjectName(QString::fromUtf8("pushButton_3"));
        pushButton_3->setGeometry(QRect(10, 140, 145, 80));
        QSizePolicy sizePolicy1(QSizePolicy::Minimum, QSizePolicy::Expanding);
        sizePolicy1.setHorizontalStretch(0);
        sizePolicy1.setVerticalStretch(0);
        sizePolicy1.setHeightForWidth(pushButton_3->sizePolicy().hasHeightForWidth());
        pushButton_3->setSizePolicy(sizePolicy1);
        QFont font2;
        font2.setFamily(QString::fromUtf8("\351\273\221\344\275\223"));
        font2.setPointSize(12);
        pushButton_3->setFont(font2);
        pushButton_4 = new QPushButton(groupBox);
        pushButton_4->setObjectName(QString::fromUtf8("pushButton_4"));
        pushButton_4->setGeometry(QRect(165, 140, 145, 80));
        sizePolicy1.setHeightForWidth(pushButton_4->sizePolicy().hasHeightForWidth());
        pushButton_4->setSizePolicy(sizePolicy1);
        pushButton_4->setFont(font2);
        groupBox_2 = new QGroupBox(centralwidget);
        groupBox_2->setObjectName(QString::fromUtf8("groupBox_2"));
        groupBox_2->setGeometry(QRect(340, 0, 370, 530));
        QSizePolicy sizePolicy2(QSizePolicy::Expanding, QSizePolicy::Expanding);
        sizePolicy2.setHorizontalStretch(0);
        sizePolicy2.setVerticalStretch(100);
        sizePolicy2.setHeightForWidth(groupBox_2->sizePolicy().hasHeightForWidth());
        groupBox_2->setSizePolicy(sizePolicy2);
        groupBox_2->setFont(font);
        LoadTime = new QDoubleSpinBox(groupBox_2);
        LoadTime->setObjectName(QString::fromUtf8("LoadTime"));
        LoadTime->setGeometry(QRect(240, 130, 100, 30));
        QFont font3;
        font3.setFamily(QString::fromUtf8("Times New Roman"));
        font3.setPointSize(12);
        LoadTime->setFont(font3);
        LoadTime->setMaximum(999.990000000000009);
        LoadTime->setValue(3.000000000000000);
        label_5 = new QLabel(groupBox_2);
        label_5->setObjectName(QString::fromUtf8("label_5"));
        label_5->setGeometry(QRect(10, 180, 220, 30));
        label_5->setFont(font2);
        label_5->setTextFormat(Qt::AutoText);
        label_5->setAlignment(Qt::AlignCenter);
        CheckTime = new QDoubleSpinBox(groupBox_2);
        CheckTime->setObjectName(QString::fromUtf8("CheckTime"));
        CheckTime->setGeometry(QRect(240, 180, 100, 30));
        CheckTime->setFont(font3);
        CheckTime->setMinimum(1.000000000000000);
        CheckTime->setMaximum(999.990000000000009);
        CheckTime->setValue(4.000000000000000);
        ArriveTime = new QDoubleSpinBox(groupBox_2);
        ArriveTime->setObjectName(QString::fromUtf8("ArriveTime"));
        ArriveTime->setGeometry(QRect(240, 30, 100, 30));
        sizePolicy.setHeightForWidth(ArriveTime->sizePolicy().hasHeightForWidth());
        ArriveTime->setSizePolicy(sizePolicy);
        ArriveTime->setFont(font3);
        ArriveTime->setMinimum(1.000000000000000);
        ArriveTime->setMaximum(999.990000000000009);
        ArriveTime->setValue(30.000000000000000);
        label_2 = new QLabel(groupBox_2);
        label_2->setObjectName(QString::fromUtf8("label_2"));
        label_2->setGeometry(QRect(10, 30, 220, 30));
        sizePolicy.setHeightForWidth(label_2->sizePolicy().hasHeightForWidth());
        label_2->setSizePolicy(sizePolicy);
        label_2->setFont(font2);
        label_2->setAlignment(Qt::AlignCenter);
        label_3 = new QLabel(groupBox_2);
        label_3->setObjectName(QString::fromUtf8("label_3"));
        label_3->setGeometry(QRect(10, 80, 110, 30));
        label_3->setFont(font2);
        label_3->setAlignment(Qt::AlignCenter);
        Good = new QSpinBox(groupBox_2);
        Good->setObjectName(QString::fromUtf8("Good"));
        Good->setGeometry(QRect(170, 80, 40, 30));
        Good->setFont(font3);
        Good->setMinimum(1);
        Good->setMaximum(10);
        Good->setValue(2);
        DisassembleTime = new QDoubleSpinBox(groupBox_2);
        DisassembleTime->setObjectName(QString::fromUtf8("DisassembleTime"));
        DisassembleTime->setGeometry(QRect(240, 230, 100, 30));
        DisassembleTime->setFont(font3);
        DisassembleTime->setMinimum(1.000000000000000);
        DisassembleTime->setMaximum(999.990000000000009);
        DisassembleTime->setValue(20.000000000000000);
        RemitTime = new QDoubleSpinBox(groupBox_2);
        RemitTime->setObjectName(QString::fromUtf8("RemitTime"));
        RemitTime->setGeometry(QRect(240, 280, 100, 30));
        RemitTime->setFont(font3);
        RemitTime->setMinimum(1.000000000000000);
        RemitTime->setMaximum(999.990000000000009);
        RemitTime->setValue(15.000000000000000);
        label_8 = new QLabel(groupBox_2);
        label_8->setObjectName(QString::fromUtf8("label_8"));
        label_8->setGeometry(QRect(10, 330, 220, 30));
        label_8->setFont(font2);
        label_8->setAlignment(Qt::AlignCenter);
        CompressorTime = new QDoubleSpinBox(groupBox_2);
        CompressorTime->setObjectName(QString::fromUtf8("CompressorTime"));
        CompressorTime->setGeometry(QRect(240, 330, 100, 30));
        CompressorTime->setFont(font3);
        CompressorTime->setMinimum(1.000000000000000);
        CompressorTime->setMaximum(999.990000000000009);
        CompressorTime->setValue(20.000000000000000);
        label_9 = new QLabel(groupBox_2);
        label_9->setObjectName(QString::fromUtf8("label_9"));
        label_9->setGeometry(QRect(10, 380, 220, 30));
        label_9->setFont(font2);
        label_9->setAlignment(Qt::AlignCenter);
        OtherTime = new QDoubleSpinBox(groupBox_2);
        OtherTime->setObjectName(QString::fromUtf8("OtherTime"));
        OtherTime->setGeometry(QRect(240, 380, 100, 30));
        OtherTime->setFont(font3);
        OtherTime->setMinimum(1.000000000000000);
        OtherTime->setMaximum(999.990000000000009);
        OtherTime->setValue(20.000000000000000);
        RepairTime = new QDoubleSpinBox(groupBox_2);
        RepairTime->setObjectName(QString::fromUtf8("RepairTime"));
        RepairTime->setGeometry(QRect(240, 430, 100, 30));
        RepairTime->setFont(font3);
        RepairTime->setMinimum(1.000000000000000);
        RepairTime->setMaximum(999.990000000000009);
        RepairTime->setValue(100.000000000000000);
        label_11 = new QLabel(groupBox_2);
        label_11->setObjectName(QString::fromUtf8("label_11"));
        label_11->setGeometry(QRect(10, 480, 220, 30));
        label_11->setFont(font2);
        label_11->setAlignment(Qt::AlignCenter);
        CleanTime = new QDoubleSpinBox(groupBox_2);
        CleanTime->setObjectName(QString::fromUtf8("CleanTime"));
        CleanTime->setGeometry(QRect(240, 480, 100, 30));
        CleanTime->setFont(font3);
        CleanTime->setMinimum(1.000000000000000);
        CleanTime->setMaximum(999.990000000000009);
        CleanTime->setValue(20.000000000000000);
        label_4 = new QLabel(groupBox_2);
        label_4->setObjectName(QString::fromUtf8("label_4"));
        label_4->setGeometry(QRect(10, 130, 220, 30));
        label_4->setFont(font2);
        label_4->setAlignment(Qt::AlignCenter);
        label_6 = new QLabel(groupBox_2);
        label_6->setObjectName(QString::fromUtf8("label_6"));
        label_6->setGeometry(QRect(10, 230, 220, 30));
        label_6->setFont(font2);
        label_6->setAlignment(Qt::AlignCenter);
        label_7 = new QLabel(groupBox_2);
        label_7->setObjectName(QString::fromUtf8("label_7"));
        label_7->setGeometry(QRect(11, 280, 220, 30));
        label_7->setFont(font2);
        label_7->setAlignment(Qt::AlignCenter);
        label_10 = new QLabel(groupBox_2);
        label_10->setObjectName(QString::fromUtf8("label_10"));
        label_10->setGeometry(QRect(10, 430, 220, 30));
        label_10->setFont(font2);
        label_10->setAlignment(Qt::AlignCenter);
        label_12 = new QLabel(groupBox_2);
        label_12->setObjectName(QString::fromUtf8("label_12"));
        label_12->setGeometry(QRect(100, 80, 70, 30));
        label_12->setFont(font2);
        label_12->setAlignment(Qt::AlignCenter);
        label_13 = new QLabel(groupBox_2);
        label_13->setObjectName(QString::fromUtf8("label_13"));
        label_13->setGeometry(QRect(210, 80, 90, 30));
        label_13->setFont(font2);
        label_13->setAlignment(Qt::AlignCenter);
        Bad = new QSpinBox(groupBox_2);
        Bad->setObjectName(QString::fromUtf8("Bad"));
        Bad->setGeometry(QRect(300, 80, 40, 30));
        Bad->setFont(font3);
        Bad->setMinimum(1);
        Bad->setMaximum(10);
        Bad->setValue(8);
        Status = new QTextEdit(centralwidget);
        Status->setObjectName(QString::fromUtf8("Status"));
        Status->setEnabled(true);
        Status->setGeometry(QRect(10, 270, 320, 261));
        QSizePolicy sizePolicy3(QSizePolicy::Expanding, QSizePolicy::Fixed);
        sizePolicy3.setHorizontalStretch(0);
        sizePolicy3.setVerticalStretch(0);
        sizePolicy3.setHeightForWidth(Status->sizePolicy().hasHeightForWidth());
        Status->setSizePolicy(sizePolicy3);
        Status->setMinimumSize(QSize(0, 0));
        Status->setFont(font);
        Status->setReadOnly(true);
        pushButton_2 = new QPushButton(centralwidget);
        pushButton_2->setObjectName(QString::fromUtf8("pushButton_2"));
        pushButton_2->setGeometry(QRect(185, 235, 140, 30));
        pushButton_2->setFont(font2);
        label = new QLabel(centralwidget);
        label->setObjectName(QString::fromUtf8("label"));
        label->setGeometry(QRect(10, 240, 80, 20));
        label->setFont(font);
        StatusLED = new QLabel(centralwidget);
        StatusLED->setObjectName(QString::fromUtf8("StatusLED"));
        StatusLED->setGeometry(QRect(95, 240, 20, 20));
        StatusNum = new QLCDNumber(centralwidget);
        StatusNum->setObjectName(QString::fromUtf8("StatusNum"));
        StatusNum->setGeometry(QRect(130, 235, 40, 30));
        StatusNum->setDigitCount(2);
        StatusNum->setSegmentStyle(QLCDNumber::Filled);
        StatusNum->setProperty("intValue", QVariant(0));
        Controller->setCentralWidget(centralwidget);
        menubar = new QMenuBar(Controller);
        menubar->setObjectName(QString::fromUtf8("menubar"));
        menubar->setGeometry(QRect(0, 0, 720, 23));
        Controller->setMenuBar(menubar);
        statusbar = new QStatusBar(Controller);
        statusbar->setObjectName(QString::fromUtf8("statusbar"));
        Controller->setStatusBar(statusbar);

        retranslateUi(Controller);

        QMetaObject::connectSlotsByName(Controller);
    } // setupUi

    void retranslateUi(QMainWindow *Controller)
    {
        Controller->setWindowTitle(QApplication::translate("Controller", "Controller", nullptr));
        groupBox->setTitle(QApplication::translate("Controller", "\346\216\247\344\273\266\346\214\211\351\222\256", nullptr));
        pushButton->setText(QApplication::translate("Controller", "Link Start !", nullptr));
        pushButton_3->setText(QApplication::translate("Controller", "\345\274\200\345\247\213\344\275\234\344\270\232", nullptr));
        pushButton_4->setText(QApplication::translate("Controller", "\345\201\234\346\255\242\344\275\234\344\270\232", nullptr));
        groupBox_2->setTitle(QApplication::translate("Controller", "\344\275\234\344\270\232\350\256\276\347\275\256", nullptr));
        LoadTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_5->setText(QApplication::translate("Controller", "\346\243\200\346\265\213\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        CheckTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        ArriveTime->setPrefix(QString());
        ArriveTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_2->setText(QApplication::translate("Controller", "\345\271\263\345\235\207\345\206\260\347\256\261\345\210\260\350\276\276\346\227\266\351\227\264\351\227\264\351\232\224\357\274\232", nullptr));
        label_3->setText(QApplication::translate("Controller", "\345\206\260\347\256\261\346\257\224\344\276\213\357\274\232", nullptr));
        Good->setSuffix(QString());
        DisassembleTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        RemitTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_8->setText(QApplication::translate("Controller", "\345\216\213\347\274\251\346\234\272\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        CompressorTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_9->setText(QApplication::translate("Controller", "\345\205\266\345\256\203\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        OtherTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        RepairTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_11->setText(QApplication::translate("Controller", "\346\270\205\346\264\227\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        CleanTime->setSuffix(QApplication::translate("Controller", " s", nullptr));
        label_4->setText(QApplication::translate("Controller", "\345\217\211\350\275\246\344\270\212\344\270\213\350\264\247\351\200\237\345\272\246\357\274\232", nullptr));
        label_6->setText(QApplication::translate("Controller", "\346\213\206\345\215\270\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        label_7->setText(QApplication::translate("Controller", "\346\261\207\346\224\276\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        label_10->setText(QApplication::translate("Controller", "\344\277\256\347\220\206\345\267\245\344\275\234\345\217\260\344\275\234\344\270\232\346\227\266\351\227\264\357\274\232", nullptr));
        label_12->setText(QApplication::translate("Controller", "\345\217\257\345\206\215\344\275\277\347\224\250", nullptr));
        label_13->setText(QApplication::translate("Controller", ":\344\270\215\345\217\257\345\206\215\344\275\277\347\224\250", nullptr));
        Bad->setSuffix(QString());
        pushButton_2->setText(QApplication::translate("Controller", "\346\270\205\351\231\244\347\212\266\346\200\201\350\276\223\345\207\272", nullptr));
        label->setText(QApplication::translate("Controller", "\347\212\266\346\200\201\344\277\241\346\201\257\357\274\232", nullptr));
        StatusLED->setText(QApplication::translate("Controller", "LED", nullptr));
    } // retranslateUi

};

namespace Ui {
    class Controller: public Ui_Controller {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_CONTROLLER_H
