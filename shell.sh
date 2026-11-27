#!/usr/bin/env bash

# =============================================================================
# TOPIC 1: Hello World & Shebang
# =============================================================================
# The shebang (#!) on line 1 tells the OS which interpreter to use.
# #!/usr/bin/env bash  → portable (searches PATH for bash)
# #!/bin/bash          → hardcoded path (less portable)
#
# How to run a script:
#   bash shell_scripting_demo.sh
#   sh   shell_scripting_demo.sh
#   chmod +x shell_scripting_demo.sh && ./shell_scripting_demo.sh


# echo "Hello, World!"
# echo "Script name: $0"           # $0 = name of the script itself


# =============================================================================
# TOPIC 2: Variables
# =============================================================================

# Basic assignment — NO spaces around =
# name="Alice"
# age=25
# pi=3.14
# name="Bob"

# echo "Name : $name"
# echo "Age  : $age"
# echo "Pi   : $pi"

# Variable in a longer string (use curly braces to avoid ambiguity)
# prefix="user"
# echo "Username : ${prefix}_001"

# Read-only variable
# readonly MAX_SIZE=100
# # MAX_SIZE=200
# echo "Max size : $MAX_SIZE"

# Unset a variable
# temp="temporary"
# unset temp
# echo "After unset, temp='$temp'"   # prints nothing

# Environment variable (available to child processes)
# an environment variable is a named key-value pair that stores configuration information for the current shell session and is automatically inherited by any child processes or applications started from that shell

# export APP_ENV="production"
# echo "App env  : $APP_ENV"

# Special built-in variables
# echo "PID of current shell : $$"
# echo "Number of arguments  : $#"
# echo "All arguments        : $@"
# echo "Last exit code       : $?"


# =============================================================================
# TOPIC 3: Strings
# =============================================================================

# x="World"

# Single quotes → literal, NO substitution
# echo 'Hello $x'         # prints: Hello $x

# Double quotes → substitution happens
# echo "Hello $x"         # prints: Hello World

# String length
# str="Bash Scripting"

# echo "String        : $str"
# echo "Length        : ${#str}"

# Substring  ${var:start:length}
# echo "Substring(5,6): ${str:5:6}"

# String replacement
# sentence="I love cats and cats love me"
# echo "Original  : $sentence"
# echo "Replace 1st: ${sentence/cats/dogs}"
# echo "Replace all: ${sentence//cats/dogs}"

# Upper / lower case (bash 4+)
# word="hElLo"
# echo "Original : ${word}"
# echo "Upper : ${word^^}"
# echo "Lower : ${word,,}"

# Concatenation
# first="Hello"
# second=" World"
# combined="$first$second"
# echo "Concat: $combined"

# Check if string is empty / non-empty
# empty_str=""
# nonempty_str="hi"
# [[ -z "$empty_str"    ]] && echo "'empty_str' is empty"
# [[ -n "$nonempty_str" ]] && echo "'nonempty_str' is non-empty"

# String comparison
# s1="apple"
# s2="banana"
# [[ "$s1" == "$s2" ]] && echo "Equal" || echo "'$s1' != '$s2'"
# [[ "$s1" <  "$s2" ]] && echo "'$s1' comes before '$s2' lexicographically" || echo "'$s2' comes before '$s1' lexicographically"


# =============================================================================
# TOPIC 4: Command-Line Arguments
# =============================================================================
# Run as:  bash shell.sh arg1 arg2 arg3

# echo "Script name (\$0) : $0"
# echo "1st argument (\$1): ${1:-'(none provided)'}"
# echo "2nd argument (\$2): ${2:-'(none provided)'}"
# echo "3rd argument (\$3): ${3:-'(none provided)'}"
# echo "All args (\$@)    : $@"
# echo "Arg count (\$#)   : $#"

# Loop over all arguments
# echo "Iterating over all arguments:"
# for arg in "$@"; do
#     echo "  -> $arg"
# done

# Default value if argument not provided
# username="${1:-guest}"
# echo "Welcome, $username!"


# =============================================================================
# TOPIC 5: Arithmetic
# =============================================================================

# a=10
# b=3

# Method 1: $(( ))  — preferred
# echo "Addition       : $((a + b))"
# echo "Subtraction    : $((a - b))"
# echo "Multiplication : $((a * b))"
# echo "Division       : $((a / b))"   # integer division
# echo "Modulo         : $((a % b))"
# echo "Exponent       : $((a ** b))"

# Method 2: let
# let result=a*b
# echo "let result     : $result"

# Method 3: expr (spaces required around operators)
# result2=$(expr $a + $b)
# echo "expr result    : $result2"

# Increment / Decrement
# counter=5
# ((counter++))
# echo "After ++: $counter"
# ((counter--))
# echo "After --: $counter"
# ((counter += 10))
# echo "After +=10: $counter"

# Floating point → use bc
# pi=$(echo "scale=4; 22/7" | bc)
# pi=$(awk 'BEGIN { printf "%.4f", 22/7 }')
# pi=$(python3 -c "print(22/7)")
# echo "Pi (bc)   : $pi"


# =============================================================================
# TOPIC 6: Conditionals (if / elif / else)
# =============================================================================

# num=75

# Basic if-elif-else
# if [ $num -gt 100 ] 
# then
#     echo "$num is huge"
# elif [ $num -gt 50 ] 
# then
#     echo "$num is big"
# else
#     echo "$num is small"
# fi

# --- Numeric comparisons ---
# -eq  equal
# -ne  not equal
# -gt  greater than
# -ge  greater than or equal
# -lt  less than
# -le  less than or equal

# --- String comparisons (inside [[ ]]) ---
# color="blue"
# if [[ "$color" == "blue" ]]; then
#     echo "Color is blue"
# fi
# if [[ "$color" < "red" ]]; then
#     echo "$color comes before red"
# fi

# --- File tests ---
# file="/etc/hostname"
# if [[ -e "$file" ]]; then echo "$file exists"; fi
# if [[ -f "$file" ]]; then echo "$file is a regular file"; fi
# if [[ -d "/tmp" ]];  then echo "/tmp is a directory"; fi
# if [[ -r "$file" ]]; then echo "$file is readable"; fi
# if [[ -w "/tmp" ]];  then echo "/tmp is writable"; fi
# if [[ -x "/bin/bash" ]]; then echo "/bin/bash is executable"; fi
# if [[ -s "$file" ]]; then echo "$file is non-empty"; fi

# --- Logical operators inside [[ ]] ---
# x=15
# if [[ $x -gt 10 && $x -lt 20 ]]; then
#     echo "$x is between 10 and 20"
# fi

# if [[ $x -lt 5 || $x -gt 10 ]]; then
#     echo "$x is less than 5 OR greater than 10"
# fi

# --- [ vs [[ ] ---
# [ ]  → POSIX, portable, use -a/-o for AND/OR
# [[ ]] → Bash-specific, supports &&, ||, <, >, regex =~
# if [[ "hello123" =~ ^[a-z]+[0-9]+$ ]]; then
#     echo "String matches regex pattern"
# fi


# =============================================================================
# TOPIC 7: case Statement
# =============================================================================

# day="Monday"
# case "$day" in
#     Saturday|Sunday|Monday|Tuesday|Wednesday)
#         echo "$day is a weekday" ;;
#     Thursday|Friday)
#         echo "$day is a weekend" ;;
#     *)
#         echo "Unknown day" ;;
# esac

# # case with numbers
# score=85
# case $score in
#     9[0-9]|100) echo "Grade: A" ;;  // * ? [] allowed
#     8[0-9])     echo "Grade: B" ;;
#     7[0-9])     echo "Grade: C" ;;
#     *)          echo "Grade: F" ;;
# esac


# =============================================================================
# TOPIC 8: Loops — for
# =============================================================================

# 8a. Range of numbers
# echo "-- Range {1..5} --"
# for i in {1..5}; do
#     echo "  i = $i"
# done

# 8b. Range with step
# echo "-- Range {0..10..2} (step 2) --"
# for i in {0..10..2}; do
#     echo "  i = $i"
# done

# 8c. C-style for loop
# echo "-- C-style for --"
# for ((i=1; i<=5; i++)); do
#     echo "  i = $i"
# done

# 8d. List of strings
# echo "-- String list --"
# for fruit in apple banana cherry mango; do
#     echo "  Fruit: $fruit"
# done

# 8e. Array iteration
# echo "-- Array iteration --"
# colors=("red" "green" "blue" "yellow")
# for color in "${colors[@]}"; do        # ${colors[@]} → gives values: red green blue yellow
#     echo "  Color: $color"
# done

# 8f. Array with index
# echo "-- Array with index --"
# for i in "${!colors[@]}"; do           # ${!colors[@]} → gives indices: 0 1 2 3
#     echo "  colors[$i] = ${colors[$i]}"
# done

# 8g. Iterate over files in a directory
# echo "-- Files in /tmp (first 3) --"
# count=0
# for f in *; do
#     echo "  $f"
#     ((count++))
#     [[ $count -ge 3 ]] && break
# done

# 8h. Command substitution in for
# echo "-- Iterate over command output --"
# for user in $(echo "alice bob carol"); do
#     echo "  User: $user"
# done

# 8i. Nested loops
# echo "-- Multiplication table (3x3) --"
# for ((i=1; i<=3; i++)); do
#     for ((j=1; j<=3; j++)); do
#         printf "  %d×%d=%-3d" $i $j $((i*j))
#     done
#     echo ""
# done

# 8j. Loop with conditional
# echo "-- Numbers 1-20, flag >10 --"
# for i in {1..20}; do
#     if [ $i -gt 10 ]; then
#         echo "  $i → I'm big!"
#     else
#         echo "  $i"
#     fi
# done


# =============================================================================
# TOPIC 9: Loops — while
# =============================================================================

# 9a. Basic while loop
# echo "-- Count up --"
# num=0
# while [ $num -lt 5 ]; do
#     echo "  num = $num"
#     ((num++))
# done

# 9b.w hile with break
# echo "-- while with break --"
# n=0
# while true; do
#     echo "  n = $n"
#     ((n++))
#     [[ $n -ge 3 ]] && break
# done

# 9c. while with continue
# echo "-- while with continue (skip even) --"
# n=0
# while [ $n -lt 8 ]; do
#     ((n++))
#     [[ $((n % 2)) -eq 0 ]] && continue
#     echo "  odd: $n"
# done

# 9d. Read a file line by line
# echo "-- Read test.txt line by line --"
# while IFS= read -r line; do
#     echo "  Line: $line"
# done < test.txt

# 9e. Read user input in a loop (non-interactive demo)
# echo "-- Process piped input --"
# echo -e "one\ntwo\nthree" | while read -r item; do
#     echo "  Item: $item"
# done


# =============================================================================
# TOPIC 10: Loops — until
# =============================================================================

# until → runs WHILE condition is FALSE (opposite of while)
# echo "-- until loop --"
# count=0
# until [ $count -ge 3 ]; do
#     echo "  count = $count"
#     ((count++))
# done


# =============================================================================
# TOPIC 11: Functions
# =============================================================================

# 11a. Basic function
# greet() {
#     echo "Hello, $1!"
# }
# greet "World"
# greet "UIU"

# 11b. Function with multiple arguments
# add() {
#     local result=$(( $1 + $2 ))
#     echo "Sum of $1 and $2 = $result"
# }
# add 3 7

# 11c. Function with return value (exit code)
# is_even() {
#     if (( $1 % 2 == 0 )); then
#         return 0   # success / true
#     else
#         return 1   # failure / false
#     fi
# }
# is_even 4 && echo "4 is even" || echo "4 is odd"
# is_even 7 && echo "7 is even" || echo "7 is odd"

# 11d. Function returning a value via echo + command substitution
# square() {
#     echo $(( $1 * $1 ))
# }
# result=$(square 6)
# echo "Square of 6 = $result"

# 11e. Local variables (don't leak outside function)
# demo_scope() {
#     local local_var="I'm local"
#     global_var="I'm global"
#     echo "Inside function: local_var='$local_var'"
# }
# demo_scope
# echo "Outside function: local_var='$local_var'"   # empty
# echo "Outside function: global_var='$global_var'" # visible

# 11f. Recursive function
# factorial() {
#     if [ $1 -le 1 ]; then
#         echo 1
#     else
#         local prev=$(factorial $(( $1 - 1 )))
#         echo $(( $1 * prev ))
#     fi
# }
# echo "5! = $(factorial 5)"

# 11g. From slide — make_and_enter
# make_and_enter() {
#     mkdir -p "$1"
#     echo "Created directory: $1"
    # cd "$1"  # uncomment in real use; cd inside subshell won't affect parent
# }
# make_and_enter "/tmp/demo_shell_dir"


# =============================================================================
# TOPIC 12: Return Values & Exit Codes
# =============================================================================

# $? holds the exit code of the last command
# ls /tmp &> /dev/null
# echo "Exit code of 'ls /tmp': $?"

# ls /nonexistent_path_xyz &> /dev/null  
# echo "Exit code of 'ls /nonexistent': $?"

# true and false commands
# true;  echo "true  exit code: $?"
# false; echo "false exit code: $?"

# Conditional execution with && and ||
# echo "-- && (run if previous succeeded) --"
# true  && echo "  Ran because true succeeded"
# false && echo "  This won't print"

# echo "-- || (run if previous failed) --"
# false || echo "  Ran because false failed"
# true  || echo "  This won't print"

# Using $? in an if statement
# cat /etc/hostname > /dev/null 2>&1  # > /dev/null 2>&1 for discarding the stdout and stderr
# if [ $? -eq 0 ]; then
#     echo "/etc/hostname is readable (File exists!)"
# else
#     echo "File does not exist!"
# fi

# Explicit exit with a code
# check_positive() {
#     if [ "$1" -gt 0 ]; then
#         return 0
#     fi
#     return 1
# }
# check_positive 5 && echo "5 is positive" || echo "5 is not positive"
# check_positive -3 && echo "-3 is positive" || echo "-3 is not positive"


# =============================================================================
# TOPIC 13: Command Substitution
# =============================================================================
# Capture command output into a variable
# current_date=$(date +"%Y-%m-%d")
# echo "Today's date : $current_date"

# current_hour=$(date +"%H")
# echo "Current hour : $current_hour"

# Nested command substitution
# files_count=$(ls $(echo "/tmp") | wc -l)
# echo "Files in /tmp: $files_count"

# Use command output in a loop (from slide)
# echo "-- Files in /tmp via command substitution --"
# count=0
# for f in $(ls /tmp 2>/dev/null); do
#     echo "  $f"
#     ((count++))
#     [[ $count -ge 3 ]] && break
# done

# Command substitution in string
# echo "You are running bash version: $(bash --version | head -1)"

# Timely greeting (Slide Exercise 4)
# hour=$(date +%H)
# if   [ $hour -ge 5  ] && [ $hour -lt 12 ]; then
#     echo "Good morning!"
# elif [ $hour -ge 12 ] && [ $hour -lt 18 ]; then
#     echo "Good afternoon!"
# else
#     echo "Good night!"
# fi


# =============================================================================
# TOPIC 14: Arrays
# =============================================================================

# Declare and initialize
# fruits=("apple" "banana" "cherry" "date")

# Access single element
# echo "First fruit : ${fruits[0]}"
# echo "Third fruit : ${fruits[2]}"

# All elements
# echo "All fruits  : ${fruits[@]}"

# Number of elements
# echo "Count       : ${#fruits[@]}"

# Last element
# echo "Last        : ${fruits[-1]}"

# Slice (start at index 1, take 2 elements)
# echo "Slice [1..2]: ${fruits[@]:1:2}"

# Append element
# fruits+=("elderberry")
# echo "After append: ${fruits[@]}"

# Modify element
# fruits[1]="blueberry"
# echo "After modify: ${fruits[@]}"

# Unset an element
# unset fruits[2]
# echo "After unset : ${fruits[@]}"

# All indices
# echo "Indices     : ${!fruits[@]}"

# Associative array (dictionary) — bash 4+
# declare -A student
# student["name"]="Alice"
# student["grade"]="A"
# student["age"]=20
# echo "Student name : ${student[name]}"
# echo "Student keys : ${!student[@]}"
# echo "Student vals : ${student[@]}"


# =============================================================================
# TOPIC 15: Input / Output & Redirection
# =============================================================================

# echo vs printf
# echo "echo: simple output"
# printf "printf: formatted %s, number %d, float %.2f\n" "text" 42 3.14

# ----Read user input----
# Basic: read one line into a variable
# read name
# echo "Hello, $name"

# -p : show a prompt (no echo needed)
# read -p "Enter your name: " name

# -s : silent mode (for passwords; no echo is printed, so add a newline)
# read -s -p "Password: " pass
# echo

# -n N : read exactly N characters, no Enter needed
# read -n 1 -p "Continue? (y/n) " answer
# echo

# -t SEC : timeout after SEC seconds (exit status > 128 if it times out)
# read -t 5 -p "Quick, enter something: " reply || echo "Timed out"

# Default value if the user just presses Enter
# read -p "Enter city [Dhaka]: " city
# city=${city:-Dhaka}

# Read several values at once (split on whitespace)
# read -p "First and last name: " first last
# echo "First=$first Last=$last"

# Read into an array
# read -a words -p "Enter words: "
# echo "Got ${#words[@]} words, first is ${words[0]}"

# Redirect stdout to file
# echo "Writing to file..." > /tmp/demo_output.txt
# echo "Appending line"   >> /tmp/demo_output.txt
# echo "File contents:"
# cat /tmp/demo_output.txt

# Redirect stderr
# ls /nonexistent 2>/dev/null && echo "Found" || echo "Not found (stderr suppressed)"

# Redirect both stdout and stderr
# ls /tmp /nonexistent &>/tmp/demo_both.txt
# echo "Both stdout+stderr captured:"
# cat /tmp/demo_both.txt


# =============================================================================
# TOPIC 16: String Operations & Manipulation
# =============================================================================
# echo ""
# echo "=== TOPIC 16: String Operations ==="

# path="/home/alice/documents/report.txt"

# Strip leading/trailing whitespace
# padded="   hello   "
# trimmed=$(echo "$padded" | xargs)
# echo "Trimmed: '$trimmed'"

# Extract filename from path
# echo "Filename  : ${path##*/}"       # basename behavior

# Extract directory
# echo "Directory : ${path%/*}"        # dirname behavior

# Extract extension
# echo "Extension : ${path##*.}"

# Strip extension
# echo "No ext    : ${path%.*}"

# Default value if variable unset
# unset myvar
# echo "Default   : ${myvar:-'default_value'}"

# Assign default if unset
# echo "Assign default: ${myvar:='assigned_default'}"
# echo "myvar is now  : $myvar"

# sed for advanced replacement
# sentence="The quick brown fox"
# echo "$sentence" | sed 's/fox/cat/'


# =============================================================================
# TOPIC 17: Useful Patterns & Best Practices
# =============================================================================

# Strict mode (use at top of production scripts)
# set -euo pipefail
# -e  → exit on error
# -u  → error on undefined variable
# -o pipefail → pipe fails if any command fails

# Check if a command exists
# if command -v python3 &>/dev/null; then
#     echo "python3 is available: $(python3 --version)"
# else
#     echo "python3 not found"
# fi

# Trap for cleanup
# cleanup() {
#     echo "  [trap] Cleaning up temporary files..."
#     rm -f /tmp/trap_demo_$$
# }
# trap cleanup EXIT
# touch /tmp/trap_demo_$$
# echo "Trap registered — cleanup() will run on exit"

# Debug mode — print each command before executing
# set -x   # uncomment to enable
# echo "Debug mode: uncomment 'set -x' to trace execution"
# set +x   # disable debug mode

# Script directory
# SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# echo "Script lives in: $SCRIPT_DIR"

# echo ""
# echo "=== All demos complete! ==="
