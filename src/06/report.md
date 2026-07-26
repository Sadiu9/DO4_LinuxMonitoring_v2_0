# Task 5

### Установка Goaccess

`sudo apt update && sudo apt install goaccess`

### Запускаем Goaccess

`goaccess log.txt`


![Запуск goaccess](image.png)
- запустили goaccess
- выбрали комбинированный формат с помощью стерелочек и пробела
- открыли дашборд нажатием клавиши пробел
![дашборд goaccess](image-1.png)
- дашборд goaccess

## Откроем goaccess dashboard в браузере

- С помощью комманды `goaccess log1.txt -o report.html --log-format=COMBINED` создадим html файл с веб интерфейсом 

- Открываем report.html в веб-браузере 
![alt text](image-2.png)