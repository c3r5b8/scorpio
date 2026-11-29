#!/usr/bin/bash
set -euo pipefail

dnf5 install -y firefox

rpm -qa --queryformat '%{NAME}\n' fedora-bookmarks | xargs -r dnf5 remove -y
rm -f /usr/lib*/firefox/browser/defaults/preferences/firefox-redhat-default-prefs.js
rm -f /usr/lib*/firefox/distribution/distribution.ini

install -Dm644 /ctx/build_files/features/files/firefox/policies.json /etc/firefox/policies/policies.json

install -Dm644 /ctx/build_files/features/files/firefox/user.js /usr/share/scorpio/chezmoi/dot_config/mozilla/firefox/user.js
install -Dm644 /ctx/build_files/features/files/firefox/run_after_setup_firefox.sh.tmpl /usr/share/scorpio/chezmoi/.chezmoiscripts/run_after_setup_firefox.sh.tmpl
