const { SimulationSession, ChatLog } = require('../models/Simulation');
const sequelize = require('../config/db');

exports.startSession = async (req, res) => {
  try {
    const { userId, jobPositionId, simulationType } = req.body;
    const session = await SimulationSession.create({ 
        userId: userId, 
        jobPositionId: jobPositionId || null,
        simulationType: simulationType || 'Recruiter',
        status: 'active' 
    });
    res.status(201).json({ success: true, data: session });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.getChatHistory = async (req, res) => {
  try {
    const { sessionId } = req.params;
    const chats = await ChatLog.findAll({ 
        where: { sessionId: sessionId }, 
        order: [['createdAt', 'ASC']] 
    });
    res.status(200).json({ success: true, data: chats });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.getSessionDetails = async (req, res) => {
  try {
    const { sessionId } = req.params;
    const session = await SimulationSession.findByPk(sessionId);
    if (!session) {
      return res.status(404).json({ success: false, message: 'Session not found' });
    }

    let jobTitle = '';
    let companyName = '';
    let quickReplies = [];

    if (session.jobPositionId) {
      // Query job position and company
      const [jobData] = await sequelize.query(`
        SELECT jp.title, c.company_name 
        FROM job_positions jp
        JOIN companies c ON jp.company_id = c.company_id
        WHERE jp.job_position_id = ?
      `, { replacements: [session.jobPositionId] });

      if (jobData && jobData.length > 0) {
        jobTitle = jobData[0].title;
        companyName = jobData[0].company_name;
      }

      // Query quick replies
      const [replies] = await sequelize.query(`
        SELECT reply_text FROM quick_replies WHERE job_position_id = ?
      `, { replacements: [session.jobPositionId] });

      quickReplies = replies.map(r => r.reply_text);
    }

    res.status(200).json({
      success: true,
      data: {
        sessionId: session.id,
        userId: session.userId,
        jobPositionId: session.jobPositionId,
        simulationType: session.simulationType,
        status: session.status,
        jobTitle,
        companyName,
        quickReplies
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.sendMessage = async (req, res) => {
  try {
    const { sessionId } = req.params;
    const { message, sender } = req.body; 

    const userChat = await ChatLog.create({ 
        sessionId: sessionId, 
        sender: sender, 
        message: message 
    });

    const session = await SimulationSession.findByPk(sessionId);
    if (!session) {
      return res.status(404).json({ success: false, message: 'Session not found' });
    }

    const chatCount = await ChatLog.count({
      where: { sessionId: sessionId, sender: 'user' }
    });

    let botMessage = '';

    if (session.simulationType === 'Salary') {
      const salaryQuestions = [
        "Let's practice salary negotiation. You've received an offer of Rp 8,000,000/month for a Junior Software Engineer position. The market average is Rp 9,500,000-12,000,000. How would you respond?",
        "That's a reasonable start. The recruiter replies: 'We understand your expectation is higher, but we offer great benefits including health insurance and yearly bonuses. Would you consider Rp 8,500,000/month?' How would you counter or negotiate this?",
        "Interesting tactic. The recruiter says: 'Alright, we can go up to Rp 9,000,000/month, but that is our absolute maximum limit for this position.' How do you finalize the negotiation or ask for additional non-monetary benefits?",
        "Excellent! The recruiter says: 'We accept your proposal. Let's move forward with the offer letter.' Congratulations on negotiating a better package!"
      ];

      if (chatCount >= salaryQuestions.length) {
        botMessage = "Thank you for practicing. You've completed the salary negotiation simulation. Hope this helps you in your real interviews!";
      } else {
        botMessage = salaryQuestions[chatCount];
      }
    } else {
      const jobPositionId = session.jobPositionId || 1;

      const recruiterQuestionsMap = {
        1: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "Gojek deals with massive scale. How would you design a system to handle millions of orders per day, and what databases or caching strategies would you use?",
          "What experience do you have with microservices architecture and containerization (like Docker/Kubernetes)?",
          "What is your expected salary for this Software Engineer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        2: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "In frontend development, performance is critical. How do you optimize page load times and rendering performance in React or Next.js?",
          "How do you ensure cross-browser compatibility and responsive design across different devices?",
          "What is your expected salary for this Frontend Developer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        3: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "As an IT Analyst at a bank, security and data integrity are top priorities. How do you approach gathering requirements and analyzing system vulnerabilities?",
          "Can you describe a time when you had to translate complex technical requirements for non-technical stakeholders?",
          "What is your expected salary for this IT Analyst role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        4: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "We build systems that serve users across the country. How do you design APIs for high availability, and what is your experience with databases like PostgreSQL or MySQL?",
          "How do you handle asynchronous processing, background tasks, and message queues (like RabbitMQ or Kafka)?",
          "What is your expected salary for this Backend Developer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        5: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "As a Full Stack Developer, you work on both frontend and backend. How do you choose between SSR and CSR, and how do you handle state management across the stack?",
          "Can you describe your experience in securing API endpoints and managing user authentication (e.g. JWT, OAuth)?",
          "What is your expected salary for this Full Stack Developer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        6: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "Data pipelines are critical for our analytics. What tools have you used for ETL/ELT workflows, and how do you ensure data quality?",
          "How do you handle big data processing, and what is your experience with Spark, Hadoop, or data warehouses like BigQuery/Redshift?",
          "What is your expected salary for this Data Engineer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ],
        7: [
          "First question: Can you tell me about yourself and why you're interested in this position?",
          "Mobile apps require smooth offline functionality and memory management. How do you implement local caching and manage memory leaks in iOS/Android or Flutter/React Native?",
          "How do you approach mobile application testing and CI/CD pipelines for app store deployment?",
          "What is your expected salary for this Mobile Developer role, and when would you be available to start?",
          "Thank you for sharing that. We have recorded your responses. Our team will review your application and get back to you soon. Have a great day!"
        ]
      };

      const questions = recruiterQuestionsMap[jobPositionId] || recruiterQuestionsMap[1];

      if (chatCount >= questions.length) {
        botMessage = "Thank you for participating. The interview session is now complete.";
      } else {
        botMessage = questions[chatCount];
      }
    }

    const botChat = await ChatLog.create({ 
        sessionId: sessionId, 
        sender: 'bot', 
        message: botMessage 
    });

    res.status(201).json({ 
      success: true, 
      data: [userChat, botChat] 
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};