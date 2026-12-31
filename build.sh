#!/bin/sh
# Compiles the native module and puts the release archives in dist/.
set -eu
cd "$(dirname "$0")"
${CC:-cc} -shared -fPIC -O2 -s -Wall -Wextra -fvisibility=hidden waink_it_2/src/waink_module.c -o waink_it_2/libwaink_it_2.so -lpthread
rm -rf dist
mkdir -p dist/pengvin
cp -r waink_it_2 dist/pengvin/
cp README.md LICENSE dist/pengvin/waink_it_2/
if [ -d licenses ]; then cp -r licenses dist/pengvin/waink_it_2/; fi
(cd dist/pengvin && zip -qrX ../waink-it-2.0-v2.0.29-tx.1-pengvin.zip waink_it_2)
mkdir -p dist/vise/scripts/waink_it_2
cp -r waink_it_2/scripts/. dist/vise/scripts/
cp README.md LICENSE dist/vise/scripts/waink_it_2/
if [ -d licenses ]; then cp -r licenses dist/vise/scripts/waink_it_2/; fi
(cd dist/vise && zip -qrX ../waink-it-2.0-v2.0.29-tx.1-vise-scripts.zip scripts)
rm -rf dist/pengvin dist/vise
