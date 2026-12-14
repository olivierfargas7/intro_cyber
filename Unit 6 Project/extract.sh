#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.
# It makes it so that it can extract using gzip, xz, bzip2, zip, and tar.

ARCHIVE="$1"
FILE="${ARCHIVE%.*}"
HASH_FILE=$2

if [[ ! -f "$ARCHIVE" ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH_FILE ]]; then
    echo "ERROR: hash does not exist: $HASH_FILE"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # Decompresses $ARCHIVE using gzip
    sudo gzip -d "$ARCHIVE"
    echo "Successfully decompressed $ARCHIVE using gzip."

elif [[ "$ARCHIVE" == *.xz ]]; then
    # Decompresses $ARCHIVE using xz
    sudo xz -d "$ARCHIVE"
    echo "Successfully decompressed $ARCHIVE using xz."

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # Decompresses $ARCHIVE using bzip2
    sudo bzip2 -d "$ARCHIVE"
    echo "Successfully decompressed $ARCHIVE using bzip2."

elif [[ "$ARCHIVE" == *.zip ]]; then
    # Decompresses $ARCHIVE using zip
    sudo unzip "$ARCHIVE"
    echo "Successfully decompressed $ARCHIVE using zip."

elif [[ "$ARCHIVE" == *.tar ]]; then
    # Extracts $ARCHIVE using tar with decompression 
    sudo tar -xf "$ARCHIVE"
    echo "Successfully extracted $ARCHIVE using tar." 

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# COMPUTES THE MD5SUM HASH OF $FILE and checks whether it matches the hash in $HASH_FILE   
echo "Checking the MD5 hash of the extracted file against the provided hash file..."
sudo md5sum -c $HASH_FILE
