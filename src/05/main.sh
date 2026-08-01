#!/bin/bash

source ./printByCode.sh
source ./sortByCode.sh
source ./uniq.sh
source ./uniqError.sh

if [[ "$1" =~ [a-z] ]]; then
    echo "Invalid parameter"
    exit 1
fi

#Поменять параметр
filename="log5.txt"

case $1 in
    1)
        sortByCode
    ;;
    2)
        uniq
    ;;
    3)
        printByCode
    ;;
    4)
        uniqError
    ;;
    *)
    echo "Invalid paramether"
    exit 1
    ;;
esac