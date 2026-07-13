uniq() {
    awk '!seen[$1]++' $filename
}