#!/bin/bash

source ./deleteFromLog.sh
source ./deleteByMask.sh
source ./deleteFromLog.sh

#Проверка параметра
if [[ "$1" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

filename=log.log

case "$1" in 
    1)
        delelteFromLog
    ;;
    2)
        deleteByDate
    ;;
    3)
        deleteByMask
    ;;
    *)
        echo "Invalid parameter"
        exit 1
    ;;
esac