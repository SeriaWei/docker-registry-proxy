# Docker Registry Proxy Setup

This setup creates a local Docker registry that acts as a pull-through cache for Docker Hub. This helps with:

- Bypassing network restrictions to Docker Hub
- Improving image pull speeds by caching images locally
- Avoiding Docker Hub rate limits (when using credentials)

## Setup

1. Navigate to this directory: `cd docker-registry-proxy`
2. If you have Docker Hub credentials to avoid rate limits:
   - Create a `.env` file with your credentials:
     ```
     DOCKER_HUB_USERNAME=your_username
     DOCKER_HUB_PASSWORD=your_password
     ```
3. Start the registry proxy:
   ```bash
   docker-compose up -d
   ```

## Usage

### Pulling images through the proxy

After starting the proxy, you can pull images from Docker Hub through your local registry:

```bash
# Pull an image through the proxy
docker pull localhost:5000/library/nginx:latest

# Tag the image to use it normally
docker tag localhost:5000/library/nginx:latest nginx:latest
```

### Using with Docker Compose

You can also configure Docker Compose to use your proxy by default. Add the following to your Docker daemon configuration (on Linux, in `/etc/docker/daemon.json`):

```json
{
  "registry-mirrors": ["http://localhost:5000"]
}
```

Note: This requires Docker to trust your registry as insecure. For production use, you would typically set up TLS certificates.

## Configuration

The registry is configured through:
- `docker-compose.yml` - Sets up the container and environment variables
- `config.yml` - Detailed registry configuration

Key configuration options:
- `REGISTRY_PROXY_REMOTEURL` - The upstream registry to proxy (Docker Hub by default)
- `REGISTRY_PROXY_USERNAME/PASSWORD` - Credentials for upstream registry
- `REGISTRY_STORAGE_DELETE_ENABLED` - Allows deletion of images

## Testing

Run the test script to verify the proxy is working:

```bash
# On Windows (PowerShell)
.\test-proxy.ps1

# Or using bash if available
./test-proxy.sh
```

## Troubleshooting

- Make sure port 5000 is available on your system
- If using Docker Hub credentials, ensure they have pull permissions
- Check the registry logs: `docker-compose logs -f registry-proxy`
- For connection issues, verify the proxy container is running: `docker ps`

## Security Notes

- This setup is intended for development/local use
- The registry runs without TLS/SSL by default (not recommended for production)
- Images are stored in a Docker volume (`registry-data`)
- For production use, implement proper TLS certificates and authentication