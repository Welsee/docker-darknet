#!/bin/bash
set -e

IMG_URL=$1

if [ -z "$IMG_URL" ]; then
    echo "Usage: docker run -it -v \$(pwd)/output:/output <image_name> <image_url>"
    echo "예: docker run -it -v \$(pwd)/output:/output bigsupernova22/yolo_gui https://upload.wikimedia.org/..."
    exit 1
fi

# 이미지 다운로드
wget -q -O input.jpg "$IMG_URL"

echo "Running YOLOv3 object detection..."
./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg -ext_output

# 결과 이미지를 호스트로 복사
cp predictions.jpg /output/predictions.jpg

echo " Done! 결과 파일은 ./output/predictions.jpg 에 저장되었습니다."