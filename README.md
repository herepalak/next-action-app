 🎯 What Should I Do Next?

A smart goal-based productivity app built with Java Spring Boot and JSP. Tell it your goal and how much time you have — it gives you **ONE clear action** to take right now. No overwhelm, no long lists. Just focus.

![Java](https://img.shields.io/badge/Java-23-ED8B00?style=flat-square&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-3.5.10-6DB33F?style=flat-square&logo=spring&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-JSTL-007396?style=flat-square&logo=java&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-3.9+-C71A36?style=flat-square&logo=apachemaven&logoColor=white)

---

 🖼️ Preview

> *Add a screenshot here — drag and drop an image into this section on GitHub*

---

 ✨ Features

- 🎯 **One Action at a Time** — No overwhelming lists, just ONE next step
- ⏱️ **Time-Aware** — Actions adapt based on how many minutes you have (5 min → 2 hrs)
- 🗂️ **5 Goal Categories** — Health, Career, Learning, Finance, Personal
- 🔥 **Priority Levels** — High, Medium, Low priority support
- ⏰ **Built-in Countdown Timer** — Start, pause and reset focus sessions
- 💡 **Pro Tips** — Each action comes with a productivity tip
- ⚡ **Energy Indicator** — Shows if the task needs High, Medium or Low energy
- 🌐 **REST API** — JSON endpoint for external integrations
- 🎮 **Quick Examples** — One-click example goals to try instantly

---

 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| **Java 23** | Backend language |
| **Spring Boot 3.5.10** | Web framework & embedded Tomcat |
| **Spring MVC** | MVC architecture & request handling |
| **JSP + JSTL** | Dynamic server-side view rendering |
| **Maven** | Build & dependency management |
| **HTML/CSS/JS** | Frontend UI & countdown timer |

---

 📁 Project Structure
```
next-action-app/
├── pom.xml                                     
└── src/main/
    ├── java/com/nextaction/
    │   ├── NextActionApplication.java          
    │   ├── model/
    │   │   ├── Goal.java                       
    │   │   └── NextAction.java                 
    │   ├── service/
    │   │   └── NextActionService.java          
    │   └── controller/
    │       └── NextActionController.java        
    ├── resources/
    │   └── application.properties              
    └── webapp/WEB-INF/views/
        ├── index.jsp                          
        └── result.jsp                          
```

---

🚀 Getting Started

 Prerequisites
- [Java 23](https://adoptium.net/)
- [Maven 3.9+](https://maven.apache.org/download.cgi)

 Run the App

**1. Clone the repository**
```bash
git clone https://github.com/herepalak/next-action-app.git
cd next-action-app
```

**2. Start the server**
```bash
mvn spring-boot:run
```

**3. Open in browser**
```
http://localhost:8080
```

---

 🌐 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Home page — goal input form |
| POST | `/recommend` | Submit goal → get action (JSP view) |
| POST | `/api/recommend` | Submit goal → get action (JSON response) |

 Sample API Request
```json
POST /api/recommend
Content-Type: application/json

{
  "title": "Get fit and lose weight",
  "category": "HEALTH",
  "priority": "HIGH",
  "availableMinutes": 30
}
```

 Sample API Response
```json
{
  "action": "Go for a 20-minute brisk walk — no phone, just movement",
  "why": "Walking 20 mins daily reduces stress by 40% and directly supports your goal.",
  "estimatedMinutes": 20,
  "tip": "Put on shoes right now before your brain talks you out of it.",
  "category": "HEALTH",
  "energy": "MEDIUM"
}
```

---

 🧠 How the Recommendation Engine Works

The `NextActionService.java` uses a rule-based engine:
```
Goal Category + Priority + Available Time → ONE Next Action
```

| Category | ≤ 15 mins | ≤ 30 mins | 30+ mins |
|---|---|---|---|
| 💪 Health | Deep breathing + water | 20 min walk | Full workout session |
| 💼 Career | Update LinkedIn/resume | Send cold email | Deep work on project |
| 📚 Learning | Read one article | Complete one lesson | Build a mini project |
| 💰 Finance | Review transactions | Set up budget | Research investments |
| 🌱 Personal | Gratitude journal | Reconnect with someone | Personal recharge time |

---

🗂️ Goal Categories

| Category | Icon | Examples |
|---|---|---|
| Health | 💪 | Get fit, lose weight, build muscle |
| Career | 💼 | Land a job, get promotion, build portfolio |
| Learning | 📚 | Learn Python, study for exam, read more |
| Finance | 💰 | Save money, pay off debt, start investing |
| Personal | 🌱 | Mental health, relationships, hobbies |

---

 🗺️ Roadmap

- [ ] User accounts & goal history
- [ ] Weekly progress tracking
- [ ] AI-powered recommendations
- [ ] Mobile app version
- [ ] Streak tracking & gamification
- [ ] Email reminders

---

🤝 Contributing

Contributions are welcome!

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

 📄 License

This project is licensed under the MIT License — feel free to use, modify and build on it.

---

👩‍💻 Author

**Palak**
- GitHub: [@herepalak](https://github.com/herepalak)

---

> *"Most people are not lazy. They are just stuck. One clear next action is all it takes."*
