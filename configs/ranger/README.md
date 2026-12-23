# Optional Ranger configuration

Ranger was not enabled in the Home Manager configuration and is still not
installed or deployed automatically. To enable it, install Ranger, place
rc.conf in ~/.config/ranger/ and install the following plugin under
~/.config/ranger/plugins/ranger_devicons:

* https://github.com/alexanderjeurissen/ranger_devicons
* Revision: f227f212e14996fbb366f945ec3ecaf5dc5f44b0

The gc mapping assumes the repository is installed at
~/.config/home-manager, as in the main README.
