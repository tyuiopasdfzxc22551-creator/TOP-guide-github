#!/bin/sh
# วางไฟล์เสียง .wav ไว้ที่ videos/audio/<ชื่อคลิป>.wav แล้วรันสคริปต์นี้ (ต้องมี ffmpeg)
cd "$(dirname "$0")/videos" && mkdir -p voiced
for n in daily-trip vehicle-status near-target parking-engine-off parking-engine-on; do
  if [ -f "audio/$n.wav" ]; then
    ffmpeg -y -i "$n.mp4" -i "audio/$n.wav" -map 0:v -map 1:a -c:v copy -c:a aac "voiced/$n.mp4"
  else
    echo "ไม่พบ audio/$n.wav"
  fi
done
