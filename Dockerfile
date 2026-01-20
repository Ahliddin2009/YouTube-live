FROM ubuntu:22.04

RUN apt update && apt install -y ffmpeg

WORKDIR /app

COPY start.sh /app/start.sh
COPY video.mp4 /app/video.mp4

RUN chmod +x /app/start.sh

CMD ["/app/start.sh"]
