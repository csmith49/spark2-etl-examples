# Dockerfile for testing Spark 2 to 3 migration
FROM openjdk:11-jdk-slim

# Install Maven and other necessary tools
RUN apt-get update && \
    apt-get install -y maven wget curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set JAVA_HOME
ENV JAVA_HOME=/usr/local/openjdk-11

# Create working directory
WORKDIR /app

# Copy the project files
COPY . .

# Set Maven options for better compatibility
ENV MAVEN_OPTS="-Xmx2048m -XX:MaxMetaspaceSize=512m"

# Default command
CMD ["bash"]