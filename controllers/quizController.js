const { Question, QuestionOption } = require('../models/Quiz');
const { SimulationSession } = require('../models/Simulation'); 
const AssessmentReport = require('../models/AssessmentReport');
const { UserSkill } = require('../models/Skill');

exports.getQuestions = async (req, res) => {
  try {
    const questions = await Question.findAll({
      include: [{ model: QuestionOption, attributes: ['id', 'text'] }]
    });
    res.status(200).json({ success: true, data: questions });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.submitQuiz = async (req, res) => {
  try {
    const { userId, answers, scoreFromFrontend } = req.body; 

    // 1. Simpan Sesi
    const newSession = await SimulationSession.create({
      userId: userId,
      jobPositionId: 1, 
      simulationType: 'Recruiter', 
      status: 'completed'
    });

    const score = typeof scoreFromFrontend === 'number' ? scoreFromFrontend : 62;

    // 2. Simpan Laporan (Tanpa session_id karena tidak ada kolom tersebut di tabel assessment_reports)
    const newReport = await AssessmentReport.create({
      userId: userId,
      overallScore: score, 
      mcqAccuracyPct: score,
      taskCompletionPct: 100,
      completionTimeSec: 322 
    });

    // 3. HITUNG DAN UPDATE NILAI SKILL INDIVIDU PADA DATABASE (user_skills)
    const correctAnswers = {
      1: "B",
      2: "B",
      5: "B",
      6: "B",
      8: "C",
      9: "B",
      11: "B",
      12: "B"
    };

    const userAnswers = {};
    if (Array.isArray(answers)) {
      answers.forEach(ans => {
        userAnswers[Number(ans.questionId)] = ans.optionId;
      });
    }

    const checkCorrect = (qId) => {
      return userAnswers[qId] === correctAnswers[qId] ? 1 : 0;
    };

    // Pemetaan Kategori Soal Ke Keahlian (Skills)
    const sqlCorrect = checkCorrect(1) + checkCorrect(2);
    const sqlScore = Math.round((sqlCorrect / 2) * 100);

    const pythonScore = checkCorrect(1) ? 90 : 30; // Estimasi Python berdasarkan Q1
    const reactCorrect = checkCorrect(11) + checkCorrect(12);
    const reactScore = Math.round((reactCorrect / 2) * 100);

    const figmaCorrect = checkCorrect(5) + checkCorrect(6);
    const figmaScore = Math.round((figmaCorrect / 2) * 100);

    const ctScore = checkCorrect(8) ? 100 : 20; // Critical Thinking dari Q8
    const lrScore = checkCorrect(9) ? 100 : 20; // Logical Reasoning dari Q9

    const skillScores = [
      { skillId: 1, score: sqlScore, demand: 85 },
      { skillId: 2, score: pythonScore, demand: 75 },
      { skillId: 3, score: reactScore, demand: 90 },
      { skillId: 4, score: figmaScore, demand: 60 },
      { skillId: 5, score: ctScore, demand: 80 },
      { skillId: 6, score: lrScore, demand: 85 }
    ];

    // Simpan ke tabel user_skills untuk user_id ini
    for (const ss of skillScores) {
      const [userSkill, created] = await UserSkill.findOrCreate({
        where: { userId: userId, skillId: ss.skillId },
        defaults: {
          masteryLevel: ss.score,
          marketDemand: ss.demand
        }
      });
      if (!created) {
        userSkill.masteryLevel = ss.score;
        userSkill.marketDemand = ss.demand;
        await userSkill.save();
      }
    }

    return res.status(200).json({ 
      success: true, 
      message: "Data tersimpan",
      data: {
        session: newSession,
        report: newReport
      }
    });

  } catch (error) {
    console.error("Gagal simpan:", error);
    return res.status(500).json({ success: false, message: error.message });
  }
};