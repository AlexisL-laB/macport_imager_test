#!/bin/bash
 
# Require:
# openssl

# Arnaud Collioud - Laboratoire d'Astrophysique de Bordeaux - dec 2025

# Check if a filename was provided
if [ -z "$1" ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi
 
FILE="$1"
 
# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "Error: File '$FILE' not found."
    exit 1
fi
 
# Compute values
RMD160=$(openssl rmd160 "$FILE" | awk '{print $2}')
SHA256=$(openssl sha256 "$FILE" | awk '{print $2}')
SIZE=$(stat -c "%s" "$FILE")
 
# Output formatted result
echo "checksums           rmd160  $RMD160 \\"
echo "                    sha256  $SHA256 \\"
echo "                    size    $SIZE"
