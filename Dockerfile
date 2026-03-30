FROM eclipse-temurin:21-jre-jammy
WORKDIR /app

# 빌드 인자 정의
ARG EUREKA_PORT
ARG EUREKA_SERVER_URL
ARG EUREKA_HOSTNAME

# 환경 변수 설정 (줄 끝에 \ 확인!)
ENV EUREKA_PORT=${EUREKA_PORT} \
    EUREKA_HOSTNAME=${EUREKA_HOSTNAME} \
    EUREKA_SERVER_URL=${EUREKA_SERVER_URL} \
    EUREKA_PREFER_IP=false \
    EUREKA_REGISTER=true \
    EUREKA_FETCH=true \
    SPRING_PROFILES_ACTIVE=prod

# 빌드된 JAR 복사
COPY build/libs/*.jar app.jar

# EXPOSE는 하드코딩보다 변수를 쓰는 게 더 깔끔합니다.
EXPOSE ${EUREKA_PORT}

ENTRYPOINT ["java", "-jar", "app.jar"]