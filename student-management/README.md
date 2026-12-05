# Student Management System

A complete, beginner-friendly REST API for managing student records built with Spring Boot 3.x, Spring Data JPA, and H2 Database.

## 📋 Table of Contents

- [Project Overview](#project-overview)
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)
- [Installation & Setup](#installation--setup)
- [Running the Application](#running-the-application)
- [API Endpoints](#api-endpoints)
- [Database Schema](#database-schema)
- [Error Handling](#error-handling)
- [Testing](#testing)
- [Build & Deployment](#build--deployment)

---

## 🎯 Project Overview

The **Student Management System** is a fully functional REST API backend for managing student information. It provides complete CRUD (Create, Read, Update, Delete) operations with input validation, error handling, and a clean layered architecture following Spring Boot best practices.

**Perfect for:** Java beginners, portfolio projects, learning Spring Boot architecture, and production-ready REST API development.

**Key Highlight:** No external database setup required - uses embedded H2 database for immediate testing.

---

## ✨ Features

### Core Functionality
- ✅ **Create Students** - Add new student records with validation
- ✅ **Read Students** - Retrieve all students or search by ID
- ✅ **Update Students** - Modify student information (partial updates supported)
- ✅ **Delete Students** - Remove student records
- ✅ **Email Search** - Find students by email address

### Technical Features
- 🔒 **Input Validation** - All fields validated with meaningful error messages
- 🛡️ **Error Handling** - Global exception handler for consistent error responses
- 🗄️ **Database Constraints** - Email uniqueness, age range validation (15-60)
- 🌐 **CORS Enabled** - Cross-origin requests supported
- 📝 **Comprehensive Logging** - DEBUG level logging for troubleshooting
- 🔄 **Partial Updates** - PUT endpoint supports updating only specific fields
- 📱 **JSON API** - RESTful design with proper HTTP status codes

---

## 🛠️ Technologies Used

| Component | Technology | Version |
|-----------|-----------|---------|
| **Language** | Java | 17 |
| **Framework** | Spring Boot | 3.3.0 |
| **Web Framework** | Spring Web | 6.1.8 |
| **ORM** | Spring Data JPA | 3.1.5 |
| **Database** | H2 Database | 2.2.224 |
| **Persistence** | Hibernate | 6.5.2 |
| **Validation** | Jakarta Validation | 3.0.2 |
| **Build Tool** | Maven | 3.10+ |
| **Server** | Apache Tomcat | 10.1.24 (Embedded) |

---

## 📂 Project Structure

```
student-management/
│
├── src/main/java/com/siddesh/student_management/
│   ├── StudentManagementApplication.java          # Spring Boot main application class
│   │
│   ├── controller/
│   │   └── StudentController.java                 # REST API endpoints
│   │
│   ├── service/
│   │   └── StudentService.java                    # Business logic layer
│   │
│   ├── repository/
│   │   └── StudentRepository.java                 # Data access layer (JPA)
│   │
│   ├── entity/
│   │   └── Student.java                           # JPA entity with annotations
│   │
│   └── exception/
│       ├── GlobalExceptionHandler.java            # Centralized error handling
│       └── ResourceNotFoundException.java         # Custom exception class
│
├── src/main/resources/
│   └── application.properties                     # Spring Boot configuration
│
├── src/test/java/
│   └── StudentManagementApplicationTests.java     # Basic application tests
│
├── pom.xml                                        # Maven dependencies
├── .gitignore                                     # Git ignore rules
├── README.md                                      # This file
├── PROJECT_SUMMARY.md                             # Quick reference guide
└── VERIFICATION_REPORT.md                         # Detailed test results

```

### Layer Responsibilities

1. **Entity Layer** (`Student.java`)
   - Defines database schema
   - Contains field validations
   - Specifies constraints (age range, email uniqueness)

2. **Repository Layer** (`StudentRepository.java`)
   - Handles database operations
   - Extends `JpaRepository` for automatic CRUD methods
   - Custom query methods for email search

3. **Service Layer** (`StudentService.java`)
   - Business logic implementation
   - Data validation and processing
   - Transaction management

4. **Controller Layer** (`StudentController.java`)
   - REST API endpoints
   - Request/response handling
   - HTTP status code management

5. **Exception Layer** (`GlobalExceptionHandler.java`)
   - Centralized error handling
   - Consistent error response format
   - Validation error details

---

## 🚀 Installation & Setup

### Prerequisites

Ensure you have the following installed:

- **Java 17** or higher
  ```bash
  java -version
  ```
- **Maven 3.10** or higher
  ```bash
  mvn -version
  ```
- **Git** (for version control)
  ```bash
  git --version
  ```

### Step 1: Clone or Download the Project

```bash
# Clone from GitHub (once uploaded)
git clone https://github.com/YOUR_USERNAME/student-management.git
cd student-management

# OR download and extract the ZIP file
# Then navigate to the project directory
```

### Step 2: Verify Dependencies

```bash
# This command downloads all dependencies (first time only)
mvn clean install
```

### Step 3: Build the Project

```bash
# Clean previous builds and compile
mvn clean compile
```

### Step 4: Run Tests

```bash
# Execute unit tests
mvn test
```

---

## ▶️ Running the Application

### Method 1: Using Maven (Recommended)

```bash
cd c:\Users\Asus\Downloads\_student-management\student-management

mvn spring-boot:run
```

**Output Example:**
```
Tomcat started on port 60040 (http) with context path '/'
Started StudentManagementApplication in 4.233 seconds
```

The application will start on a **dynamic port** (auto-assigned if 8080 is unavailable).

### Method 2: Using Java Command

```bash
# Build the JAR file
mvn clean package

# Run the JAR
java -jar target/student-management-0.0.1-SNAPSHOT.jar
```

### Method 3: IDE Integration

- **IntelliJ IDEA:** Right-click `StudentManagementApplication.java` → Run
- **Eclipse:** Right-click project → Run As → Spring Boot App
- **VS Code:** Use Spring Boot Dashboard extension

### Accessing the Application

Once started, the application runs on:
- **API Base URL:** `http://localhost:PORT/api/students`
- **H2 Console:** `http://localhost:PORT/h2-console`

Replace `PORT` with the actual port (check console output).

---

## 📡 API Endpoints

### Base URL
```
http://localhost:PORT/api/students
```

Replace `PORT` with the actual port number displayed in console.

---

### 1️⃣ POST - Create a New Student

**Endpoint:** `POST /api/students`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john.doe@example.com",
  "course": "Computer Science",
  "age": 20
}
```

**Response:** `201 Created`
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john.doe@example.com",
  "course": "Computer Science",
  "age": 20
}
```

**Validation Rules:**
- `name`: 2-100 characters, cannot be blank
- `email`: Valid email format, must be unique
- `course`: 2-50 characters, cannot be blank
- `age`: Integer between 15-60

**cURL Example:**
```bash
curl -X POST http://localhost:60040/api/students \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john.doe@example.com",
    "course": "Computer Science",
    "age": 20
  }'
```

---

### 2️⃣ GET - Retrieve All Students

**Endpoint:** `GET /api/students`

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john.doe@example.com",
    "course": "Computer Science",
    "age": 20
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "course": "Data Science",
    "age": 21
  }
]
```

**cURL Example:**
```bash
curl -X GET http://localhost:60040/api/students
```

**Postman:**
- Method: `GET`
- URL: `http://localhost:60040/api/students`
- Click Send

---

### 3️⃣ GET - Retrieve Student by ID

**Endpoint:** `GET /api/students/{id}`

**Example:** `GET /api/students/1`

**Response:** `200 OK`
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john.doe@example.com",
  "course": "Computer Science",
  "age": 20
}
```

**Error Response:** `404 Not Found`
```json
"Student with ID 1 not found"
```

**cURL Example:**
```bash
curl -X GET http://localhost:60040/api/students/1
```

---

### 4️⃣ PUT - Update Student Information

**Endpoint:** `PUT /api/students/{id}`

**Example:** `PUT /api/students/1`

**Request Body (Partial Update):**
```json
{
  "name": "John Updated",
  "age": 21
}
```

**Response:** `200 OK`
```json
{
  "id": 1,
  "name": "John Updated",
  "email": "john.doe@example.com",
  "course": "Computer Science",
  "age": 21
}
```

**Features:**
- ✅ Partial updates supported (only provide fields to update)
- ✅ Existing email is preserved if not changed
- ✅ Course and other fields retained if not in request

**cURL Example:**
```bash
curl -X PUT http://localhost:60040/api/students/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Updated",
    "age": 21
  }'
```

---

### 5️⃣ DELETE - Remove Student Record

**Endpoint:** `DELETE /api/students/{id}`

**Example:** `DELETE /api/students/1`

**Response:** `200 OK`
```json
"Student with ID 1 deleted successfully"
```

**Error Response:** `404 Not Found`
```json
"Error: Student with ID 1 not found"
```

**cURL Example:**
```bash
curl -X DELETE http://localhost:60040/api/students/1
```

---

### 6️⃣ GET - Search Student by Email

**Endpoint:** `GET /api/students/search/by-email?email={email}`

**Example:** `GET /api/students/search/by-email?email=john.doe@example.com`

**Response:** `200 OK`
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john.doe@example.com",
  "course": "Computer Science",
  "age": 20
}
```

**cURL Example:**
```bash
curl -X GET "http://localhost:60040/api/students/search/by-email?email=john.doe@example.com"
```

---

## 🗄️ Database Schema

### Students Table

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    course VARCHAR(50) NOT NULL,
    age INTEGER NOT NULL CHECK (age >= 15 AND age <= 60)
);
```

### Constraints
- **Primary Key:** `id` (auto-generated)
- **Unique:** `email` (no duplicate emails)
- **Check:** `age` between 15 and 60 years old
- **Not Null:** All fields required

### Sample Data Structure
| id | name | email | course | age |
|----|------|-------|--------|-----|
| 1 | John Doe | john.doe@example.com | Computer Science | 20 |
| 2 | Jane Smith | jane.smith@example.com | Data Science | 21 |
| 3 | Bob Johnson | bob.johnson@example.com | Web Development | 19 |

---

## ⚠️ Error Handling

The application implements centralized error handling with consistent response format:

### Error Response Format
```json
{
  "timestamp": "2026-12-06T10:30:45.123+05:30",
  "status": 400,
  "message": "Validation failed",
  "details": [
    "age must be between 15 and 60"
  ],
  "path": "/api/students"
}
```

### Common Error Scenarios

#### 1. Validation Error (400 Bad Request)
**Cause:** Invalid input data
```json
{
  "status": 400,
  "message": "Validation failed",
  "details": [
    "name cannot be blank",
    "age must be between 15 and 60"
  ]
}
```

#### 2. Duplicate Email (400 Bad Request)
**Cause:** Email already exists
```json
{
  "status": 400,
  "message": "Error: Email is already in use"
}
```

#### 3. Student Not Found (404 Not Found)
**Cause:** Invalid student ID
```json
{
  "status": 404,
  "message": "Student with ID 999 not found"
}
```

#### 4. Server Error (500 Internal Server Error)
**Cause:** Unexpected server issue
```json
{
  "status": 500,
  "message": "An unexpected error occurred"
}
```

---

## 🧪 Testing

### Unit Tests

Run all tests:
```bash
mvn test
```

### Manual API Testing Tools

Choose any of these tools to test the API:

#### 1. **Postman** (Recommended for beginners)
- Download: https://www.postman.com/downloads/
- Import or manually create requests for each endpoint
- Save requests in collections for reuse

#### 2. **Insomnia**
- Download: https://insomnia.rest/
- User-friendly interface similar to Postman

#### 3. **curl** (Command line)
```bash
# Create student
curl -X POST http://localhost:60040/api/students \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","email":"test@test.com","course":"CS","age":20}'

# Get all
curl http://localhost:60040/api/students

# Get by ID
curl http://localhost:60040/api/students/1

# Update
curl -X PUT http://localhost:60040/api/students/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Updated"}'

# Delete
curl -X DELETE http://localhost:60040/api/students/1
```

#### 4. **VS Code REST Client Extension**
Create a `requests.http` file:
```
POST http://localhost:60040/api/students
Content-Type: application/json

{
  "name": "Test Student",
  "email": "test@example.com",
  "course": "CS",
  "age": 20
}

###

GET http://localhost:60040/api/students

###

GET http://localhost:60040/api/students/1
```

---

## 🔨 Build & Deployment

### Build JAR File

```bash
mvn clean package
```

**Output:** `target/student-management-0.0.1-SNAPSHOT.jar`

### Run JAR File

```bash
java -jar target/student-management-0.0.1-SNAPSHOT.jar
```

### View Dependencies

```bash
mvn dependency:tree
```

### Skip Tests During Build

```bash
mvn clean package -DskipTests
```

### Generate Project Reports

```bash
# Javadoc
mvn javadoc:javadoc

# Code coverage (requires plugin)
mvn cobertura:cobertura
```

---

## 📚 Project Documentation

Additional documentation files included:

1. **VERIFICATION_REPORT.md** - Detailed test results and verification
2. **PROJECT_SUMMARY.md** - Quick reference guide and next steps

---

## 💡 Code Examples for Learning

This project demonstrates key Spring Boot concepts:

### Example 1: REST Controller
See `StudentController.java` for:
- @RestController and @RequestMapping
- @GetMapping, @PostMapping, @PutMapping, @DeleteMapping
- @PathVariable and @RequestBody parameters
- ResponseEntity for HTTP responses

### Example 2: JPA Entity
See `Student.java` for:
- @Entity and @Table annotations
- @Id and @GeneratedValue for primary key
- @Column for field customization
- Validation annotations (@NotBlank, @Email, @Min, @Max)

### Example 3: Repository
See `StudentRepository.java` for:
- Extending JpaRepository
- Automatic CRUD method generation
- Custom query methods

### Example 4: Service Layer
See `StudentService.java` for:
- Business logic implementation
- @Service annotation
- @Transactional for database transactions
- Error handling

### Example 5: Exception Handling
See `GlobalExceptionHandler.java` for:
- @RestControllerAdvice for global error handling
- @ExceptionHandler for specific exceptions
- Consistent error response format

---

## 🤝 Contributing

This is a learning project. Feel free to:
- ✅ Fork and modify for your own use
- ✅ Add new features
- ✅ Improve error handling
- ✅ Add more complex business logic
- ✅ Extend with authentication/authorization

---

## 📝 License

This project is provided as-is for educational purposes.

---

## 🚀 Next Steps

1. **Clone/Download** this repository
2. **Run** `mvn clean install` to download dependencies
3. **Start** the application with `mvn spring-boot:run`
4. **Test** using Postman or curl
5. **Study** the code to learn Spring Boot architecture
6. **Modify** and extend with your own features
7. **Deploy** to a cloud platform (Heroku, AWS, Azure, etc.)

---

## ❓ Frequently Asked Questions

**Q: Can I use a different database?**
A: Yes! Replace H2 with MySQL, PostgreSQL, or any JPA-compatible database in pom.xml and application.properties.

**Q: How do I add authentication?**
A: Add Spring Security dependency and create authentication endpoints in the controller.

**Q: Can I deploy this to the cloud?**
A: Yes! This project can be deployed to Heroku, AWS, Azure, Google Cloud, etc.

**Q: Why H2 database?**
A: H2 is embedded, requires no setup, perfect for learning and testing without external dependencies.

**Q: How do I extend this project?**
A: Add more endpoints, integrate with other services, add file uploads, implement search filters, etc.

---

## 📞 Support

For issues or questions:
1. Check the error messages in the console
2. Review the VERIFICATION_REPORT.md for test results
3. Refer to Spring Boot documentation: https://spring.io/projects/spring-boot
4. Check stack traces for detailed error information

---

## ✅ Project Verification

- ✅ All 5 CRUD operations working
- ✅ Input validation implemented
- ✅ Error handling in place
- ✅ Database constraints enforced
- ✅ Tests passing
- ✅ Ready for GitHub and portfolio

---

**Created:** December 2026  
**Technology:** Java 17, Spring Boot 3.3.0, H2 Database  
**Status:** Production Ready ✅

**Happy coding!** 🚀
