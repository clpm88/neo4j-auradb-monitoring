# Neo4j AuraDB Monitoring with Prometheus and Grafana

A complete monitoring solution for Neo4j AuraDB using Prometheus and Grafana.

## Prerequisites

- Docker and Docker Compose
- Access to a Neo4j AuraDB instance
- Neo4j database credentials

## Quick Start

1. **Configure credentials**:
   ```bash
   cp .env.example .env
   # Edit .env with your Neo4j credentials
   ```

2. **Update .env file**:
   ```
   NEO4J_URI=neo4j+s://3ebcff14.databases.neo4j.io
   NEO4J_USERNAME=your_username
   NEO4J_PASSWORD=your_password
   GRAFANA_ADMIN_PASSWORD=admin123
   ```

3. **Start the monitoring stack**:
   ```bash
   ./start-monitoring.sh
   ```

## Access Points

- **Grafana**: http://localhost:3000
  - Username: `admin`
  - Password: `admin123` (or value from .env)
- **Prometheus**: http://localhost:9090
- **Neo4j Metrics**: http://localhost:2004/metrics

## Architecture

### Components

1. **Prometheus** - Metrics collection and storage
   - Scrapes metrics from Neo4j exporter every 10 seconds
   - Stores time-series data for analysis
   - Web UI available at port 9090

2. **Grafana** - Visualization and dashboards
   - Pre-configured with Prometheus datasource
   - Neo4j dashboard with key performance metrics
   - Alerting capabilities (can be extended)

3. **Neo4j Prometheus Exporter** - Metrics bridge
   - Connects to your AuraDB instance
   - Exposes Neo4j metrics in Prometheus format
   - Handles authentication securely

### Key Metrics Monitored

- **Query Performance**: Query rate, execution latency
- **Database Size**: Store size and growth trends
- **Connection Pool**: Active connections and pool status
- **Memory Usage**: JVM memory utilization
- **Transaction Metrics**: Transaction rate and status

## Configuration

### Prometheus Configuration
The `prometheus.yml` file configures:
- Scrape intervals for different targets
- Authentication for AuraDB access
- Metric collection endpoints

### Grafana Dashboard
Pre-built dashboard includes:
- Real-time query rate visualization
- Database size monitoring
- Query latency trends
- Connection pool status
- Memory usage graphs

## Commands

```bash
# Start all services
./start-monitoring.sh

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Restart services
docker-compose restart

# Remove all data (careful!)
docker-compose down -v
```

## Customization

### Adding Custom Metrics
1. Modify `prometheus.yml` to add new scrape targets
2. Update Grafana dashboard queries
3. Restart services: `docker-compose restart`

### Dashboard Modifications
- Access Grafana at http://localhost:3000
- Navigate to the Neo4j dashboard
- Edit panels or create new ones
- Save changes

### Alerting
To add alerts:
1. Configure notification channels in Grafana
2. Add alert rules to dashboard panels
3. Set appropriate thresholds and conditions

## Troubleshooting

### Connection Issues
- Verify Neo4j credentials in `.env`
- Check AuraDB instance availability
- Ensure firewall allows outbound connections

### Service Startup Problems
```bash
# Check service status
docker-compose ps

# View specific service logs
docker-compose logs prometheus
docker-compose logs grafana
docker-compose logs neo4j-exporter
```

### No Metrics Data
1. Verify Neo4j exporter can connect: `curl http://localhost:2004/metrics`
2. Check Prometheus targets: http://localhost:9090/targets
3. Confirm Grafana datasource: http://localhost:3000/datasources

## Security Notes

- Store credentials securely in `.env` file
- Consider using Docker secrets for production
- Restrict network access to monitoring ports
- Regularly update container images

## Production Deployment

For production use:
1. Use external volumes for persistent storage
2. Configure proper networking and security
3. Set up proper backup procedures
4. Consider high availability setup
5. Implement proper secret management