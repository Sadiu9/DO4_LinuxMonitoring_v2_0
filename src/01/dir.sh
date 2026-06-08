cd $dir
lastChar="${foldersLetters: -1}"
dirName=$foldersLetters
datenow=$(date "+%d%m%y")
while [[ ${#dirName} -lt 4 ]]; do
    dirName+="$lastChar"
done

touch log.log

mkFolders $dir $dirName -1 
