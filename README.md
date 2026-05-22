# Wirapath Career Simulation - Backend API

Express.js-based REST API that powers the **Wirapath** Career Readiness and Simulation platform. It manages user skills data, quick replies, assessment quizzes, and drives the interactive mock interview and salary negotiation simulation logic.

## 🚀 Features

- **Dynamic Career Simulation Engine**: 
  - Adaptive mock interview simulation tailored specifically to 7 target companies (Gojek, Tokopedia, Shopee, Traveloka, Bukalapak, Blibli, Grab) and their respective job roles.
  - Multi-stage recruitment dialogue flow with context-aware recruiter prompts.
  - Interactive salary negotiation simulation with initial offers, user counter-offers, and dynamic outcomes.
- **Skill Mastery Management**: Handles readiness indices across 10 essential industry skills.
- **Assessment Engine**: Delivers structural quiz challenges (multiple choice, essay, and practical tasks).
- **Relational MySQL Integration**: Managed via Sequelize.

---

## 🛠 Tech Stack

- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MySQL (via `sequelize` & `mysql2`)
- **Libraries**: `cors`, `dotenv`, `nodemon`

---

## 📋 Installation & Local Setup

1. **Prerequisites**
   Ensure you have [Node.js](https://nodejs.org/) and a local MySQL server installed.

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Database Configuration**
   Create a database named `wirapath_db` in your MySQL server.

4. **Environment Variables**
   Create a `.env` file in the root folder with the following configuration:
   ```env
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_mysql_password
   DB_NAME=wirapath_db
   PORT=5000
   ```

5. **Run the Server**
   - **Development mode** (with hot reload):
     ```bash
     npm run dev
     ```
   - **Production mode**:
     ```bash
     npm start
     ```

The API server will run on `http://localhost:5000`.

---

## 🔌 API Endpoints Summary

### Career Simulation
- `POST /api/simulations/start`: Initializes a new simulation session (`Recruiter` or `Salary`) for a user and job role.
- `POST /api/simulations/message`: Processes a chat message and returns the next dynamic response from the recruiter/negotiator.
- `GET /api/simulations/:sessionId/details`: Retrieves current session metadata, chat logs, and dynamic quick replies.

### Skill & Readiness
- `GET /api/skills`: Lists all masteries and readiness profiles.
- `GET /api/skills/user/:userId`: Gets skill readiness data for a specific user.

### Quizzes & Assessment
- `GET /api/quizzes`: Retrieves assessment questions for readiness tests.
- `POST /api/quizzes/submit`: Submits user answers and generates a score evaluation.
