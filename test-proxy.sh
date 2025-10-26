#!/bin/bash
# test-proxy.sh - Script to test the Docker registry proxy

echo "Testing Docker registry proxy..."
echo "Make sure the registry proxy is running with: docker-compose up -d"

# Pull an image through the proxy
echo "Pulling nginx:latest through the proxy..."
docker pull localhost:5000/library/nginx:latest

if [ $? -eq 0 ]; then
    echo "Successfully pulled nginx:latest through the proxy!"
    echo "Image is now cached locally and subsequent pulls will be faster."
else
    echo "Failed to pull image through the proxy."
    echo "Make sure the proxy is running and accessible."
fi

# Optionally, try to tag and push an image to verify write operations
echo "Tagging and pushing to verify write operations..."
docker tag localhost:5000/library/nginx:latest localhost:5000/test-image:latest
docker push localhost:5000/test-image:latest

if [ $? -eq 0 ]; then
    echo "Successfully pushed test image to the proxy!"
else
    echo "Failed to push test image to the proxy."
fi