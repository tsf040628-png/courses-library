#ifndef CONTROLLER_H
#define CONTROLLER_H

#include <QMainWindow>
#include <QTcpServer>
#include <QTcpSocket>
#include <QLabel>

QT_BEGIN_NAMESPACE
namespace Ui { class Controller; }
QT_END_NAMESPACE

class Controller : public QMainWindow
{
    Q_OBJECT

public:
    Controller(QWidget *parent = nullptr);
    ~Controller();

private slots:
    void on_pushButton_clicked();

    void on_pushButton_2_clicked();

    void server_new_connection();

    void server_read_data();

    void server_dis_connection();

    void on_pushButton_3_clicked();

    void on_pushButton_4_clicked();

private:
    void update_status_msg();
    void set_controller_enabled(bool enabled);
    void setLED(QLabel* label, int color, int size);

    Ui::Controller *ui;
    QTcpServer *tcp_server_;
    QTcpSocket *tcp_socket_;
    int old_status_ = 0;
    int status_ = 0;
    QString status_msg_;
    char send_msg_[1024] = {0};
};

#endif // CONTROLLER_H
