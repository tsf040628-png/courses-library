#include "controller.h"
#include "ui_controller.h"

// Controller 类的构造函数，初始化界面和状态
Controller::Controller(QWidget *parent)
    : QMainWindow(parent)  // 继承自 QMainWindow
    , ui(new Ui::Controller)  // 创建 ui 对象
{
    ui->setupUi(this);  // 设置界面
    this->setWindowIcon(QIcon(":/img/icon.png"));  // 设置窗口图标
    setLED(ui->StatusLED, 4, 20);  // 设置 LED 的状态（这里是初始的状态）
}

// Controller 类的析构函数，释放资源
Controller::~Controller()
{
    delete ui;  // 删除 ui 对象
}

// 按钮点击事件：启动 TCP 服务器
void Controller::on_pushButton_clicked()
{
    tcp_server_ = new QTcpServer(this);  // 创建一个 TCP 服务器对象

    int port = 9188;  // 设置端口号

    // 尝试启动服务器监听端口
    if(!tcp_server_->listen(QHostAddress::LocalHost, port)) {
        // 如果监听失败，根据不同状态显示不同信息
        if (status_ == 0) {
            status_ = -1;
        } else {
            old_status_ = status_;
            status_ = -2;
        }
    } else {
        status_ = 1;  // 启动成功，更新状态
        QObject::connect(tcp_server_, SIGNAL(newConnection()), this, SLOT(server_new_connection()));  // 连接新客户端
    }

    update_status_msg();  // 更新状态信息
    ui->Status->setText(status_msg_);  // 显示状态信息
}

// 更新状态信息和 LED 状态
void Controller::update_status_msg() {
    switch (status_) {
    case 0: {
        setLED(ui->StatusLED, 0, 20);  // 设置 LED 为初始状态
        break;
    }
    case 1: {
        setLED(ui->StatusLED, 0, 20);  // 设置 LED 为正常状态
        status_msg_ += "Socket服务器端监听启动......\n";  // 更新状态信息
        break;
    }
    case 2: {
        setLED(ui->StatusLED, 2, 20);  // 设置 LED 为连接成功状态
        status_msg_ += "客户端连接接收成功\n";  // 更新状态信息
        break;
    }
    case 3: {
        setLED(ui->StatusLED, 2, 20);  // 设置 LED 为作业开始状态
        status_msg_ += "更新开始......\n";  // 更新状态信息
        break;
    }
    case 4: {
        setLED(ui->StatusLED, 2, 20);  // 设置 LED 为作业停止状态
        status_msg_ += "参数修改开始\n";  // 更新状态信息
        status_ = 2;  // 恢复到连接成功状态
        break;
    }
    case -1: {
        setLED(ui->StatusLED, 1, 20);  // 设置 LED 为错误状态
        status_msg_ += "Socket服务器端监听失败！\n";  // 更新状态信息
        break;
    }
    case -2: {
        setLED(ui->StatusLED, 3, 20);  // 设置 LED 为警告状态
        status_msg_ += "Socket服务器端正在监听，请勿重复连接！\n";  // 更新状态信息
        status_ = old_status_;  // 恢复原状态
        break;
    }
    case -3: {
        setLED(ui->StatusLED, 1, 20);  // 设置 LED 为错误状态
        status_msg_ += "未和Flexsim连接！\n";  // 更新状态信息
        break;
    }
    case -4: {
        setLED(ui->StatusLED, 3, 20);  // 设置 LED 为警告状态
        status_msg_ += "未正确接收数据！\n";  // 更新状态信息
        status_ = old_status_;  // 恢复原状态
        break;
    }
    case -5: {
        setLED(ui->StatusLED, 3, 20);  // 设置 LED 为警告状态
        status_msg_ += "服务端发送数据失败！\n";  // 更新状态信息
        status_ = old_status_;  // 恢复原状态
        break;
    }
    default: {
        break;
    }
    }
}

// 清除状态信息
void Controller::on_pushButton_2_clicked()
{
    status_msg_ = "";  // 清空状态信息
    ui->Status->clear();  // 清空显示区域
}

// 处理新的客户端连接
void Controller::server_new_connection() {
    tcp_socket_ = tcp_server_->nextPendingConnection();  // 获取新的客户端连接
    if(!tcp_socket_) {
        status_ = -3;  // 获取连接失败
    } else {
        status_ = 2;  // 连接成功
        QObject::connect(tcp_socket_, SIGNAL(readyRead()), this, SLOT(server_read_data()));  // 读取数据
        QObject::connect(tcp_socket_, SIGNAL(disconnected()), this, SLOT(server_dis_connection()));  // 处理断开连接
    }

    update_status_msg();  // 更新状态
    ui->Status->setText(status_msg_);  // 显示状态信息
}

// 读取客户端发送的数据
void Controller::server_read_data() {
    char buffer[1024] = {0};  // 创建缓冲区
    tcp_socket_->read(buffer, 1024);  // 读取数据
    if (strlen(buffer) > 0) {  // 如果有数据
        QString receive_data = buffer;  // 转换为 QString
        status_msg_ += receive_data;  // 更新状态信息
    } else {  // 如果没有数据
        old_status_ = status_;
        status_ = -4;  // 更新为数据接收失败状态
        update_status_msg();
    }

    ui->Status->setText(status_msg_);  // 显示状态信息
}

// 客户端断开连接
void Controller::server_dis_connection() {
    status_msg_ += "与客户端连接断开！\n";  // 更新状态信息
    ui->Status->setText(status_msg_);  // 显示状态信息
    status_ = 1;  // 恢复到监听状态
    update_status_msg();  // 更新状态
    ui->Status->setText(status_msg_);  // 显示状态信息
    set_controller_enabled(true);  // 启用控制器
}

// 开始作业按钮点击事件
void Controller::on_pushButton_3_clicked()
{
    if (status_ == 3) {
        status_msg_ += "请勿重复操作更新！\n";  // 如果已经开始作业，提示用户
        ui->Status->setText(status_msg_);
        return;
    }

    if (status_ != 2) {
        status_msg_ += "请确认通信Flexsim已接通后再操作！\n";  // 如果没有正确连接，提示用户
        ui->Status->setText(status_msg_);
        return;
    }

    set_controller_enabled(false);  // 禁用控制器

    // 构建发送的消息内容
    QString arrive_time = "A" + QString::number(ui->ArriveTime->value());
    QString good = "B" + QString::number(ui->Good->value());
    QString bad = "C" + QString::number(ui->Bad->value());
    QString load_time = "D" + QString::number(ui->LoadTime->value());
    QString check_time = "E" + QString::number(ui->CheckTime->value());
    QString disassemble_time = "F" + QString::number(ui->DisassembleTime->value());
    QString remit_time = "G" + QString::number(ui->RemitTime->value());
    QString compressor_time = "H" + QString::number(ui->CompressorTime->value());
    QString other_time = "I" + QString::number(ui->OtherTime->value());
    // QString repair_time = "J" + QString::number(ui->RepairTime->value());
    // QString clean_time = "K" + QString::number(ui->CleanTime->value());

    // 拼接数据到消息发送缓冲区
    strcat_s(send_msg_, arrive_time.toStdString().c_str());
    strcat_s(send_msg_, good.toStdString().c_str());
    strcat_s(send_msg_, bad.toStdString().c_str());
    strcat_s(send_msg_, load_time.toStdString().c_str());
    strcat_s(send_msg_, check_time.toStdString().c_str());
    strcat_s(send_msg_, disassemble_time.toStdString().c_str());
    strcat_s(send_msg_, remit_time.toStdString().c_str());
    strcat_s(send_msg_, compressor_time.toStdString().c_str());
    strcat_s(send_msg_, other_time.toStdString().c_str());
    // strcat_s(send_msg_, repair_time.toStdString().c_str());
    // strcat_s(send_msg_, clean_time.toStdString().c_str());

    // 发送消息
    if(!tcp_socket_) {
        status_ = -3;
    } else {
        if (-1 == tcp_socket_->write(send_msg_, strlen(send_msg_))) {  // 发送失败
            old_status_ = status_;
            status_ = -5;
        } else {
            status_ = 3;  // 发送成功
        }
    }

    update_status_msg();  // 更新状态
    ui->Status->setText(status_msg_);  // 显示状态信息
    strcpy_s(send_msg_, 0);  // 清空发送消息缓冲区
}

// 停止作业按钮点击事件
void Controller::on_pushButton_4_clicked()
{
    if (status_ != 3) {
        status_msg_ += "请确认正在作业中再操作！\n";  // 如果不在作业状态，提示用户
        ui->Status->setText(status_msg_);
        return;
    }

    set_controller_enabled(true);  // 启用控制器

    QString stop = "S";  // 停止标识符
    strcat_s(send_msg_, stop.toStdString().c_str());  // 拼接停止指令

    // 发送停止消息
    if(!tcp_socket_) {
        status_ = -3;
    } else {
        if (-1 == tcp_socket_->write(send_msg_, strlen(send_msg_))) {  // 发送失败
            old_status_ = status_;
            status_ = -5;
        } else {
            status_ = 4;  // 停止成功
        }
    }

    update_status_msg();  // 更新状态
    ui->Status->setText(status_msg_);  // 显示状态信息
    strcpy_s(send_msg_, 0);  // 清空发送消息缓冲区
}

// 设置控制器各个控件是否可用
void Controller::set_controller_enabled(bool enabled) {
    ui->ArriveTime->setEnabled(enabled);
    ui->Good->setEnabled(enabled);
    ui->Bad->setEnabled(enabled);
    ui->LoadTime->setEnabled(enabled);
    ui->CheckTime->setEnabled(enabled);
    ui->DisassembleTime->setEnabled(enabled);
    ui->RemitTime->setEnabled(enabled);
    ui->CompressorTime->setEnabled(enabled);
    ui->OtherTime->setEnabled(enabled);
    // ui->RepairTime->setEnabled(enabled);
    // ui->CleanTime->setEnabled(enabled);
}

// 设置 LED 状态的样式
void Controller::setLED(QLabel* label, int color, int size)
{
    // 设置 LED 的外观（颜色、大小等）
    label->setText("");  // 清空文字
    QString min_width = QString("min-width: %1px;").arg(size);  // 设置最小宽度
    QString min_height = QString("min-height: %1px;").arg(size);  // 设置最小高度
    QString border_radius = QString("border-radius: %1px;").arg(size/2);  // 圆角
    QString background = "background-color:";
    switch (color) {
    case 0:
        background += "rgb(100,181,246)";  // 蓝色
        break;
    case 1:
        background += "rgb(255,82,82)";  // 红色
        break;
    case 2:
        background += "rgb(0,230,118)";  // 绿色
        break;
    case 3:
        background += "rgb(255,213,79)";  // 黄色
        break;
    case 4:
        background += "rgb(255,255,255,0)";  // 透明
        break;
    default:
        break;
    }
    const QString SheetStyle = min_width + min_height + border_radius + background;
    label->setStyleSheet(SheetStyle);  // 设置样式
    ui->StatusNum->display(status_);  // 显示状态
}
