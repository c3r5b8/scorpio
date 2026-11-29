#!/usr/bin/bash
set -euo pipefail

bash /ctx/build_files/features/amd.sh
bash /ctx/build_files/features/cleanup.sh
