# Task 7 Prometheus и Grafana

### Устанавливаем Prometheus

- скачиваем поледний релиз Prometheus из github через wget
- распаковываем архив с помощью `tar xvf prometheus-3.13.1.linux-amd64.tar.gz`
- заходим в распакованную папку и перемещаем prometheus в usr/bin/
- создаем директории /etc/prometheus/ и /etc/prometheus/data/
- создаем пользователя prometheus `useradd -rs /bin/false prometheus` (ключ -r используется для создания служебной учетной записи, ключ -s используетя для того чтоб стандартный терминал был /bin/false (/bin/false при запуске выдает код ошибки))
- меняем владельца файла /usr/bin/prometheus на prometheus `chown prometheus:prometheus /usr/bin/prometheus`
- меняем владельца директории /etc/prometheus/ `chown -R prometheus:prometheus /etc/prometheus/`
- Создаем демона для Prometheus `nano /etc/systemd/system/prometheus.service`
![alt text](image.png)
- Перезапускаем демонов с помощью `systemctl daemon-reload`
- Запускаем демона с помощью `systemctl start prometheus` (либо с помощью `systemctl enable prometheus` для запуска при старте системы)
- пробрасываем порт 9090 и в браузере заходим на 127.0.0.1:9090  
![alt text](image-1.png)

## Устанавливаем node_exprorter
- Скачиваем Node_exporter через wget с github
- Распаковываем с помощью tar -xvf
- Перемещаем Node_exporter в /usr/bin/
- Создаем пользователя node_exporter и делаем его владельцем файла /usr/bin/node_exporter
- Меняем /etc/prometheus/prometheus.yml , добавляем job: node_exporter
![alt text](image-2.png)
- Создаем демона для node_exporter
- Запускаем демон node_exporter
- Пробрасываем порт 9100 и открываем в браузере 127.0.0.1:9100
![alt text](image-3.png)

## Установка Grafana
- Скачать .deb файл с гитхаба
- Установить с помощью dpkg -i
- Запустить grafana-server daemon