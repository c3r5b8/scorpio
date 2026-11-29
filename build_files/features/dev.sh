#!/usr/bin/bash
set -euo pipefail

dnf5 install -y --setopt=install_weak_deps=False clang gcc golang make nodejs nodejs-npm
