#!/bin/bash

# Neo4j AuraDB Monitoring Stack Startup Script
set -e

echo "Starting Neo4j AuraDB Monitoring Stack..."

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "Error: .env file not found!"
    echo "Please copy .env.example to .env and update with your credentials"
    exit 1
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running!"
    echo "Please start Docker and try again"
    exit 1
fi

# Load environment variables
source .env

# Validate required environment variables
if [ -z "$NEO4J_USERNAME" ] || [ -z "$NEO4J_PASSWORD" ]; then
    echo "Error: NEO4J_USERNAME and NEO4J_PASSWORD must be set in .env file"
    exit 1
fi

echo "Pulling Docker images..."
docker-compose pull

echo "Building and starting containers..."
docker-compose up -d

echo "Waiting for services to start..."
sleep 10

# Check if services are running
if docker-compose ps | grep -q "Up"; then
    echo "Monitoring stack started successfully!"
    echo ""
    echo "Access your services:"
    echo "   • Grafana: http://localhost:3000 (admin/admin123)"
    echo "   • Prometheus: http://localhost:9090"
    echo "   • Neo4j Metrics Exporter: http://localhost:2004/metrics"
    echo ""
    echo "To view logs: docker-compose logs -f"
    echo "To stop: docker-compose down"
else
    echo "Some services failed to start. Check logs with: docker-compose logs"
    exit 1
fi