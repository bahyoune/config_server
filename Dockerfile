# ----------- BUILD IMAGE -----------
FROM eclipse-temurin:21-jdk

# Install git (REQUIRED for Spring Cloud Config)
RUN apt-get update \
 && apt-get install -y git \
 && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Copy jar + agent
# Agent is use for Observability
COPY target/ServerProject-3.0.1-SNAPSHOT.jar app.jar
COPY opentelemetry-javaagent.jar /app/opentelemetry-javaagent.jar

# Expose port
EXPOSE 8888

ENV OTEL_EXPORTER_OTLP_ENDPOINT=http://otel-collector:4317
ENV OTEL_EXPORTER_OTLP_PROTOCOL=grpc
ENV OTEL_SERVICE_NAME=config-server
ENV OTEL_RESOURCE_ATTRIBUTES="service.name=config-server"
ENV OTEL_INSTRUMENTATION_JVM_METRICS_ENABLED=true



# Run app
ENTRYPOINT ["java", "-javaagent:/app/opentelemetry-javaagent.jar","-jar","app.jar"]

