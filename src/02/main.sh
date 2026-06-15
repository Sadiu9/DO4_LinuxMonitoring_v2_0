#!/bin/bash

SECONDS=0
timeStart=$(date "+%H:%M:%S")
source ./mkfolders.sh
source ./mkfile.sh

#Список букв английского алфавита (не более 7)
if [[ $1 =~ [0-9] ]]; then
    echo "Invalid parameter (digits not allowed)"
    exit 1
fi

if [[ ${#1} -gt 7 || ${#1} -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

foldersLetters=$1

#Список букв используемых в названии файла и расширений (не более 7 и не менее 3)
# проверка на отсутствие чисел
if [[ $2 =~ [0-9] ]]; then
    echo "Invalid parameter"
    exit 1
fi

#проверка на наличие точки
if [[ ! "$2" =~ "." ]]; then
    echo "Invalid parameter"
    exit 1
else

filename=$(awk -F '\\.' '{print $1}' <<< "$2")
extention=$(awk -F '\\.' '{print $2}' <<< "$2")
    
    if [[ ${#filename} -gt 7 ]]; then
        echo "Invalid filename"
    elif [[ ${#extention} -gt 3 ]]; then
        echo "Invalid file extention"
    fi
fi

#Размер файлов в mb не болле 100
if [[ "$3" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

fileSize=$3

if [[ "$3" -gt 100 || "$3" -lt 0 ]]; then
    echo "Invalid parameter"
    exit 1
fi

if [[ "$3" -gt "0" ]]; then
    source ./dir.sh
fi