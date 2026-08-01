delelteFromLog() {
    mapfile -t lines < "$filename"

    for l in "${lines[@]}"; do
        rm -rf "$(echo "$l" | awk '{print $1}')"
    done
}