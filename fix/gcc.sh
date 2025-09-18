#!/bin/bash
#......
echo "Fixing gcc ..."
#export CC=gcc-14
export CFLAGS+=' -std=gnu17'
echo "Done."
