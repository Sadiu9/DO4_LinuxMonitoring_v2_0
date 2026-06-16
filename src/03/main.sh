#!/bin/bash

source ./deleteFromLog.sh

#Проверка параметра
if [[ "$1" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

case "$1" in 
    1)
        delelteFromLog
    ;;
    2)
        deleteByDate.sh
    ;;
    3)
        
    ;;
    *)
        echo "Invalid parameter"
        exit 1
    ;;
esac