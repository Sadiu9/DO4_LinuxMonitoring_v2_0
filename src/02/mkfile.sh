mkFile() {
    local dirPath=$1
    local baseName=$2
    local ext=$3
    local cnt=$4
    local sizeMb=$5
    local size="${sizeMb}M"
    local datenow=$(date "+%d%m%y")
    local lastChar="${baseName: -1}"
    local name="$baseName"

    while [[ ${#name} -lt 4 ]]; do
        name+="$lastChar"
    done

    for ((j=0; j<cnt; j++)); do
        local fullPath="${dirPath}/${name}_${datenow}.${ext}"

        if [[ ! -f "$fullPath" ]]; then
	    local freeSpace=$(df -h / --block-size=1M | grep / | awk '{ print $4 }')
            if [[ $(echo "$freeSpace <= 1024" | bc) -eq 1 ]]; then
                local timeEnd=$(date "+%H:%M:%S")
                echo "Time start: $timeStart"
                echo "Time end: $timeEnd"
                echo "Time start: $timeStart" >> log.log
                echo "Time end: $timeEnd" >> log.log
		    echo "Work for $SECONDS sec" >> log.log
                echo "Work for $SECONDS sec"
                exit 1
            fi
            fallocate -l "$size" "$fullPath" && \
            echo "$fullPath $(date +%D) ${sizeMb}MB" >> log.log
        fi
        
        name+="$lastChar"
    done
}
