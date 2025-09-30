# Скрипт на bash для мониторинга процесса test в среде linux

## Описание скрипта

Скрипт отвечает следующим требованиям:
1. Запускается при запуске системы (написан юнит systemd в дополнение к скрипту)
2. Отрабатывает каждую минуту
3. Если процесс запущен, то стучится по https на https://test.com/monitoring/test/api
4. Если процесс был перезапущен, пишет в лог /var/log/monitoring.log 
(если процесс не запущен, то ничего не делает)
5. Если сервер мониторинга недоступен, тоже пишет в лог.

## Запуск скрипта

1. Замените в файле monitor-test.service ```username``` на реальное имя пользователя.
2. Создайте файлы и скопируйте в них содержимое соответствующих файлов репозитория:
```
sudo nano /usr/local/bin/monitor-test.sh    
sudo nano /etc/systemd/system/monitor-test.service   
sudo nano /etc/systemd/system/monitor-test.timer
```
3. Сделайте скрипт исполняемым:
```
sudo chmod +x /usr/local/bin/monitor-test.sh
```
4. Запустите таймер:
```
sudo systemctl daemon-reload
sudo systemctl enable --now monitor-test.timer
```
5. Через несколько минут проверьте лог.
```
tail -f /var/log/monitoring.log
```

## Примечания
Скрипт протестирован на WSL2 (Ubuntu 24.04) и совместим с обычной Ubuntu.   
