uniqError() {
    awk '$9 ~ /^[45]/ && !seen[$1]++' $filename
}