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
            fallocate -l "$size" "$fullPath" && \
            echo "$fullPath $(date +%D) ${sizeMb}MB" >> log.log
        fi
        
        name+="$lastChar"
    done
}