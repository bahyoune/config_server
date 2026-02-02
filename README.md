# Spring cloud Config Server

## Purpose
The **Config Server** centralizes all configuration for the platform.

Instead of embedding configuration inside each microservice, all configuration is:

* Stored in one place
* Versioned
* Environment-aware (dev / docker / prod)
* Dynamically loaded at startup

This enables:

* Clean separation between code and configuration
* Consistent configuration across services
* Easy environment switching
* Safer production deployments

---

## How it works
* Configuration files are stored in a local or Git-backed directory
* Each microservice fetches its configuration at startup using:

``` http://config-server:8888/{application-name}/{profile} ```

**Example:**

```
bash or browser
http://config-server:8888/order-service/docker
```

---

## Configuration structure
```
config-repo/
 ├── order-service.yml
 ├── order-service-docker.yml
 ├── payment-service.yml
 ├── payment-service-docker.yml
 ├── user-service.yml
 ├── user-service-docker.yml
 ├── api-gateway.yml
 ├── api-gateway-docker.yml
 └── application.yml
```

Each service automatically loads:
* application.yml (shared defaults)
* {service-name}.yml
* {service-name}-{profile}.yml

---

## Key features
* Centralized configuration management
* Environment-based profiles
* No hardcoded configuration in services
* Docker-friendly
* Works seamlessly with Eureka and Gateway

---

## How to access
Once running, you can test configuration access directly:

```
bash or browser
curl http://localhost:8888/order-service/docker
```


