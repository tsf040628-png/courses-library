#ifndef CONTROLLER_H
#define CONTROLLER_H

// 导入 Qt 的相关头文件
#include <QMainWindow>    // QMainWindow 是 Qt 提供的一个基础窗口类，提供了窗口的基本功能。
#include <QTcpServer>     // 用于创建 TCP 服务器，处理客户端连接。
#include <QTcpSocket>     // 用于处理与客户端的 TCP 套接字通信。
#include <QLabel>         // QLabel 控件用于显示文本和图片等。

QT_BEGIN_NAMESPACE
namespace Ui { class Controller; }  // 通过 UI 类来管理界面设计
QT_END_NAMESPACE

// Controller 类是主窗口类，继承自 QMainWindow
class Controller : public QMainWindow
{
    Q_OBJECT  // 这是 Qt 的元对象系统宏，支持信号与槽机制

public:
    // 构造函数，初始化 Controller 类的实例
    Controller(QWidget *parent = nullptr);
    // 析构函数，销毁 Controller 类的实例
    ~Controller();

private slots:
    // 按钮点击事件：启动 TCP 服务器
    void on_pushButton_clicked();
    // 按钮点击事件：清除状态信息
    void on_pushButton_2_clicked();
    // 服务器处理新的客户端连接
    void server_new_connection();
    // 读取客户端发送的数据
    void server_read_data();
    // 处理客户端断开连接的情况
    void server_dis_connection();
    // 按钮点击事件：开始作业
    void on_pushButton_3_clicked();
    // 按钮点击事件：停止作业
    void on_pushButton_4_clicked();

private:
    // 更新状态信息和 LED 状态
    void update_status_msg();
    // 设置控制器各个控件的启用/禁用状态
    void set_controller_enabled(bool enabled);
    // 设置 LED 的显示状态
    void setLED(QLabel* label, int color, int size);

    // UI 对象，管理界面控件
    Ui::Controller *ui;
    // TCP 服务器对象，用于监听客户端连接
    QTcpServer *tcp_server_;
    // TCP 套接字对象，用于与客户端进行数据交换
    QTcpSocket *tcp_socket_;
    // 保存上一次的状态，用于恢复状态
    int old_status_ = 0;
    // 当前的状态，表示服务器的运行状态
    int status_ = 0;
    // 状态信息字符串，显示在界面上
    QString status_msg_;
    // 发送的数据缓冲区
    char send_msg_[1024] = {0};
};

#endif // CONTROLLER_H
