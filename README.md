# Config Server — Centralized Configuration Management (v3)

> Cloud-native configuration service responsible for providing centralized, versioned, and environment-aware configuration to all microservices in the platform.

![Java](https://img.shields.io/badge/Java-17+-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-brightgreen)
![Spring Cloud](https://img.shields.io/badge/Spring%20Cloud-Config%20Server-blue)
![Architecture](https://img.shields.io/badge/Architecture-Microservices-blue)

---

# Table of Contents

- Overview
- Key Features
- Architecture Role
- Configuration Flow
- Configuration Structure
- Service Configuration Resolution
- Example Configuration Access
- Configuration Profiles
- Integration with Platform
- Configuration Best Practices
- Run Locally
- Run with Docker
- Version History
- Author

---

# Overview

The **Config Server** centralizes configuration management across the entire microservices platform.

Instead of embedding configuration inside each microservice, configuration is stored externally and retrieved at startup.

This approach enables:

- separation of **code and configuration**
- centralized configuration management
- environment-specific configuration
- easier configuration updates
- safer deployments across environments

All services retrieve their configuration from the Config Server during startup.

---

# Key Features

- Centralized configuration management
- Environment-based profiles (`dev`, `docker`, `prod`)
- Shared configuration across services
- Version-controlled configuration repository
- Dynamic configuration retrieval at startup
- Clean separation between application code and configuration
- Seamless integration with Spring Cloud ecosystem

---

# Architecture Role

The Config Server acts as the **configuration provider** for the entire platform.

```

Config Repository
↓
Config Server
↓
Microservices

```

All services request their configuration from the Config Server before fully initializing.

Services using configuration include:

- API Gateway
- User Service
- Order Service
- Payment Service
- Observability configuration
- Redis configuration
- Kafka configuration
- Circuit Breaker configuration

---

# Configuration Flow

The configuration lifecycle follows this sequence:

```

Service startup
↓
Request configuration from Config Server
↓
Config Server retrieves configuration from repository
↓
Configuration returned to service
↓
Service initializes with external configuration

```

Example request format:

```

[http://config-server:8888/{application-name}/{profile}](http://config-server:8888/{application-name}/{profile})

```

Example:

```

[http://config-server:8888/order-service/docker](http://config-server:8888/order-service/docker)

```

---

# Configuration Structure

Configuration files are stored in a centralized configuration repository.

Example structure:

```

config-repo/
├── application.yml
├── api-gateway.yml
├── api-gateway-docker.yml
├── user-service.yml
├── user-service-docker.yml
├── order-service.yml
├── order-service-docker.yml
├── payment-service.yml
└── payment-service-docker.yml

```

This structure allows each service to maintain its own configuration while still sharing global defaults.

---

# Service Configuration Resolution

When a service starts, it loads configuration in the following order:

1. `application.yml` (global defaults)
2. `{service-name}.yml`
3. `{service-name}-{profile}.yml`

Example:

For `order-service` using the `docker` profile:

```

application.yml
order-service.yml
order-service-docker.yml

```

This layered configuration approach ensures flexibility and environment-specific overrides.

---

# Example Configuration Access

Once the Config Server is running, configuration can be retrieved directly.

Example request:

```

curl [http://localhost:8888/order-service/docker](http://localhost:8888/order-service/docker)

```

Example response:

```

{
"name": "order-service",
"profiles": ["docker"],
"propertySources": [...]
}

```

This endpoint allows quick validation that configuration is available.

---

# Configuration Profiles

Profiles enable environment-specific configuration.

Typical profiles include:

| Profile | Purpose |
|------|------|
| dev | local development |
| docker | containerized deployment |
| prod | production deployment |

Each profile can override base configuration safely.

---

# Integration with Platform

The Config Server integrates with multiple components in the platform:

| Component | Purpose |
|---|---|
| API Gateway | routing configuration |
| User Service | authentication settings |
| Order Service | Kafka and service configuration |
| Payment Service | payment workflow configuration |
| Redis | rate limiting configuration |
| Kafka | messaging configuration |

This ensures consistent configuration across the platform.

---

# Configuration Best Practices

This configuration approach follows cloud-native best practices:

- no hardcoded configuration inside services
- environment-based configuration separation
- centralized configuration management
- version-controlled configuration
- easier rollback and auditability

These practices make the system safer and easier to operate.

---

# Run Locally

Prerequisites:

- Java 17+
- Maven
- Configuration repository available locally or via Git

Start the Config Server:

```

mvn clean spring-boot:run

```

Default port:

```

8888

```

---

# Run with Docker

Build Docker image:

```

docker build -t config-server:3.0 .

```

Run container:

```

docker run -p 8888:8888 config-server:3.0

```

---

# Version History

## v3

- Improved documentation structure
- Aligned README with platform architecture template
- Enhanced configuration documentation

## v2

* Added Principe of Clean Code

## v1

- Initial Config Server setup
- Config repository integration
- Environment profile support

---

# Author

**Bah Youne**

Founder & Backend / Full Stack Java Developer

* GitHub: [http://github.com/bahyoune]
* LinkedIn: [http://linkedin.com/in/younoussa-bah]

