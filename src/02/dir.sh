lastChar="${foldersLetters: -1}"
dirName=$foldersLetters
datenow=$(date "+%d%m%y")
while [[ ${#dirName} -lt 4 ]]; do
    dirName+="$lastChar"
done

folders=()
folderNum=0

for path in /*; do
    if [[ ! $path == *bin* ]]; then
        folders+=("$path")
        folderNum=$((folderNum + 1))
    fi
done

touch log.log

freeSpace=$(df -h / --block-size=G | grep / | awk '{ print $2 }')
freeSpace=${freeSpace:0:-1}

while [[ $(echo "$freeSpace > 1" | bc) -eq 1 ]]; do
    freeSpace=$(df / -h | grep / | awk '{ print $2 }')
    freeSpace=${freeSpace:0:-1}
    mkFolders $dir ${folders[ $RANDOM % folderNum +1 ]} 0
done
