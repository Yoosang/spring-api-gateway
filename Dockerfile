FROM openjdk:17.0.1-jdk-slim

VOLUME /docker_files/gateway

ARG JAR_FILE=build/libs/gateway-0.0.1-SNAPSHOT.jar

COPY ${JAR_FILE} gateway.jar

ENTRYPOINT ["java", "-jar", "/gateway.jar"]