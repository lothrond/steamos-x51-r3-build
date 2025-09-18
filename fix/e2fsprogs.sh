#!/bin/bash
KEY=F2F95956950D81A3
echo "Fixing e2fsprogs ..."
gpg --recv-keys $KEY
echo "Done."
