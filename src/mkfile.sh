mkFile() {
    local filename=$1
    local extention=$2
    local cnt=$3
    local size=${4}K
    local datenow=$(date "+%d%m%y")
    
    lastCharFilename="${filename: -1}"

    while [[ ${#filename} -lt 4 ]]; do
        filename+=$lastCharFilename
    done

    for ((j = 0; j<cnt; j++)); do
        fallocate -l $size $filename\_$datenow.$extention
        filename+=$lastCharFilename
    done
}