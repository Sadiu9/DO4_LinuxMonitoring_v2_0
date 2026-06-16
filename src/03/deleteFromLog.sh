delelteFromLog() {
    mapfile -t lines < "log.log"

    for l in "${lines[@]}"; do
        rm -rf "$l" | awk '{print $1}'
    done
}