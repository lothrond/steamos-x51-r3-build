What's in this directory?
=========================

This is all the working build sources for building Arch Linux packages,
and creating pacman package repostories for hosting.

(WIP)

Config:
-------

All build configuration will be stored in the `makepkg.conf` file.

Notes:
------

* dependencies ...
* gpg-agent is evil ...
* Signed packages ...
* btrfs-progs is annoying ...
* e2fsprogs needs a key ...
* iw needs a key ...
* man-pages needs a key ...
* mkinitcpio-archiso needs a key ...

### (dependencies ...)

...

### (gpg-agent is evil ...)

When building signed packages,
`makepkg` will sometimes refuse to prompt for the gpg signing key password.
`makepkg` will also refuse to sign the package.
This is a problem with `gpg-agent` being started as a daemon by either systemd,
or the desktop environment settings.
If this happens, clean build package source code repositories in correct package file:

	./clean /path/to/packages.x86_64

Then, before the next build, run:

	./fix/gpg-agent.sh

This should fix `gpg-agent` not prompting for user passwords when building:

### (Signed packages ...)

The SteamOS package signing key can be imported:

	gpg --import key/*.asc

Another key can be created and used for package signing,
just be sure to edit the package signing settings in `makepkg.conf`:

	PACKAGER=
	GPGKEY=

### (btrfs-progs is annoying ...)

You will need a working `btrfs` kernel module loaded before building
`btrfs-progs` in order for check operations to pass:

	./fix/btrfs-progs.sh

For reference information about this, see:

	https://aur.archlinux.org/packages/btrfs-progs-git#comment-1016020

### (e2fsprogs needs a key ...)
### (iw needs a key ...)
### (man-pages needs a key ...)
### (mkinitcpio-archiso needs a key ...)

An additional key will need to be imported for signature verification to work:

    ./fix/e2fsprogs.sh
    ./fix/iw.sh
    ./fix/man-pages.sh
    ./fix/mkinitcpio-archiso.sh

