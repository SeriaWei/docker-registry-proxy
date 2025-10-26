# Docker Registry Proxy

This project sets up a local Docker registry that acts as a pull-through cache for Docker Hub. This is useful when you have network restrictions accessing Docker Hub directly or want to improve image pull speeds by caching them locally.

## Features

- Acts as a proxy/cache for Docker Hub
- Caches images locally to speed up subsequent pulls
- Can use Docker Hub credentials to avoid rate limits
- Easy setup with Docker Compose

## Prerequisites

- Docker
- Docker Compose

## Setup

1. Navigate to this directory: `cd docker-registry-proxy`
2. If you want to use Docker Hub credentials to avoid rate limits:
   - Copy the example environment file: `cp .env.example .env`
   - Edit the `.env` file with your Docker Hub credentials:
     ```
     DOCKER_HUB_USERNAME=your_username
     DOCKER_HUB_PASSWORD=your_password
     ```
3. Start the registry proxy:
   ```bash
   docker-compose up -d
   ```

## Usage

After starting the proxy, you can pull images from Docker Hub through your local registry:

```bash
# Pull an image through the proxy
docker pull localhost:5000/library/nginx:latest

# Tag the image to use it normally
docker tag localhost:5000/library/nginx:latest nginx:latest
```

For more detailed usage instructions, see [USAGE.md](USAGE.md).

## Testing

Run the test script to verify the proxy is working:

```bash
# On Windows (PowerShell)
.\test-proxy.ps1
```

## Files

- `docker-compose.yml` - Docker Compose configuration to run the registry proxy
- `config.yml` - Registry configuration file
- `USAGE.md` - Detailed usage instructions
- `.env.example` - Example environment file for Docker Hub credentials
- `test-proxy.ps1` - PowerShell script to test the proxy