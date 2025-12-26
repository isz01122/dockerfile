FROM alpine:latest

# PocketBase 버전
ARG PB_VERSION=0.18.8

# 필수 패키지 설치
RUN apk add --no-cache \
    unzip \
    ca-certificates \
    openssh

# PocketBase 다운로드 및 압축 해제
ADD https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/ \
    && chmod +x /pb/pocketbase

# PocketBase 데이터 디렉토리
WORKDIR /pb

# 기본 포트 (플랫폼에서 PORT 안 줄 경우 대비)
EXPOSE 8080

# 핵심 포인트:
# - Cloudtype / Fly / Render 등에서 주입하는 PORT 사용
# - PORT 없으면 8080 사용
CMD sh -c "/pb/pocketbase serve --http=0.0.0.0:${PORT:-8080}"
