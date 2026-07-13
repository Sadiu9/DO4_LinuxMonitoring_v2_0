printByCode() {
    awk '$9 ~ /^[45]/' $filename
}