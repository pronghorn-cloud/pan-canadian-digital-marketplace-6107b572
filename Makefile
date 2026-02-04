.PHONY: help install dev build test lint format clean docker-build docker-run docker-compose-up docker-compose-down db-check db-migrate db-seed db-reset

# Default target
.DEFAULT_GOAL := help

# Colors for terminal output
COLOR_RESET = \033[0m
COLOR_BLUE = \033[34m
COLOR_GREEN = \033[32m

help: ## Show this help message
	@echo "$(COLOR_BLUE)Pan-Canadian Digital Marketplace - Build Commands$(COLOR_RESET)"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "$(COLOR_GREEN)%-20s$(COLOR_RESET) %s\n", $$1, $$2}'

install: ## Install dependencies
	@echo "$(COLOR_BLUE)Installing dependencies...$(COLOR_RESET)"
	npm install

dev: ## Start development server
	@echo "$(COLOR_BLUE)Starting development server...$(COLOR_RESET)"
	npm run dev

build: ## Build for production
	@echo "$(COLOR_BLUE)Building for production...$(COLOR_RESET)"
	npm run build

preview: ## Preview production build
	@echo "$(COLOR_BLUE)Previewing production build...$(COLOR_RESET)"
	npm run preview

test: ## Run tests
	@echo "$(COLOR_BLUE)Running tests...$(COLOR_RESET)"
	npm run test

test-ui: ## Run tests with UI
	@echo "$(COLOR_BLUE)Running tests with UI...$(COLOR_RESET)"
	npm run test:ui

test-coverage: ## Run tests with coverage
	@echo "$(COLOR_BLUE)Running tests with coverage...$(COLOR_RESET)"
	npm run test:coverage

lint: ## Run linter
	@echo "$(COLOR_BLUE)Running linter...$(COLOR_RESET)"
	npm run lint

lint-fix: ## Fix linting issues
	@echo "$(COLOR_BLUE)Fixing linting issues...$(COLOR_RESET)"
	npm run lint:fix

format: ## Format code
	@echo "$(COLOR_BLUE)Formatting code...$(COLOR_RESET)"
	npm run format

format-check: ## Check code formatting
	@echo "$(COLOR_BLUE)Checking code formatting...$(COLOR_RESET)"
	npm run format:check

typecheck: ## Run TypeScript type checking
	@echo "$(COLOR_BLUE)Running type checking...$(COLOR_RESET)"
	npm run typecheck

validate: ## Run all validation checks
	@echo "$(COLOR_BLUE)Running all validation checks...$(COLOR_RESET)"
	npm run validate

clean: ## Clean build artifacts and dependencies
	@echo "$(COLOR_BLUE)Cleaning build artifacts...$(COLOR_RESET)"
	npm run clean

docker-build: ## Build Docker image
	@echo "$(COLOR_BLUE)Building Docker image...$(COLOR_RESET)"
	docker build -t pcdm:latest .

docker-run: ## Run Docker container
	@echo "$(COLOR_BLUE)Running Docker container...$(COLOR_RESET)"
	docker run -p 3000:80 --name pcdm-app pcdm:latest

docker-compose-up: ## Start services with Docker Compose
	@echo "$(COLOR_BLUE)Starting services with Docker Compose...$(COLOR_RESET)"
	docker-compose up -d

docker-compose-down: ## Stop services with Docker Compose
	@echo "$(COLOR_BLUE)Stopping services with Docker Compose...$(COLOR_RESET)"
	docker-compose down

docker-compose-logs: ## View Docker Compose logs
	@echo "$(COLOR_BLUE)Viewing Docker Compose logs...$(COLOR_RESET)"
	docker-compose logs -f

setup: install ## Initial project setup
	@echo "$(COLOR_BLUE)Setting up project...$(COLOR_RESET)"
	@cp -n .env.example .env || true
	@echo "$(COLOR_GREEN)Setup complete! Don't forget to configure your .env file.$(COLOR_RESET)"

db-check: ## Check database connection
	@echo "$(COLOR_BLUE)Checking database connection...$(COLOR_RESET)"
	npm run db:check

db-migrate: ## Run database migrations
	@echo "$(COLOR_BLUE)Running database migrations...$(COLOR_RESET)"
	npm run migrate

db-seed: ## Seed database with initial data
	@echo "$(COLOR_BLUE)Seeding database...$(COLOR_RESET)"
	npm run seed

db-reset: ## Reset database (migrate + seed)
	@echo "$(COLOR_BLUE)Resetting database...$(COLOR_RESET)"
	npm run db:reset

db-stats: ## View database statistics
	@echo "$(COLOR_BLUE)Viewing database statistics...$(COLOR_RESET)"
	npm run db:stats