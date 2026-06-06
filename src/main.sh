#!/bin/bash

source ./mkfile.sh

# Абсолютный путь
if [[ ! -d "$1" ]]; then
    echo "Invalid path"
    exit 1
fi

# Коллиество вложенных папок
if [[ "$2" =~ [a-z] || "$2" -lt "0" ]]; then
    echo "Invalid parameter"
    exit 1
fi

#Список букв английского алфавита (не более 7)
if [[ $3 =~ [0-9] ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ ${#3} -gt 7 || ${#3} -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

#Колличество файлов в каждой папке
if [[ "$4" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

#Список букв используемых в названии файла и расширений (не более 7 и не менее 3)
# проверка на отсутствие чисел
if [[ $5 =~ [0-9] ]]; then
    echo "Invalid parameter"
    exit 1
fi

filename=$(awk -F '\\.' '{print $1}' <<< "$5")
extention=$(awk -F '\\.' '{print $2}' <<< "$5")

#проверка на наличие точки
if [[ ! "$5" =~ "." ]]; then
    echo "Invalid parameter"
    exit 1
else
    
    if [[ ${#filename} -gt 7 ]]; then
        echo "Invalid filename"
    elif [[ ${#extention} -gt 3 ]]; then
        echo "Invalid file extention"
    fi
fi

#Размер файлов в кб не болле 100
if [[ "$6" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ "$6" -gt 100 || "$6" -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ "$2" -gt "0" ]]; then
    source ./dir.sh
fi

cd $dir