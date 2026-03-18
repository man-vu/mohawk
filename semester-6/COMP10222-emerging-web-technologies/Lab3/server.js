const path = require("path");
const http = require("http");
const express = require("express");
const socketIO = require("socket.io");

const publicPath = path.join(__dirname, "./public");
console.log(publicPath);
const port = 3000;
var app = express();
var server = http.createServer(app);
var io = socketIO(server);

let users = {
  students: [],
  teacher: "",
};

let statistics = {
  questions: [],
  individuals: [],
};

app.use(express.static(publicPath));

app.get("/student", function (req, res) {
  res.sendFile(__dirname + "/index.html");
});

app.get("/teacher", function (req, res) {
  res.sendFile(__dirname + "/index.html");
});

io.on("connection", function (socket) {
  console.log("a new user connected");

  socket.on("userConnected", function (data) {
    console.log(data);
    socket.user = data.user;

    if (socket.user === "student") {
      users.students.push({ id: socket.id, name: "" });
    } else {
      users.teacher = socket.id;
    }

    console.log(users);
  });

  socket.on("submit name", function (data) {
    student = users.students.find((s) => s.id === socket.id);
    student.name = data.name;
    socket.name = data.name;
  });

  socket.on("submit question", function (data) {
    statistics.questions.push(data);

    // Make a deep copy of question
    let question = JSON.parse(JSON.stringify(data));

    question.options.forEach((o) => delete o.correct);

    // Send the question to all people except teacher
    socket.broadcast.emit("transmit question", question);
  });

  socket.on("submit answer", function (data) {
    // Check answer
    const questions = statistics.questions;
    const lastQuestion = questions[questions.length - 1];
    let check = true;

    if (lastQuestion.type === "multiple") {
      const options = lastQuestion.options;

      for (let i = 0; i < options.length; i++) {
        if (data[i].correct !== options[i].correct) {
          check = false;
        }
      }
    } else if (lastQuestion.type === "matching") {
      const options = lastQuestion.options;
    }

    const entry = {
      id: socket.id,
      answer: data,
      check,
    };

    if (statistics.individuals[socket.id] === undefined) {
      statistics.individuals[socket.id] = [];
    }
    statistics.individuals[socket.id].push({ answer: data, check });

    const individualStats = getIndividualStatistics(socket.id);

    // Send individual result to the student who has just submitted their answer
    socket.emit("after submitting answer", individualStats);
  });

  socket.on("disconnect", function (data) {
    var connectionMessage =
      socket.user +
      " has disconnected from socket with session id = " +
      socket.id;
    console.log(connectionMessage);

    if (socket.user === "teacher") {
      users.teacher = "";
    } else {
      users.students = users.students.filter((s) => s.id !== socket.id);
    }

    console.log(users);
  });

  socket.on("time expired", function (data) {
    const teacherClassStatistics = getClassStatisticsForTeacher();
    const cumulatives = teacherClassStatistics.cumulatives
    
    // Send class statistics to only teacher
    socket.emit("teacherStatistics", teacherClassStatistics);

    // Send cumulative scores to all students except teacher
    socket.broadcast.emit("studentStatistics", cumulatives);
  });
});

server.listen(port, function () {
  console.log("listening on *:3000");
});

function getClassStatisticsForTeacher() {
  let totalAnswers = 0;
  let totalCorrectAnswers = 0;
  let correctPercentage = 0;
  let answeredIncorrect = [];
  let answeredCorrect = [];

  for (const [SocketId, studentAnswers] of Object.entries(
    statistics.individuals
  )) {
    const studentName = users.students.find((s) => s.id === SocketId).name;

    if (studentAnswers[studentAnswers.length - 1].check != null) {
      totalAnswers += 1;
    }
    if (studentAnswers[studentAnswers.length - 1].check === true) {
      totalCorrectAnswers += 1;
      answeredCorrect.push(studentName);
    } else if (studentAnswers[studentAnswers.length - 1].check === false) {
      answeredIncorrect.push(studentName);
    }
  }

  correctPercentage = (100 * totalCorrectAnswers) / totalAnswers;

  debugger

  return {
    totalAnswers,
    totalCorrectAnswers,
    correctPercentage,
    answeredIncorrect,
    answeredCorrect,
    cumulatives: getCummulatives(),
  };
}

function getCummulatives() {
  let cumulatives = []

  for (const [SocketId, studentAnswers] of Object.entries(statistics.individuals)) {
    const studentName = users.students.find((s) => s.id === SocketId).name;
    let cumulative = {}
    cumulative.name = studentName
    cumulative.score = studentAnswers.reduce(
      (accumulator, current) =>
        current.check === true ? accumulator + 1 : accumulator,
      0
    );
  
    cumulatives.push(cumulative)
  }

  cumulatives.sort((s1, s2) => s1.score - s2.score)

  return cumulatives
}

function getIndividualStatistics(id) {
  const studentAnswers = statistics.individuals[id];

  const cumulative = studentAnswers.reduce(
    (accumulator, current) =>
      current.check === true ? accumulator + 1 : accumulator,
    0
  );

  const current =
    studentAnswers[studentAnswers.length - 1].check === true ? 1 : 0;

  return {
    cumulative,
    current,
    answerKey: statistics.questions[statistics.questions.length - 1],
    studentAnswer: studentAnswers[studentAnswers.length - 1],
  };
}
