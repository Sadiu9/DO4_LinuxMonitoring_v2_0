delelteFromLog() {
    mapfile -t lines < "$filename"

    for l in "${lines[@]}"; do
        rm -rf "$l"
    done
}