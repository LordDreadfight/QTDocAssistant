// 23.06.23 (dd.mm.yy) by Beta
#include "consolehandler.h"
#include <QDebug>


ConsoleHandler* ConsoleHandler::m_instance = nullptr;

ConsoleHandler::ConsoleHandler(QObject *parent) : QObject(parent)
{
    m_instance = this;
    qInstallMessageHandler(messageHandler);
}

ConsoleHandler* ConsoleHandler::instance()
{
    return m_instance;
}
void ConsoleHandler::messageHandler(QtMsgType type, const QMessageLogContext &context, const QString &msg)
{
    Q_UNUSED(type)
    Q_UNUSED(context)
    emit instance()->messageReceived(msg);
}
