var socket = io("http://localhost:3000/");

var hasSubmittedAnswer = false

socket.on("connect", function () {
  socket.emit("userConnected", {
    user: "student",
  });
  console.log("Connected to server");
});

socket.on("disconnect", function () {
  socket.emit("userDisconnected", {
    user: "student",
  });
  console.log("Disconnected to server");
});

socket.on("chat message", function (msg) {
  $("#messages").append($("<li>").text(msg));
});

socket.on("transmit question", function (response) {
  console.log(response);

  hasSubmittedAnswer = false

  // Hide the waiting message
  $("#waiting").css("display", "none");

  // Clear all the content before loading new question
  $("#multiple-question-text").empty();
  $("#options").empty();
  $("#matching-options-content").empty();

  displayCountdownTimer(response.expiredTime);

  if (response.type === "multiple") {
    $("#multiple-choice").css("display", "block");
    $("#multiple-question-text").append(`<h2>${response.question}</h2>`);
    if (response.oneSelection) {
      for (let i = 0; i < response.options.length; i++) {
        const { text } = response.options[i];
        const newElement = `
          <input type="radio" id="${i}" name="option" value="${text}">
          <label for="${i}">${text}</label><br>
        `;

        $("#options").append(newElement);
      }
    } else {
      for (let i = 0; i < response.options.length; i++) {
        const { text } = response.options[i];
        const newElement = `
          <input type="checkbox" id="${i}" name="option" value="${text}">
          <label for="${i}">${text}</label><br>
        `;

        $("#options").append(newElement);
      }
    }
  } else if (response.type === "matching") {
    $("#matching").css("display", "block");
  }
});

socket.on("after submitting answer", function (response) {
  debugger
  console.log(response)
  $("#multiple-choice").css("display", "none")
  $("#matching").css("display", "none")

  $("#personal-statistics").css("display", "block")

  $("#personal-statistics").html(`
    <h3>Your current score: ${response.current}</h3>
    <br>
    <h3>Your cumulative score: ${response.cumulative}</h3>
  `)
});

socket.on("studentStatistics", function(data) {
  $("#class-statistics").css("display", "block")
  $("#table-statistics-content").empty()

  data.forEach(element => {
    const newRow = `<tr>
      <td>${element.name}</td>
      <td>${element.score}</td>
    </tr>`;

    $("#table-statistics-content").append(newRow)
  })
})
