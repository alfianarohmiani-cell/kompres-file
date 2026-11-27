#!/usr/bin/env bash
# Menyalin index.html ke www/ dan mengunduh semua pustaka CDN supaya aplikasi bisa jalan offline.
set -euo pipefail
rm -rf www && mkdir -p www/lib
cp index.html www/index.html
for url in $(grep -o 'https://cdnjs.cloudflare.com/[^"]*\.js' index.html | sort -u); do
  name=$(echo "$url" | sed 's#https://cdnjs.cloudflare.com/ajax/libs/##; s#/#_#g')
  curl -fsSL "$url" -o "www/lib/$name"
  sed -i "s#$url#lib/$name#g" www/index.html
done
echo "www siap:"; ls -la www www/lib
