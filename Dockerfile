FROM alpine:latest

ARG PB_VERSION=0.18.8

# 필수 패키지
RUN apk add --no-cache \
    unzip \
    ca-certificates \
    openssh

# PocketBase 다운로드
ADD https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip /tmp/pb.zip

# PocketBase 설치 + 데이터 디렉토리 생성 + 권한 설정
RUN unzip /tmp/pb.zip -d /pb/ \
    && chmod +x /pb/pocketbase \
    && mkdir -p /pb/pb_data \
    && chmod -R 777 /pb

WORKDIR /pb

EXPOSE 8080

# PORT 환경변수 사용 (없으면 8080)
CMD sh -c "/pb/pocketbase serve --http=0.0.0.0:${PORT:-8080}"
