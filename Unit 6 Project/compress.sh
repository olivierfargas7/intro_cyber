#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# COMPUTES THE MD5SUM HASH OF $FILE and stores the output in $HASH
sudo md5sum $FILE > $HASH
echo "MD5 hash computed and stored in $HASH"

if [[ "$COMPRESSION" == GZIP ]]; then
    # COMPRESSES $FILE USING GZIP
    sudo gzip -k $FILE
    echo "File compressed using GZIP: $FILE.gz"

elif [[ "$COMPRESSION" == XZ ]]; then
    # COMPRESSES $FILE USING XZ
    sudo xz -k $FILE
    echo "File compressed using XZ: $FILE.xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # COMPRESSES $FILE USING BZIP2
    sudo bzip2 -k $FILE
    echo "File compressed using BZIP2: $FILE.bz2"

elif [[ "$COMPRESSION" == ZIP ]]; then
    # COMPRESSES $FILE to $ZIP USING ZIP
    sudo zip $ZIP $FILE
    echo "File compressed using ZIP: $ZIP"

elif [[ "$COMPRESSION" == TAR ]]; then
    # COMPRESSES $FILE to $ARCHIVE USING TAR
    sudo tar -czvf $ARCHIVE $FILE
    echo "File compressed using TAR: $ARCHIVE"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi

# Reminds user to look for the hash file in the current directory to properly run extract.sh
echo "Remember to look for the hash file in the current directory to properly run extract.sh ($HASH)."
