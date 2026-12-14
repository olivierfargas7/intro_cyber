#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.
# It makes it so that it can extract using gzip, xz, bzip2, zip, and tar.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # Decompresses $ARCHIVE using gzip
    sudo gzip -d $ARCHIVE 

elif [[ "$ARCHIVE" == *.xz ]]; then
    # Decompresses $ARCHIVE using xz
    sudo xz -d $ARCHIVE

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # Decompresses $ARCHIVE using bzip2
    sudo bzip2 -d $ARCHIVE

elif [[ "$ARCHIVE" == *.zip ]]; then
    # Decompresses $ARCHIVE using zip
    sudo unzip $ARCHIVE

elif [[ "$ARCHIVE" == *.tar ]]; then
    # Extracts $ARCHIVE using tar with decompression 
    sudo tar -x $ARCHIVE 

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE AND COMPARE IT TO HASH
