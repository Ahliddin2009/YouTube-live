#!/bin/bash

ffmpeg -stream_loop -1 -re -i video.mp4 \
-c:v libx264 -preset veryfast -maxrate 2500k -bufsize 5000k \
-pix_fmt yuv420p -g 50 \
-c:a aac -b:a 128k \
-f flv rtmp://a.rtmp.youtube.com/live2/$STREAM_KEY
