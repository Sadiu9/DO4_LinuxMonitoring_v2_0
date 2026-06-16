deleteByMask() {
    echo "Input mask: "
    read mask

    find / -name "$mask" -delete
}