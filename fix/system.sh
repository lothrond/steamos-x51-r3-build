#!/bin/bash
echo "Upgrading system ..."
sudo pacman -Syu --noconfirm
echo "Done.""
exit $?
