# Collaby

**Collaby** is a self-hosted collaboration and messaging platform designed to support team communication, automation, and data management.  
It integrates a **Go-based backend** with a **Vue 3 (Vite) frontend** and utilizes **Docker** for simplified deployment and scalability.

---

## 1. Overview

Collaby provides a modular, multi-tenant communication system that supports role-based access control, message automation, and integration with external services.  
It can be deployed locally for development or containerized for production environments.

---

## 2. Key Technologies

| Component     | Technology Used  |
|----------------|------------------|
| Backend        | Go (Golang) |
| Frontend       | Vue 3 (Vite) |
| Database       | PostgreSQL |
| Containerization | Docker, Docker Compose |

---

## 3. Features

- Multi-tenant inbox and conversations  
- Role-based access control and permissions  
- Automation and macros  
- Customer satisfaction (CSAT) surveys  
- Webhooks and external integrations  
- Rich media attachments  
- Activity logs and auditing  

---

## 4. Installation and Setup

### 4.1 Prerequisites

- Docker and Docker Compose installed  
- (For local development) Go 1.18+ and Node.js 16+  

---

### 4.2 Using Docker (Recommended)

1. Copy the sample configuration file:
   ```bash
   cp ./config.sample.toml ./config.toml
Edit config.toml with your database credentials and preferred settings.

Build and start the services:

bash
Copy code
docker-compose up -d --build
Verify the running containers:

bash
Copy code
docker-compose ps
docker-compose logs -f
The application will be available on the ports defined in config.toml.

4.3 Local Development Setup
Backend (Go API)
Ensure PostgreSQL is running and configured in config.toml.

Initialize the database schema:

bash
Copy code
psql -h localhost -U postgres -d collaby -f schema.sql
Run the backend service:

bash
Copy code
go run ./cmd
Frontend (Vue Application)
Navigate to the frontend directory:

bash
Copy code
cd frontend
pnpm install
pnpm run dev
The development server will run at http://localhost:5173.

5. Configuration
Main configuration file: config.toml

Sample configuration: config.sample.toml

Update database connections, ports, and integrations as required.

Environment variables can be used to override sensitive parameters.

6. Database
Schema definitions are available in schema.sql.

Example dataset: sample_data.sql.

For production, apply migrations or review SQL files before use.

7. Testing
Backend Tests
bash
Copy code
go test ./... -v
Frontend Tests
bash
Copy code
cd frontend
pnpm run test
End-to-end (E2E) testing is available under frontend/cypress.

8. Troubleshooting
Issue	Possible Solution
Backend cannot connect to the database	Verify config.toml credentials and ensure the database container is running.
Frontend cannot access API	Check API base URL in frontend/vite.config.js or environment variables.
Services not starting	Use docker-compose logs -f to identify startup errors.

9. License
This project is distributed under the terms specified in the LICENSE file located in the repository root.

10. Summary

Collaby demonstrates a modern full-stack application using Go, Vue.js, and PostgreSQL, emphasizing modularity, scalability, and container-based deployment.
It serves as a practical implementation of backend–frontend integration, database connectivity, and DevOps workflow using Docker.
