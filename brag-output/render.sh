#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/composition"
npx --yes hyperframes@0.10.68 check
npx --yes hyperframes@0.10.68 render --quality delivery --workers 4 --output ../brag.mp4
cd ..
ffmpeg -nostdin -loglevel error -y -ss 2.4 -i brag.mp4 -frames:v 1 -q:v 2 brag.jpg
ffmpeg -nostdin -loglevel error -y -i brag.mp4 -i brag.jpg -filter_complex "[0:v][1:v]overlay=0:0:enable='eq(n,0)'[v]" -map "[v]" -map "0:a?" -c:v libx264 -crf 16 -preset fast -pix_fmt yuv420p -c:a copy -movflags +faststart brag.poster.mp4
mv brag.poster.mp4 brag.mp4
