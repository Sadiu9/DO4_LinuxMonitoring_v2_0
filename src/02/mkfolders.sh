mkFolders() {
    local path=$1
    local dirName=$2
    local depth=$3

    local filesCount=$(( RANDOM % 10 + 1 ))
    local foldersCount=$(( RANDOM % 10 + 1 ))

    local freeSpace=$(df -h / --block-size=M | grep / | awk '{ print $4 }')
    local freeSpace=${freeSpace:0:-1}
    
    echo $freeSpace

    if [[ $depth -gt $foldersCount ]]; then
        return
    fi

    if [[ $(echo "$freeSpace <= 1024" | bc) -eq 1 ]]; then
        local timeEnd=$(date "+%H:%M:%S")
        echo "Time start: $timeStart"
        echo "Time end: $timeEnd"
        echo "Time start: $timeStart" >> log.log
        echo "Time end: $timeEnd" >> log.log
        echo "Work for $SECONDS sec"
        exit 1
    fi

    local dirNameTmp=$dirName

    for ((i = 0; i<$foldersCount; i++)); do
        if [[ $depth -lt $foldersCount ]]; then
            if [[ ! -d ${path}/${dirNameTmp}\_$datenow ]]; then
                mkdir $path/$dirNameTmp\_$datenow
                echo ${path}/${dirNameTmp}\_${datenow} $(date +%D) >> log.log
                
            fi
        fi
        mkFile "$path" "$filename" "$extention" "$filesCount" "$fileSize"
        dirNameTmp+="$lastChar"
    done

    for f in $(find $path -mindepth 1 -type d); do
        mkFolders $f $dirName $((depth + 1)) 
    done
}
