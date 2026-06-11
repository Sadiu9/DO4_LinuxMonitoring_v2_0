#!/bin/bash
# echo $(( RANDOM % 100 + 1 ))

folders=()
folderNum=0
for path in /*; do
    if [[ ! $path == *bin* ]]; then
        folders+=("$path")
        folderNum=$((folderNum + 1))
    fi
done
echo $folderNum
echo ${folders[$RANDOM % 19 +1]}