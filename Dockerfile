FROM ubuntu:18.04

# 비대화형 설치 설정
ENV DEBIAN_FRONTEND=noninteractive

# 필요한 패키지 설치 (최소한만)
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
 && rm -rf /var/lib/apt/lists/*

# darknet 소스 가져오기
WORKDIR /opt
RUN git clone https://github.com/pjreddie/darknet.git

WORKDIR /opt/darknet

# GPU, CUDNN, OPENCV 모두 끄기 (CPU 전용, OpenCV 없이)
RUN sed -i 's/GPU=1/GPU=0/' Makefile || true && \
    sed -i 's/CUDNN=1/CUDNN=0/' Makefile || true && \
    sed -i 's/OPENCV=1/OPENCV=0/' Makefile || true

# 컴파일
RUN make

# YOLOv3 weight 파일 다운로드
RUN wget https://pjreddie.com/media/files/yolov3.weights

# 실행 스크립트 복사
COPY run_yolo.sh /run_yolo.sh
RUN chmod +x /run_yolo.sh

# 컨테이너 실행 시 기본 실행 명령
ENTRYPOINT ["/run_yolo.sh"]
