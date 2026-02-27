#!/bin/sh

if [ $# -ne 2 ]; then
    echo "Error: missing arguments"
    exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
    echo "Error: directory does not exist"
    exit 1
fi

num_files=$(find "$filesdir" -type f | wc -l)
num_lines=$(grep -R "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_lines"
