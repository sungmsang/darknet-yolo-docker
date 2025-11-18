#!/bin/bash

# 첫 번째 인자로 이미지 URL을 받음
URL="$1"

# URL이 없으면 사용법 출력
if [ -z "$URL" ]; then
    echo "사용법: docker run <이미지이름> <이미지 URL>"
    exit 1
fi

# darknet 폴더로 이동
cd /opt/darknet

# 이미지를 input.jpg 이름으로 다운로드
wget -O input.jpg "$URL"

# YOLOv3 실행 (창 안 띄우고 결과만 출력)
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show
