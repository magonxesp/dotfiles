#!/usr/bin/env bash

set -e

function convert() {
    local file="$1"

    echo "Converting to ALAC: $file"

    if [[ ! -f "$file" ]]; then
        echo "Is not a file"
        exit 1
    fi

    if [[ "$file" != *".flac" ]]; then
        echo "It's not a FLAC file"
        exit 1
    fi

    local alac_file="$(echo "$file" | sed s/\.flac/\.m4a/g)"

    ffmpeg -i "$file" -acodec alac -map 0:a -map 0:v? -c:a alac -c:v copy -disposition:v attached_pic "$alac_file"

    echo "FLAC file conveted to ALAC: $alac_file"
}

path="$1"

if [[ -f "$path" ]]; then
    convert "$path"
    exit 0
fi

if [[ ! -d "$path" ]]; then
    echo "The path is not a directory or not exists"
    exit 1
fi

for file in "$path/"*.flac; do
    convert "$file"
done