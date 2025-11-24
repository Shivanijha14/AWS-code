# Use a Maven image as the build stage
FROM maven:3.8.3-openjdk-17 AS build

# Set the working directory to /app
WORKDIR /app

# Copy the project files into the container
COPY . .

# Build the Maven project
RUN mvn clean package

# Second stage: Create the final image with only the JAR file
FROM openjdk:17.0.1-jdk-slim

# Set the working directory to /app (optional)
WORKDIR /app

# Copy the JAR file from the build stage to the final image
COPY --from=build /app/target/oragetchbackend-0.0.1-SNAPSHOT.jar oragetchbackend.jar

# Expose the port that the application will run on
EXPOSE 8080

# Define the command to run the application
ENTRYPOINT ["java", "-jar", "oragetchbackend.jar"]
