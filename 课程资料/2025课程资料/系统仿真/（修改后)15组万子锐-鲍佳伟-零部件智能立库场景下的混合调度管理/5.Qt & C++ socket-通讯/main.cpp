#include "controller.h"  // 导入你自定义的窗口类，控制界面的显示

#include <QApplication>  // 导入 Qt 用来管理整个程序的类

// 这是程序的起点，从这里开始运行
int main(int argc, char *argv[])
{
    // 创建一个应用程序对象，负责程序的启动和管理
    QApplication a(argc, argv);

    // 创建一个 Controller 窗口对象，Controller 就是你自己定义的窗口
    Controller w;

    // 显示这个窗口
    w.show();

    // 进入程序的主循环，程序会在这里等着用户操作
    return a.exec();
}
