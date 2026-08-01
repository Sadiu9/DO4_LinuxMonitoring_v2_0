delelteFromLog() {
    mapfile -t lines < "$filename"

    for l in "${lines[@]}"; do
        rm -rf "$l" | awk '{print $1}'
    done
}