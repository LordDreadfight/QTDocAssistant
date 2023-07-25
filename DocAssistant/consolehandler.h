// 23.06.23 (dd.mm.yy) by Beta
#ifndef CONSOLEHANDLER_H
#define CONSOLEHANDLER_H

#include <QObject>

class ConsoleHandler : public QObject
{
    Q_OBJECT
public:
    explicit ConsoleHandler(QObject *parent = nullptr);
    static void messageHandler(QtMsgType type, const QMessageLogContext &context, const QString &msg);
    static ConsoleHandler* instance();

signals:
    void messageReceived(const QString &msg);

private:
    static ConsoleHandler* m_instance;
};

#endif // CONSOLEHANDLER_H
