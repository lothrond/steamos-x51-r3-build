#!/bin/bash
#
# Fix btrfs before building btrfs-progs.
echo "Fixing btrfs (btrfs-progs) ..."
sudo modprobe btrfs
echo "Done."
exit $?
