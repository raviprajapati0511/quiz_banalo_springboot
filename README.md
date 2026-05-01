📚 Quiz Banalo – Spring Boot Application

A backend-powered quiz application built using Spring Boot that allows users to create, manage, and attempt quizzes efficiently. This project demonstrates REST API design, database integration, and scalable backend architecture.

🚀 Features
✅ Create and manage quizzes
✅ Add, update, and delete questions
✅ Attempt quizzes and calculate scores
✅ RESTful API structure
✅ Clean layered architecture (Controller → Service → Repository)
✅ Database integration using JPA/Hibernate
🛠️ Tech Stack
Backend: Spring Boot
Language: Java
Database: MySQL / H2 (configurable)
ORM: Hibernate / JPA
Build Tool: Maven
📂 Project Structure
quiz_banalo_springboot/
│── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com.example.quiz/
│   │   │       ├── controller/
│   │   │       ├── service/
│   │   │       ├── repository/
│   │   │       └── model/
│   │   └── resources/
│   │       ├── application.properties
│   │
│── pom.xml
│── README.md
⚙️ Setup & Installation
1. Clone the repository
git clone https://github.com/raviprajapati0511/quiz_banalo_springboot.git
cd quiz_banalo_springboot
2. Configure Database

Edit application.properties:

spring.datasource.url=jdbc:mysql://localhost:3306/quizdb
spring.datasource.username=root
spring.datasource.password=your_password

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
3. Run the Application
mvn spring-boot:run

App will start at:

http://localhost:8080
📡 API Endpoints (Sample)
Quiz APIs
POST /quiz/create → Create a new quiz
GET /quiz/all → Get all quizzes
GET /quiz/{id} → Get quiz by ID
Question APIs
POST /question/add → Add question
GET /question/all → Get all questions
Result APIs
POST /quiz/submit → Submit quiz and calculate score
🧠 Future Improvements
🔐 Add authentication (JWT / OAuth)
🎨 Frontend integration (React / Angular)
📊 Analytics for quiz performance
🧩 Category-based quizzes
🏆 Leaderboard system
🤝 Contributing

Contributions are welcome!

Fork the repo
Create your feature branch
Commit changes
Push to branch
Open a Pull Request
📜 License

This project is licensed under the MIT License.

👨‍💻 Author
Ravi Kumawat
GitHub: https://github.com/raviprajapati0511
