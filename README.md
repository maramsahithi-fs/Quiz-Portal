# Quiz Portal

A full-stack Quiz Portal built using **Spring Boot Microservices, Spring Cloud, JWT Authentication, MySQL, HTML, CSS, Bootstrap, and JavaScript**.

![Quiz Portal Banner](screenshots/dashboard.jpeg)

This project demonstrates a microservices-based architecture with secure authentication, RESTful APIs, service discovery using Eureka, API Gateway, and a responsive frontend. It allows users to register, log in, create quizzes, browse quizzes, and attempt quizzes through an intuitive interface.
---

## Features

### Authentication
- User Registration
- User Login
- JWT Authentication
- Protected Routes
- Secure API Gateway

### Quiz Management
- Create Quiz
- View All Quizzes
- Start Quiz
- Submit Quiz
- Instant Score Calculation

### Question Management
- Add Questions
- Category-wise Questions
- Difficulty Levels
- Random Question Generation

### Frontend
- Responsive Dashboard
- Create Quiz Page
- View Quizzes Page
- Quiz Attempt Page
- Bootstrap UI
- JavaScript Fetch API Integration

---

# Microservices Architecture

```
                    Frontend
          (HTML + CSS + JavaScript)
                    │
                    ▼
              API Gateway (8765)
                    │
     ┌──────────────┼──────────────┐
     ▼              ▼              ▼
Auth Service   Question Service   Quiz Service
                    │
                    ▼
                 MySQL Databases
```

---

# Tech Stack

### Backend
- Java 21
- Spring Boot
- Spring Security
- Spring Cloud Gateway
- Spring Cloud Eureka
- Spring Data JPA
- OpenFeign
- JWT Authentication
- Maven

### Frontend
- HTML5
- CSS3
- Bootstrap 5
- JavaScript (ES6)

### Database
- MySQL

---

# Project Structure

```
Quiz-Portal/
│
├── api-gateway/
├── auth-service/
├── question-service/
├── quiz-service/
├── quizFrontend/
├── database/ 
│   ├── questiondb.sql
│   └── quizdb.sql
│
└── README.md
```

---

# Prerequisites

Install the following before running the project:

- Java 21
- Maven
- MySQL
- PostMan
- Eclipse / IntelliJ IDEA
- Git

---

# Database Setup

Create the following databases:

```sql 
CREATE DATABASE questiondb;
CREATE DATABASE quizdb;
```

Import the SQL files from the **database** folder.

---

# Configure MySQL

Update the `application.properties` file of each microservice.

```properties
spring.datasource.username=your_username
spring.datasource.password=your_password
```

---

# Run the Project

Start the services in the following order:

1. Eureka Server
2. API Gateway
3. Auth Service
4. Question Service
5. Quiz Service

After all services are running, open the frontend.

Example:

```
quizFrontend/login.html
```

using Live Server.

---

# Application Flow

1. Register a new account.
2. Login using your credentials.
3. Access the Dashboard.
4. Create a Quiz.
5. View Available Quizzes.
6. Start a Quiz.
7. Submit Answers.
8. View Your Score.

---

# Authentication

JWT Authentication is implemented.

Public Endpoints:

- Login
- Signup

Protected Endpoints:

- Dashboard
- Create Quiz
- View Quizzes
- Start Quiz
- Submit Quiz

---

## Acknowledgements 

The initial version of this project was inspired by the YouTube tutorial by **<Telusko>**.

The tutorial was used to learn the basic microservices architecture.

The current project has been significantly extended with new backend features, frontend development, authentication, security, and UI improvements.

I independently extended the project by implementing several additional features, including:

- JWT Authentication
- API Gateway Security
- User Login & Registration
- Responsive Frontend (HTML, CSS, Bootstrap, JavaScript)
- Dashboard UI
- Quiz Creation Interface
- View Quizzes Page
- Quiz Attempt Flow
- Result Page
- Protected Routes
- Improved User Experience
- Various backend and frontend enhancements

This project has evolved beyond the original tutorial and is being continuously improved as a personal learning and portfolio project.

# Screenshots 

### Login Page

![Login Page](screenshots/login.jpeg)

---

### Signup Page

![Signup Page](screenshots/signup.jpeg)

---

### Dashboard

![Dashboard](screenshots/dashboard.jpeg)

---

### Create Quiz

![Create Quiz](screenshots/createQuiz.jpeg)

---

### View Quizzes

![View Quizzes](screenshots/viewQuizzes.jpeg)

---

### Quiz Page

![Quiz Page](screenshots/quizPage.jpeg)

---

### Result Page

![Result Page](screenshots/result.jpeg)

---

# Future Improvements

- Result Service
- User-wise Quiz History
- Leaderboard
- Timer
- Pagination
- Admin Panel
- Profile Management
- Quiz Categories
- Search & Filter
- Dark Mode

---

# Contributing

Contributions are welcome.

Feel free to fork this repository and create a pull request.

---

# License

This project is developed for learning purposes.

---

## Author

**Maram Sahithi**

GitHub: https://github.com/maramsahithi-fs
