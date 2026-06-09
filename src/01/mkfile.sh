mkFile() {
    local filename=$1
    local extention=$2
    local cnt=$3
    local size=${4}K
    local datenow=$(date "+%d%m%y")
    
    local lastCharFilename="${filename: -1}"
    
    local name=${filename##*/}
    while [[ ${#name} -lt 4 ]]; do
        filename+=$lastCharFilename
        name+=$lastCharFilename
    done

    for ((j = 0; j<cnt; j++)); do
        if [[ ! -f ${filename}\_${datenow}.${extention} ]]; then
            fallocate -l $size $filename\_$datenow.$extention
            echo ${filename}_${datenow}.$extention $(date +%D) ${size}>> log.log
        fi
        filename+=$lastCharFilename
    done
}