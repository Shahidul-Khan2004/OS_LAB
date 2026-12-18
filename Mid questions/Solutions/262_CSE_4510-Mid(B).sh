#!/usr/bin/env bash

fruits=("Apple" "Mango" "Peach" "Tomato" "berry")

len=${#fruits[@]}

for (( i = len - 1; i >= 0; i-- ))
do
    echo "${i}: ${fruits[$i]}"
done

is_palindrome() {
    word=$1
    len="${#word}"
    for (( i = 0; i < len; i++ )) 
    do
        if [[ "${word:i:1}" != "${word:len - i - 1:1}" ]]
        then
            echo "No"
            return 1
        fi
    done
    echo "Yes"
}

is_palindrome "madam"

read file
wc -lwm "${file}"