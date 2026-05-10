FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the pre-built JAR from the project root
COPY ServerLogin.jar app.jar

# Configuration file will be mounted via docker-compose
EXPOSE 8888

CMD ["java", "-jar", "app.jar"]
