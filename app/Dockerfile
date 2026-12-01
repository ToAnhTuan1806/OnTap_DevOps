# Stage 1: Build application
FROM gradle:8.10.2-jdk17 AS build

WORKDIR /app

COPY build.gradle settings.gradle ./
COPY src ./src

RUN gradle --no-daemon bootJar

# Stage 2: Create optimized Java runtime
FROM eclipse-temurin:17-jdk-alpine-3.22 AS java-runtime

RUN jlink \
    --add-modules java.se,jdk.crypto.ec,jdk.unsupported,jdk.management,jdk.naming.dns,jdk.zipfs,jdk.localedata \
    --strip-debug \
    --no-man-pages \
    --no-header-files \
    --compress=2 \
    --output /opt/jre

# Stage 3: Run application
FROM alpine:3.22

RUN apk add --no-cache ca-certificates libstdc++ zlib

ENV JAVA_HOME=/opt/jre
ENV PATH="${JAVA_HOME}/bin:${PATH}"

COPY --from=java-runtime /opt/jre /opt/jre

WORKDIR /app

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --from=build /app/build/libs/shoplite.jar ./shoplite.jar

USER appuser

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "shoplite.jar"]