# Employee Management System

A Java application for managing employee records and generating pay reports, backed by MySQL. Currently a console app, being converted into a Spring Boot REST API.

## Tech Stack

- Java 17+
- MySQL
- JDBC (current) → Spring Boot, Spring Data JPA (in progress)
- Maven
- Docker Compose (planned)

## Features

**Implemented**
- Add employees
- Search by SSN, name, or employee ID
- Bulk salary increase by salary range and percentage
- Monthly pay reports by division and by job title

**Planned**
- Full CRUD REST API
- Input validation and global exception handling
- Pagination and filtering
- Unit and integration tests (JUnit, MockMvc)
- Swagger/OpenAPI documentation
- SSN masking/encryption
- Monthly pay statements
- Authentication (Spring Security + JWT)

## Getting Started

### Prerequisites
- JDK 17+
- Docker Desktop
- Maven

### Setup
1. Clone the repo:
   ```bash
   git clone https://github.com/ZdotOrg/employee-mgmt-system.git
   cd employee-mgmt-system
   ```
2. Start the database:
   ```bash
   docker compose up -d
   ```
   This starts MySQL 8 in a container named `emp-mysql` and runs `db/schema.sql` on first startup, creating the `employee_management` database with sample data.
3. Verify it's running:
   ```bash
   docker ps
   docker exec -it emp-mysql mysql -uroot -proot -e "SELECT * FROM employee_management.employees;"
   ```
4. Run the application. *(Steps will be updated after the Spring Boot conversion.)*

### Connecting with a SQL client (e.g., SQLTools)
| Setting  | Value                 |
|----------|-----------------------|
| Host     | `localhost`           |
| Port     | `3306`                |
| User     | `root`                |
| Password | `root`                |
| Database | `employee_management` |

### Resetting the database
```bash
docker compose down -v
docker compose up -d
```
This deletes the data volume, so `schema.sql` runs again from scratch.
> Setup steps will be updated as the Spring Boot conversion is completed.

## Roadmap

- [x] Console-based CRUD and reports
- [x] `schema.sql` with sample data
- [x] Docker Compose for MySQL
- [ ] Migrate to Spring Boot REST API
- [ ] Validation and error handling
- [ ] Tests
- [ ] API documentation
- [ ] Security improvements

## License

TBD