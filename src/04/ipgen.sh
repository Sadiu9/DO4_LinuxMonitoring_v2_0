ipgen() {
    ip=''
    for ((i = 0; i < 4; i++)); do 
        octet=$((1 + RANDOM % 255))
        ip+=$octet.
    done 
    ip="${ip:0:-1}"
    echo $ip
}