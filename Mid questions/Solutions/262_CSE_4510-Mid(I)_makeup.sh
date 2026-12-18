#!/usr/bin/env bash

nums=(12 7 19 4 8)
count=0

for num in ${!nums[@]}
do
    echo -n "${nums[num]}: ${num} "
    (( count += nums[num] ))
done

echo -e "\n${count}"

count_vowels() {
    word=${1^^}
    len=${#word}
    local count=0
    for (( i = 0; i < len; i++ ))
    do
        case ${word:i:1} in
            A | E | I | O | U)
            (( count++ ));;
        esac
    done
    echo "${count}"
}

count_vowels "Operating Systems"

if [[ -f "$1" && -r "$1" ]]
then
    echo "Words: $( wc -w < "$1" )"
    echo "Characters: $( wc -m < "$1" )"
else
    echo "File does not exist or is not a readable regular file."
    exit 1
fi