lastChar="${foldersLetters: -1}"
dirName=$foldersLetters
datenow=$(date "+%d%m%y")
while [[ ${#dirName} -lt 4 ]]; do
    dirName+="$lastChar"
done

folders=()
folderNum=0

for path in /* ; do
    if [[ ! $path == *bin* ]]; then
        folders+=("$path")
        folderNum=$((folderNum + 1))
    fi
done

touch log.log

freeSpace=$(df -h / --block-size=M | grep / | awk '{ print $4 }')
freeSpace=${freeSpace:0:-1}

while [[ $(echo "$freeSpace > 1024" | bc) -eq 1 ]]; do
    freeSpace=$(df / -h --block-size=M | grep / | awk '{ print $4 }')
    freeSpace=${freeSpace:0:-1}
    random_index=$(( RANDOM % folderNum ))
    target_path="${folders[$random_index]}"
    if [[ -w "$target_path" ]]; then
        mkFolders "$target_path" "$dirName" 0
    fi
done
