#include "controller.h"
#include "ui_controller.h"

Controller::Controller(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::Controller)
{
    ui->setupUi(this);
    this->setWindowIcon(QIcon(":/img/icon.png"));
    setLED(ui->StatusLED, 4, 20);
}

Controller::~Controller()
{
    delete ui;
}


void Controller::on_pushButton_clicked()
{
    tcp_server_ = new QTcpServer(this);

    int port = 9988;

    if(!tcp_server_->listen(QHostAddress::LocalHost, port)) {
        if (status_ == 0) {
            status_ = -1;
        } else {
            old_status_ = status_;
            status_ = -2;
        }
    } else {
        status_ = 1;
        QObject::connect(tcp_server_, SIGNAL(newConnection()), this, SLOT(server_new_connection()));
    }

    update_status_msg();
    ui->Status->setText(status_msg_);
}

void Controller::update_status_msg() {
    switch (status_) {
        case 0: {
            setLED(ui->StatusLED, 0, 20);
            break;
        }
        case 1: {
            setLED(ui->StatusLED, 0, 20);
            status_msg_ += "Socket服务器端监听启动......\n" ;
            break;
        }
        case 2: {
            setLED(ui->StatusLED, 2, 20);
            status_msg_ += "客户端连接接收成功\n";
            break;
        }
        case 3: {
            setLED(ui->StatusLED, 2, 20);
            status_msg_ += "作业开始......\n";
            break;
        }
        case 4: {
            setLED(ui->StatusLED, 2, 20);
            status_msg_ += "作业停止\n";
            status_ = 2;
            break;
        }
        case -1: {
            setLED(ui->StatusLED, 1, 20);
            status_msg_ += "Socket服务器端监听失败！\n";
            break;
        }
        case -2: {
            setLED(ui->StatusLED, 3, 20);
            status_msg_ += "Socket服务器端正在监听，请勿重复连接！\n";
            status_ = old_status_;
            break;
        }
        case -3: {
            setLED(ui->StatusLED, 1, 20);
            status_msg_ += "未正确获取客户端连接！\n";
            break;
        }
        case -4: {
            setLED(ui->StatusLED, 3, 20);
            status_msg_ += "未正确接收数据！\n";
            status_ = old_status_;
            break;
        }
        case -5: {
            setLED(ui->StatusLED, 3, 20);
            status_msg_ += "服务端发送数据失败！\n";
            status_ = old_status_;
            break;
        }
        default: {
            break;
        }
    }
}

void Controller::on_pushButton_2_clicked()
{
    status_msg_ = "";
    ui->Status->clear();
}

void Controller::server_new_connection() {
    tcp_socket_ = tcp_server_->nextPendingConnection();
    if(!tcp_socket_) {
        status_ = -3;
    } else {
        status_ = 2;
        QObject::connect(tcp_socket_, SIGNAL(readyRead()), this, SLOT(server_read_data()));
        QObject::connect(tcp_socket_, SIGNAL(disconnected()), this, SLOT(server_dis_connection()));
    }

    update_status_msg();
    ui->Status->setText(status_msg_);
}

void Controller::server_read_data() {
    char buffer[1024] = {0};
    tcp_socket_->read(buffer, 1024);
    if (strlen(buffer) > 0) {
        QString receive_data = buffer;
        status_msg_ += receive_data;
    } else {
        old_status_ = status_;
        status_ = -4;
        update_status_msg();
    }

    ui->Status->setText(status_msg_);
}

void Controller::server_dis_connection() {
    status_msg_ += "与客户端连接断开！\n";
    ui->Status->setText(status_msg_);
    status_ = 1;
    update_status_msg();
    ui->Status->setText(status_msg_);
    set_controller_enabled(true);
}

void Controller::on_pushButton_3_clicked()
{
    if (status_ == 3) {
        status_msg_ += "已开始作业，请勿重复操作！\n";
        ui->Status->setText(status_msg_);
        return;
    }

    if (status_ != 2) {
        status_msg_ += "请确认通信已接通后再操作！\n";
        ui->Status->setText(status_msg_);
        return;
    }

    set_controller_enabled(false);

    QString arrive_time = "A" + QString::number(ui->ArriveTime->value());
    QString good = "B" + QString::number(ui->Good->value());
    QString bad = "C" + QString::number(ui->Bad->value());
    QString load_time = "D" + QString::number(ui->LoadTime->value());
    QString check_time = "E" + QString::number(ui->CheckTime->value());
    QString disassemble_time = "F" + QString::number(ui->DisassembleTime->value());
    QString remit_time = "G" + QString::number(ui->RemitTime->value());
    QString compressor_time = "H" + QString::number(ui->CompressorTime->value());
    QString other_time = "I" + QString::number(ui->OtherTime->value());
    QString repair_time = "J" + QString::number(ui->RepairTime->value());
    QString clean_time = "K" + QString::number(ui->CleanTime->value());

    strcat_s(send_msg_, arrive_time.toStdString().c_str());
    strcat_s(send_msg_, good.toStdString().c_str());
    strcat_s(send_msg_, bad.toStdString().c_str());
    strcat_s(send_msg_, load_time.toStdString().c_str());
    strcat_s(send_msg_, check_time.toStdString().c_str());
    strcat_s(send_msg_, disassemble_time.toStdString().c_str());
    strcat_s(send_msg_, remit_time.toStdString().c_str());
    strcat_s(send_msg_, compressor_time.toStdString().c_str());
    strcat_s(send_msg_, other_time.toStdString().c_str());
    strcat_s(send_msg_, repair_time.toStdString().c_str());
    strcat_s(send_msg_, clean_time.toStdString().c_str());


    if(!tcp_socket_) {
        status_ = -3;
    } else {
        if (-1 == tcp_socket_->write(send_msg_, strlen(send_msg_)))
        {
            old_status_ = status_;
            status_ = -5;
        } else {
            status_ = 3;
        }
    }

    update_status_msg();
    ui->Status->setText(status_msg_);
    strcpy_s(send_msg_, 0);
}


void Controller::on_pushButton_4_clicked()
{
    if (status_ != 3) {
        status_msg_ += "请确认正在作业中再操作！\n";
        ui->Status->setText(status_msg_);
        return;
    }

    set_controller_enabled(true);

    QString stop = "S";
    strcat_s(send_msg_, stop.toStdString().c_str());

    if(!tcp_socket_) {
        status_ = -3;
    } else {
        if (-1 == tcp_socket_->write(send_msg_, strlen(send_msg_)))
        {
            old_status_ = status_;
            status_ = -5;
        } else {
            status_ = 4;
        }
    }

    update_status_msg();
    ui->Status->setText(status_msg_);
    strcpy_s(send_msg_, 0);
}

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
    ui->RepairTime->setEnabled(enabled);
    ui->CleanTime->setEnabled(enabled);
}

void Controller::setLED(QLabel* label, int color, int size)
{
    // 将label中的文字清空
    label->setText("");
    // 先设置矩形大小
    // 如果ui界面设置的label大小比最小宽度和高度小，矩形将被设置为最小宽度和最小高度；
    // 如果ui界面设置的label大小比最小宽度和高度大，矩形将被设置为最大宽度和最大高度；
    QString min_width = QString("min-width: %1px;").arg(size);              // 最小宽度：size
    QString min_height = QString("min-height: %1px;").arg(size);            // 最小高度：size
    QString max_width = QString("max-width: %1px;").arg(size);              // 最小宽度：size
    QString max_height = QString("max-height: %1px;").arg(size);            // 最小高度：size
    // 再设置边界形状及边框
    QString border_radius = QString("border-radius: %1px;").arg(size/2);    // 边框是圆角，半径为size/2
    QString border = QString("border:1px solid black;");                    // 边框为1px黑色
    // 最后设置背景颜色
    QString background = "background-color:";
    switch (color) {
        case 0:
            background += "rgb(100,181,246)";
            break;
        case 1:
            background += "rgb(255,82,82)";
            break;
        case 2:
            background += "rgb(0,230,118)";
            break;
        case 3:
            background += "rgb(255,213,79)";
            break;
        case 4:
            background += "rgb(255,255,255,0)";
            break;
        default:
            break;
    }

    const QString SheetStyle = min_width + min_height + max_width + max_height + border_radius + border + background;
    label->setStyleSheet(SheetStyle);
    ui->StatusNum->display(status_);
}
