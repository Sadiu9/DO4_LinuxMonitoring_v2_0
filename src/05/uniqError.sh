uniqError() {
    awk '$9 ~ /^[45]/ && !seen[$0]++' $filename
}