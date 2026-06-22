#!/bin/bash

source ./ipgen.sh
codes=(200 201 400 401 403 404 500 501 502 503)
#200 - ok
#201 - Created (сервер успешно обработал запрос клиента, и в результате этого действия был создан новый ресурс)
#400 - Bad Request (неверный запрос)
#401 - Unauthorized (не авторизован) означает, что сервер не может идентифицировать пользователя
#403 - Forbidden - сервер понял запрос, но отказывается его выполнять, так как у пользователя нет прав доступа к запрашиваемому ресурсу
#404 - Not Found - сервер найден, но запрашиваемый файл отсутствует
#500 - (Internal Server Error) — на сервере произошел неожиданный сбой, и он не может выполнить запрос.
#501 - Not Implemented / «Не реализовано» - означает, что сервер понял ваш запрос, но не поддерживает функционал, необходимый для его обработки.
#502 - Bad Gateway — один сервер (шлюз или прокси) получил недействительный ответ от другого сервера (вышестоящего).
#503 - Service Unavailable означает, что сервер временно не может обработать запрос из-за технических работ, перегрузки трафиком или сбоев в работе скриптов.
methods=("GET" "POST" "PUT" "PATCH" "DELETE")
request="/index.html HTTP/1.1"
user_agent=("Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:125.0) Gecko/20100101 Firefox/125.0" "Mozilla/5.0 (X11; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 OPR/110.0.0.0" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 OPR/110.0.0.0" "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_4_1) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Safari/605.1.15" "Mozilla/5.0 (Windows NT 10.0; WOW64; Trident/7.0; rv:11.0) like Gecko" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.2478.97"     "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.2478.97" "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)" "Mozilla/5.0 (compatible; YandexBot/3.0; +http://yandex.com/bots)" "curl/8.5.0" "Wget/1.21.4" "python-requests/2.31.0")
startTime=1782117364
day=86400

for ((n=1; n<6; n++)){
    touch log$n.txt
    for((i=0; i<100+RANDOM%1000; i++)){
        datetime=$(date --date="@$startTime" "+%d/%b/%Y:%H:%M:%S %z")
        echo $(ipgen) - - [$datetime] \"${methods[RANDOM % 5]} $request\" ${codes[RANDOM % 10]} 4096 "https://google.com" \"${user_agent[RANDOM % 15]}\" >> log$n.txt
        startTime=$((startTime + 100))
    }
    startTime=1782117364
    startTime=$((startTime + 86400 * n))
}
