dir=$1
cd $dir
lastChar="${3: -1}"
dirName=$3
datenow=$(date "+%d%m%y")

while [[ ${#dirName} -lt 4 ]]; do
    dirName+="$lastChar"
done

for ((i = 0; i<$2; i++)); do
    mkFile $filename $extention $4 $6
    mkdir $dirName\_$datenow
    cd $dirName\_$datenow
    dirName+="$lastChar"
done

mkFile $filename $extention $4 $6