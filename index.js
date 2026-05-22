require('dotenv').config();
const express = require('express');
const cors = require('cors');
const sequelize = require('./config/db');

// --- KOREKSI 1: Import model dengan benar ---
// Mengimpor seluruh model untuk memastikan semua asosiasi (hasMany/belongsTo) terdaftar dengan benar
const User = require('./models/User');
const { Skill, UserSkill } = require('./models/Skill');
const { Question, QuestionOption } = require('./models/Quiz');
const { SimulationSession, ChatLog } = require('./models/Simulation');
const AssessmentReport = require('./models/AssessmentReport');

const app = express();
const PORT = process.env.PORT || 5000; // Pastikan sesuai dengan .env

// Middleware
app.use(cors());
app.use(express.json());

// Import Routes
const quizRoutes = require('./routes/quizRoutes');
const simulationRoutes = require('./routes/simulationRoutes');
const skillRoutes = require('./routes/skillRoutes');

// Use Routes
app.use('/api/quizzes', quizRoutes);
app.use('/api/simulations', simulationRoutes);
app.use('/api/skills', skillRoutes);

// Basic Route
app.get('/', (req, res) => {
  res.json({ message: 'Welcome to Wirapath Backend API' });
});

// --- KOREKSI 2: Penanganan Koneksi & Sinkronisasi ---
const startServer = async () => {
  try {
    await sequelize.authenticate();
    console.log('Database connection has been established successfully.');
    
    // Gunakan await agar server hanya jalan jika DB sudah siap
    // sequelize.sync({ alter: true }); // Aktifkan hanya saat perubahan struktur DB
    
    app.listen(PORT, () => {
      console.log(`Server is running on port ${PORT}`);
    });
  } catch (err) {
    console.error('Unable to connect to the database:', err.message);
    process.exit(1); // Berhenti jika DB gagal koneksi
  }
};

startServer();
