#!/bin/bash

if [ ! $# -eq 2 ]
then
	echo $"Number of arguments must be 2, where the arguments are:
	1) Path to directory to search
	2) Searched string"
	
	exit  1	
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
	echo "$filesdir is not a directory!"

	exit 1
fi

numberOfFiles=$(find "$filesdir"/ -type f | wc -l)
numberOfMatches=$(grep -o "$searchstr" -r "$filesdir"/* | wc -l)

echo "The number of files are $numberOfFiles and the number of matching lines are $numberOfMatches"

exit 0