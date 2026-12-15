#!/bin/sh
set -eu
cd "$(dirname "$0")"
( cd ../../../lean && lake build )
python3 -B check.py
