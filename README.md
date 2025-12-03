# dbt Tutorial: Deployment Workflows

Workshop repository for learning trunk-based and GitFlow deployment strategies with dbt Core and PostgreSQL.

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- Git

### Setup

1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/dbt-tutorial.git
cd dbt-tutorial
```

2. Start the services:
```bash
docker compose up -d
```

3. Load seed data and run models:
```bash
docker exec -it dbt_core dbt seed
docker exec -it dbt_core dbt run
docker exec -it dbt_core dbt test
```

4. Access pgAdmin:
- URL: http://localhost:8080
- Email: admin@datumlabs.io
- Password: admin

### Useful Commands
```bash
# dbt commands
docker exec -it dbt_core dbt run
docker exec -it dbt_core dbt test
docker exec -it dbt_core dbt run --select model_name
docker exec -it dbt_core dbt run --target qa

# PostgreSQL commands
docker exec -it dbt_postgres psql -U dbt_user -d analytics

# View schemas
docker exec -it dbt_postgres psql -U dbt_user -d analytics -c "\dn"

# View tables in a schema
docker exec -it dbt_postgres psql -U dbt_user -d analytics -c "\dt dev.*"
```

## 📚 Workshop Sections

### Section 1: Trunk-Based Workflow
- Simple, fast development cycle
- Feature branches merge directly to main
- Continuous deployment

### Section 2: GitFlow Workflow
- Structured release process
- QA environment for testing
- Scheduled production releases

## 🏗️ Project Structure
```
dbt-tutorial/
├── models/
│   ├── staging/          # Cleaned source data
│   └── marts/            # Business logic models
├── seeds/                # Sample CSV data
├── tests/                # Custom tests
├── macros/               # Reusable SQL
└── .github/workflows/    # CI/CD pipelines
```

## 📖 Resources

- [dbt Documentation](https://docs.getdbt.com/)
- [Workshop Slides](./slides/)
- [Datum Labs](https://datumlabs.io)
```

### 14. `.gitignore`
```
# dbt
target/
dbt_packages/
logs/
*.log

# Python
__pycache__/
*.py[cod]
*$py.class
.Python
env/
venv/

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
*.swo

# Docker
postgres_data/
