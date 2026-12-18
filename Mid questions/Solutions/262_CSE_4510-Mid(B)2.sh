n=$#
for (( i = n; i > 0; i--))
do
    echo "${!i}"
done

path=$1

nr=0
ns=0
for f in "$path"/*
do
    if [[ -f "$f" ]]
    then
        (( nr++ ))
    fi
    if [[ -d "$f" ]]
    then
        (( ns++ ))
    fi
done

echo -e "Readable ${nr}\nSub directories: ${ns}"