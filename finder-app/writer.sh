#!/bin/bash

if [ ! $# -eq 2 ]
then
	echo $"Number of arguments must be 2, where the arguments are:
	1) Full path to a file
	2) Text to be written"
	
	exit  1	
fi

writefile=$1
writestr=$2

storeDir=$(dirname "$writefile")

if [ ! -d "$storeDir" ]; then
    mkdir -p $storeDir
fi

if echo "$writestr" >> $writefile; then
    echo "File $writefille created with success!"
else
    echo "The file could not be created"

    exit 1
fi

exit 0