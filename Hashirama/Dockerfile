FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the newly built GUI-less JAR
COPY target/VIP-1.0-RELEASE-jar-with-dependencies.jar app.jar

# All other folders (data, config, etc.) will be mounted via docker-compose
RUN mkdir -p data config resources log mob Eff

EXPOSE 14445 8080

CMD ["java", "-Djava.awt.headless=true", "-jar", "app.jar"]
