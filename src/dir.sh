dir=$1
cd $dir
lastChar="${3: -1}"
mkdir $3
cd $3
dir+="/$3"
dirName=$3
for ((i = 1; i<$2; i++)); do
    dirName+="$lastChar"
    mkdir $dirName
    cd $dirName
done