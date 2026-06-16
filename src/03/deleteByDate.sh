deleteByDate.sh() {
    echo "Print date in format YYYYY-MM-DD: "; 
    read date
    echo "Print time in format HH:MM:SS " 
    read time

    echo $date $time

    find / -newermt "$date $time" --delete
}