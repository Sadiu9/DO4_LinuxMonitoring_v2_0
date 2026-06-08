#!/bin/bash

source ./mkfile.sh
source ./mkfolders.sh

# Абсолютный путь
if [[ ! -d "$1" ]]; then
    echo "Invalid path"
    exit 1
fi

dir=$1

# Коллиество вложенных папок
if [[ "$2" =~ [a-z] || "$2" -lt "0" ]]; then
    echo "Invalid parameter"
    exit 1
fi

foldersCount=$2

#Список букв английского алфавита (не более 7)

if [[ $3 =~ [0-9] ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ ${#3} -gt 7 || ${#3} -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

foldersLetters=$3
#Колличество файлов в каждой папке
if [[ "$4" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

filesCount=$4

#Список букв используемых в названии файла и расширений (не более 7 и не менее 3)
# проверка на отсутствие чисел
if [[ $5 =~ [0-9] ]]; then
    echo "Invalid parameter"
    exit 1
fi

#проверка на наличие точки
if [[ ! "$5" =~ "." ]]; then
    echo "Invalid parameter"
    exit 1
else

filename=$(awk -F '\\.' '{print $1}' <<< "$5")
extention=$(awk -F '\\.' '{print $2}' <<< "$5")
    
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

fileSize=$6

if [[ "$6" -gt 100 || "$6" -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ "$2" -gt "0" ]]; then
    source ./dir.sh
fi