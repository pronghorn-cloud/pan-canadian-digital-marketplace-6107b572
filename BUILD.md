# Build Documentation

This document provides comprehensive instructions for building, testing, and deploying the Pan-Canadian Digital Marketplace (PCDM) platform.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Installation](#installation)
3. [Database Configuration](#database-configuration)
4. [Development](#development)
5. [Building](#building)
6. [Testing](#testing)
7. [Docker](#docker)
8. [Deployment](#deployment)
9. [Troubleshooting](#troubleshooting)

3. [Development](#development)
4. [Building](#building)
5. [Testing](#testing)
6. [Docker](#docker)
7. [Deployment](#deployment)
8. [Troubleshooting](#troubleshooting)

## Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js**: v18.18.0 or higher (use `.nvmrc` file)
- **npm**: v9.0.0 or higher
- **Docker**: v20.10.0 or higher (for containerization)
- **Docker Compose**: v2.0.0 or higher (for orchestration)
- **Git**: v2.30.0 or higher

### Node Version Management

We recommend using `nvm` (Node Version Manager):

```bash
# Install nvm (if not already installed)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Use the project's Node version
nvm use

# Or install if not present
nvm install
```

## Installation

### 1. Clone the Repository

```bash
git clone <repository-url>
cd pan-canadian-digital-marketplace
```

### 2. Install Dependencies

```bash
# Using npm
npm install

# Or using make
make install
```

### 3. Environment Setup

```bash
# Copy the environment template
cp .env.example .env

# Edit the .env file with your configuration
vim .env
make setup
```

## Database Configuration

The Pan-Canadian Digital Marketplace uses an external PostgreSQL database hosted on Render.com.

### Database Connection Details

The database connection is configured in your `.env` file with the following parameters:

```bash
# Full connection string
DATABASE_URL="postgresql://pan_canadian_digital_marketplace_user:SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0@dpg-d61rq4chg0os73df263g-a/pan_canadian_digital_marketplace"

# Individual connection parameters (alternative configuration)
DB_HOST="dpg-d61rq4chg0os73df263g-a"
DB_PORT="5432"
DB_NAME="pan_canadian_digital_marketplace"
DB_USER="pan_canadian_digital_marketplace_user"
DB_PASSWORD="SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0"
DB_SSL="true"
DB_POOL_MIN="2"
DB_POOL_MAX="10"
```

### Database Features

- **Database Type**: PostgreSQL 15+
- **Hosting**: Render.com managed database
- **SSL**: Required (enabled by default)
- **Connection Pooling**: Configured with min 2, max 10 connections
- **Backups**: Managed by Render.com
- **High Availability**: Managed by hosting provider

### Connecting to the Database

#### Using psql CLI

```bash
psql "postgresql://pan_canadian_digital_marketplace_user:SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0@dpg-d61rq4chg0os73df263g-a/pan_canadian_digital_marketplace?sslmode=require"
```

#### Using Database GUI Tools

**DBeaver, pgAdmin, or TablePlus:**
- Host: `dpg-d61rq4chg0os73df263g-a`
- Port: `5432`
- Database: `pan_canadian_digital_marketplace`
- Username: `pan_canadian_digital_marketplace_user`
- Password: `SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0`
- SSL Mode: Require

### Database Migrations

Database schema changes should be managed through migrations:

```bash
# Run pending migrations
npm run migrate

# Create a new migration
npm run migrate:create <migration-name>

# Rollback last migration
npm run migrate:rollback
```

### Database Seeding

```bash
# Seed database with initial data
npm run seed

# Seed specific data
npm run seed:users
npm run seed:categories
```

### Connection Pool Configuration

The connection pool is configured to optimize performance:

- **Minimum Connections**: 2 (always maintained)
- **Maximum Connections**: 10 (scales based on load)
- **Idle Timeout**: 30 seconds
- **Connection Timeout**: 5 seconds

### Database Security

⚠️ **Important Security Notes:**

- Never commit database credentials to version control
- Use environment variables for all database configuration
- The `.env` file is gitignored by default
- Rotate database passwords regularly
- Use SSL/TLS for all database connections
- Limit database user permissions to required operations only

### Backup and Recovery

Backups are automatically managed by Render.com:

- **Frequency**: Daily automatic backups
- **Retention**: 30 days (configurable)
- **Point-in-Time Recovery**: Available

To request a manual backup or restore:
1. Log into Render.com dashboard
2. Navigate to the database service
3. Use the backup/restore interface

### Database Monitoring

Monitor database performance through:

- **Render.com Dashboard**: Real-time metrics and logs
- **Connection Pool Metrics**: Available in application logs
- **Query Performance**: Use `EXPLAIN ANALYZE` for slow queries

```bash
# Check database connection
npm run db:check

# View database stats
npm run db:stats
```


### 4. Initial Setup

```bash
make setup
```

## Development

### Start Development Server

```bash
# Using npm
npm run dev

# Or using make
make dev
```

The application will be available at `http://localhost:3000`.

### Development Commands

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server with hot reload |
| `npm run typecheck` | Run TypeScript type checking |
| `npm run lint` | Run ESLint to check code quality |
| `npm run lint:fix` | Automatically fix linting issues |
| `npm run format` | Format code with Prettier |
| `npm run format:check` | Check code formatting |

## Building

### Production Build

```bash
# Using npm
npm run build

# Or using make
make build
```

The production build will be output to the `dist/` directory.

### Preview Production Build

```bash
# Using npm
npm run preview

# Or using make
make preview
```

### Build Optimization

The build process includes:

- **Tree shaking**: Removes unused code
- **Code splitting**: Separates vendor and application code
- **Minification**: Compresses JavaScript and CSS
- **Source maps**: Generated for debugging
- **Asset optimization**: Images and fonts are optimized

## Testing

### Run Tests

```bash
# Run all tests
npm run test

# Run with UI
npm run test:ui

# Run with coverage
npm run test:coverage

# Or using make
make test
make test-ui
make test-coverage
```

### Test Coverage

Coverage reports are generated in the `coverage/` directory:

- `coverage/index.html` - HTML report
- `coverage/lcov.info` - LCOV format for CI/CD
- `coverage/coverage-final.json` - JSON format

### Validation

Run all validation checks (type checking, linting, and tests):

```bash
npm run validate
# Or
make validate
```

## Docker

### Build Docker Image

```bash
# Using Docker directly
docker build -t pcdm:latest .

# Or using make
make docker-build
```

### Run Docker Container

```bash
# Using Docker directly
docker run -p 3000:80 --name pcdm-app pcdm:latest

# Or using make
make docker-run
```

### Docker Compose

```bash
# Start all services
docker-compose up -d

# Or using make
make docker-compose-up

# View logs
make docker-compose-logs

# Stop all services
make docker-compose-down
```

### Development with Docker

```bash
# Start development environment
docker-compose --profile dev up
```

## Deployment

### Environment-Specific Builds

#### Staging

```bash
export NODE_ENV=staging
npm run build
```

#### Production

```bash
export NODE_ENV=production
npm run build
```

### Deployment Checklist

- [ ] Update `.env` with production values
- [ ] Run `npm run validate` to ensure code quality
- [ ] Build production assets: `npm run build`
- [ ] Test production build: `npm run preview`
- [ ] Build Docker image: `docker build -t pcdm:latest .`
- [ ] Tag Docker image: `docker tag pcdm:latest <registry>/pcdm:v1.0.0`
- [ ] Push to registry: `docker push <registry>/pcdm:v1.0.0`
- [ ] Deploy to environment
- [ ] Run smoke tests
- [ ] Monitor application logs

### CI/CD Integration

The project includes configurations for:

- GitHub Actions (recommended)
- GitLab CI
- Jenkins

Example GitHub Actions workflow:

```yaml
# .github/workflows/build.yml
name: Build and Test

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version-file: '.nvmrc'
      - run: npm ci
      - run: npm run validate
      - run: npm run build
```

## Troubleshooting

### Common Issues

#### Issue: Node version mismatch

**Solution:**
```bash
nvm use
```

#### Issue: Port 3000 already in use

**Solution:**
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Or use a different port
export PORT=3001
npm run dev
```

#### Issue: Out of memory during build

**Solution:**
```bash
# Increase Node memory limit
export NODE_OPTIONS="--max-old-space-size=4096"
npm run build
```

#### Issue: Docker build fails

**Solution:**
```bash
# Clean Docker cache
docker system prune -a

# Rebuild without cache
docker build --no-cache -t pcdm:latest .
```

### Getting Help

If you encounter issues not covered here:

1. Check the [GitHub Issues](https://github.com/your-org/pcdm/issues)
2. Review the [project documentation](./docs/)
3. Contact the development team

## Performance Optimization

### Build Performance

- Use `npm ci` instead of `npm install` in CI/CD
- Enable caching in your build pipeline
- Consider using pnpm or yarn for faster installs

### Runtime Performance

- Enable gzip compression (configured in nginx.conf)
- Use CDN for static assets
- Implement lazy loading for routes
- Monitor bundle size with `npm run build --stats`

## Security

### Security Best Practices

- Never commit `.env` files
- Regularly update dependencies: `npm audit fix`
- Use environment variables for sensitive data
- Enable CSP headers (configured in nginx.conf)
- Scan Docker images: `docker scan pcdm:latest`

### Dependency Auditing

```bash
# Check for vulnerabilities
npm audit

# Fix vulnerabilities automatically
npm audit fix

# Generate security report
npm audit --json > audit-report.json
```

## Additional Resources

- [Vite Documentation](https://vitejs.dev/)
- [React Documentation](https://react.dev/)
- [TypeScript Documentation](https://www.typescriptlang.org/)
- [Tailwind CSS Documentation](https://tailwindcss.com/)
- [Docker Documentation](https://docs.docker.com/)

---

**Version:** 1.0.0  
**Last Updated:** 2024  
**Maintainer:** Government of Canada - PCDM Team
