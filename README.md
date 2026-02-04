# Pan Canadian Digital Marketplace

The Pan Canadian Digital Marketplace (PCDM) is a national procurement collaboration platform proposed by Alberta at the Federal Provincial Territorial (FPT) Digital Trust & Cybersecurity table.

## Quick Start

### Prerequisites

- Node.js >= 18.0.0
- npm >= 9.0.0
- Docker & Docker Compose (for containerized deployment)

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd pan-canadian-digital-marketplace

# Install dependencies
npm install

# Setup environment
cp .env.example .env
# Edit .env with your configuration

# Start development server
npm run dev
```

The application will be available at `http://localhost:3000`.

## Database Configuration

PCDM uses an external PostgreSQL database hosted on Render.com.

### Connection String

```
postgresql://pan_canadian_digital_marketplace_user:SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0@dpg-d61rq4chg0os73df263g-a/pan_canadian_digital_marketplace
```

### Environment Variables

Add the following to your `.env` file:

```bash
DATABASE_URL="postgresql://pan_canadian_digital_marketplace_user:SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0@dpg-d61rq4chg0os73df263g-a/pan_canadian_digital_marketplace"
DB_HOST="dpg-d61rq4chg0os73df263g-a"
DB_PORT="5432"
DB_NAME="pan_canadian_digital_marketplace"
DB_USER="pan_canadian_digital_marketplace_user"
DB_PASSWORD="SyyCqRajJqiHC0BFkncIvu0KmM5H0Gw0"
DB_SSL="true"
```

### Database Commands

```bash
# Check database connection
make db-check
# or
npm run db:check

# Run migrations
make db-migrate
# or
npm run migrate

# Seed database
make db-seed
# or
npm run seed

# Reset database (migrate + seed)
make db-reset
# or
npm run db:reset
```

## Development

```bash
# Start development server
npm run dev

# Run tests
npm run test

# Run linter
npm run lint

# Format code
npm run format

# Type checking
npm run typecheck

# Run all validations
npm run validate
```

## Building

```bash
# Build for production
npm run build

# Preview production build
npm run preview
```

## Docker

```bash
# Build Docker image
make docker-build

# Run with Docker Compose
make docker-compose-up

# View logs
make docker-compose-logs

# Stop services
make docker-compose-down
```

## Documentation

For detailed build, deployment, and configuration instructions, see:

- [BUILD.md](./BUILD.md) - Comprehensive build and deployment guide
- [Database Configuration](./BUILD.md#database-configuration) - Detailed database setup

## Security Notes

⚠️ **Important:**
- Never commit `.env` files to version control
- Rotate database credentials regularly
- Always use SSL/TLS for database connections
- Keep dependencies up to date: `npm audit fix`

## Tech Stack

- **Frontend**: React 18, TypeScript, Vite
- **Styling**: Tailwind CSS
- **State Management**: Zustand, React Query
- **Forms**: React Hook Form, Zod
- **Database**: PostgreSQL 15+ (Render.com)
- **Deployment**: Docker, Nginx

## License

MIT

## Support

For issues and questions, please contact the PCDM development team.

