$("#select-name").submit(function (e) {
  e.preventDefault();
  const name = $("#student-name").val();
  const json = { name };

  socket.emit("submit name", json);
  $("#select-name").css("display", "none");
  $("#main").css("display", "block");
});

$("#submit-answer").click(function (e) {
  submitAnswer();
  hasSubmittedAnswer = true
});
