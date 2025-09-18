#!/bin/bash

source makepkg.conf

# Set makedepends:
makedepends=()

# Set depends:
depends=()

# Set checkdepends
checkdepends=()

# Show help information.
show_help() {
		echo "$(basename $0) - Install all dependencies found in all PKGBUILDS from PACKAGES_FILE"
		echo
		echo "[USAGE]:"
		echo "	$(basename $0) [PACKAGES_FILE]"
		echo
		echo "[EXAMPLE]:"
		echo "	$(basename $0) packages.x86_64"
		echo
		echo "Copyright (C) 2025, lothrond <lothrond@proton.me>"
		exit 1
}

# Needs packages file.
if [ $# -ne 1 ]; then
	show_help
fi

# Read packages file for packages.
    while read line; do
	# Do nothing if package is commented.
	if echo "${line}" | grep -q "#"; then
		:
	else
		# Source PKGBUILD makedepends.
		pkg=$line
		cd ${WORKDIR}/${DIR_SRC}/$pkg
		source PKGBUILD
		# Install depends packages.
		echo "Installing depends packages for ${pkg} ..."
		sudo pacman -S "${depends[@]}" --needed --noconfirm || echo ""None.
		# Install makedepends packages.
		echo "Installing makedepends packages for ${pkg} ..."
		sudo pacman -S "${makedepends[@]}" --needed --noconfirm || echo "None."
        # Install checkdepends packages.
		echo "Installing checkdepends packages for ${pkg} ..."
		sudo pacman -S "${checkdepends[@]}" --needed --noconfirm || echo "None."
	fi
done < "${1}"

exit $?
