#!/bin/bash
# echo $(( RANDOM % 100 + 1 ))

# folders=()
# folderNum=0
# for path in /*; do
#     if [[ ! $path == *bin* ]]; then
#         folders+=("$path")
#         folderNum=$((folderNum + 1))
#     fi
# done
# echo $folderNum
# echo ${folders[$RANDOM % 19 +1]}

# while [[ $(echo "$folderNum > 1" | bc) -eq 1 ]]; do 
#     echo $folderNum
#     folderNum=$((folderNum - 1))
# done

freeSpace=$(df / -h | grep / | awk '{ print $2 }')
freeSpace=${freeSpace:0:-1}

while [[ $(echo "$freeSpace > 1" | bc) -eq 1 ]]; do
    freeSpace=$(df / -h | grep / | awk '{ print $2 }')
    freeSpace=${freeSpace:0:-1}
    echo 1
done