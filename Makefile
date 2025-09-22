.PHONY: help install install-dev test test-cov lint format clean build upload docs

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Install the package
	pip install -e .

install-dev: ## Install development dependencies
	pip install -r requirements-dev.txt
	pip install -e .

test: ## Run tests
	python manage.py test django_health

test-cov: ## Run tests with coverage
	coverage run --source='.' manage.py test django_health
	coverage report
	coverage html

lint: ## Run linting
	flake8 django_health/
	isort --check-only django_health/

format: ## Format code
	black django_health/
	isort django_health/

clean: ## Clean up build artifacts
	rm -rf build/
	rm -rf dist/
	rm -rf *.egg-info/
	rm -rf .coverage
	rm -rf htmlcov/
	find . -type d -name __pycache__ -delete
	find . -type f -name "*.pyc" -delete

build: clean ## Build package
	python -m build

upload: build ## Upload to PyPI
	twine upload dist/*

docs: ## Build documentation
	cd docs && make html

migrate: ## Run database migrations
	python manage.py migrate

makemigrations: ## Create database migrations
	python manage.py makemigrations django_health

shell: ## Start Django shell
	python manage.py shell

runserver: ## Start development server
	python manage.py runserver

health-check: ## Run health checks
	python manage.py run_health_checks --save-results --verbose

cleanup: ## Cleanup old health data
	python manage.py cleanup_health_data --days 7

superuser: ## Create superuser
	python manage.py createsuperuser
