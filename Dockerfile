FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# 필요한 패키지 설치 (OpenCV 없어도 가능, 단지 파일만 저장)
RUN apt-get update && apt-get install -y \
    git gcc g++ make wget curl pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /darknet

# Darknet 클론 및 빌드 (CPU 전용, OpenCV 비활성화)
RUN git clone https://github.com/pjreddie/darknet.git . && \
    sed -i 's/GPU=1/GPU=0/' Makefile && \
    sed -i 's/CUDNN=1/CUDNN=0/' Makefile && \
    sed -i 's/OPENCV=1/OPENCV=0/' Makefile && \
    make -j"$(nproc)"

# weights 파일 복사
COPY yolov3.weights /darknet/yolov3.weights

# detect.sh 복사
COPY detect.sh /detect.sh
RUN chmod +x /detect.sh

ENTRYPOINT ["/detect.sh"]