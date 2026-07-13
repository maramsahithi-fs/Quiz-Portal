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
- Browse Available Quizzes
- Start Quiz
- Submit Quiz
- Instant Score Calculation

### Question Management
- Add Questions
- Category-wise Questions
- Difficulty Levels
- Random Question Generation

### Result Management
- Automatic Result Storage
- View Current Quiz Result
- View Previous Quiz Attempts
- User-specific Result History

### Frontend
- Responsive Dashboard
- Create Quiz Page
- My Quizzes Page
- My Results Page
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
     ┌──────────────┼──────────────┬──────────────┐
     ▼              ▼              ▼              ▼
Auth Service   Question Service   Quiz Service   Result Service
                    │                  │               │
                    └──────────────┬───└───────────────┘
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
├── service-registryy/
├── questionService/
├── quizService/
├── resultService/
├── quizFrontend/
├── database/ 
│   ├── questiondb.sql
│   ├── quizdb.sql
│   └── resultdb.sql
│
└── README.md
```
---

# Prerequisites

Install the following before running the project:

- Java 21
- Maven
- MySQL
- Eclipse / IntelliJ IDEA
- Git

---

# Database Setup

Create the following databases:

```sql 
CREATE DATABASE questiondb;
CREATE DATABASE quizdb;
CREATE DATABASE resultdb;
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
6. Result Service

After all services are running, open the frontend.

Example:

```
frontend/login.html
```

using Live Server.

---

# Application Flow

1. Register a new account.
2. Login using your credentials.
3. Access the Dashboard.
4. Create a Quiz.
5. View Your Quizzes.
6. Browse Available Quizzes.
7. Start a Quiz.
8. Submit Answers.
9. View Your Score.
10. Review Previous Quiz Results.

---

# Authentication

JWT Authentication is implemented.

Public Endpoints:

- Login
- Signup

Protected Endpoints:

- Dashboard
- Create Quiz
- My Quizzes
- View Quizzes
- Start Quiz
- Submit Quiz
- My Results

---

## Acknowledgements 

The initial version of this project was inspired by the YouTube tutorial by **<Telusko>**. 

The tutorial served as a foundation for understanding Spring Boot Microservices.

This project has been significantly extended into a complete Quiz Portal by independently implementing numerous additional features, including:

- JWT Authentication
- Spring Cloud API Gateway
- Eureka Service Discovery
- Result Service Microservice
- Quiz Ownership (User-specific quizzes)
- My Results (Quiz History)
- Responsive Frontend using HTML, CSS, Bootstrap, and JavaScript
- Secure Protected Routes
- Quiz Creation Interface
- Dashboard UI
- Improved User Experience
- MySQL Database Integration
- RESTful APIs using Spring Boot
- OpenFeign Communication between Microservices
- Various backend and frontend improvements

This repository is intended as a learning and portfolio project and continues to evolve with new features.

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

### My Quizzes

![My Quizzes](screenshots/myQuizzes.jpeg)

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

### My Results

![My Results](screenshots/myResults.jpeg)

---

# Future Improvements
 
- Leaderboard
- Quiz Timer 
- User Profile Management
- Admin Dashboard
- Quiz Analytics  
- Pagination
- Dark Mode
- Docker Deployment 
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