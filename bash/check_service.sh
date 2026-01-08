#!/bin/bash

SERVICE="nginx"

case "$1" in
  status)
    systemctl status $SERVICE
    ;;
  start)
    sudo systemctl start $SERVICE
    echo "Сервис $SERVICE запущен"
    ;;
  stop)
    sudo systemctl stop $SERVICE
    echo "Сервис $SERVICE остановлен"
    ;;
  restart)
    sudo systemctl restart $SERVICE
    echo "Сервис $SERVICE перезапущен"
    ;;
  *)
    echo "Использование: $0 {start|stop|restart|status}"
    ;;
esac

