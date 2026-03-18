function displayCountdownTimer(countDownTimer) {
  countDownTimer = Date.parse(countDownTimer);
  // Update the count down every 1 second
  var x = setInterval(function () {
    // Get today's date and time
    var now = new Date().getTime();

    // Find the distance between now and the count down date
    var distance = countDownTimer - now;

    // Time calculations for days, hours, minutes and seconds
    var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
    var seconds = Math.floor((distance % (1000 * 60)) / 1000);

    // Display the result in the element with id="demo"
    document.getElementById("countdown-timer").innerHTML =
      minutes + "m " + seconds + "s ";

    // If the count down is finished, write some text
    if (distance < 0) {
      clearInterval(x);
      document.getElementById("countdown-timer").innerHTML = "EXPIRED";
      $("#form-question").css("display", "block");
      if (hasSubmittedAnswer === false)
        submitAnswer();
    }
  }, 1000);
}

function submitAnswer() {
  const checkboxes = $("#options input");
  let answers = [];

  let didNotAnswer = true

  checkboxes.each(function (index) {
    if ($(this)[0].checked === true) {
      didNotAnswer = false
    }
    answers.push({ text: $(this).val(), correct: $(this)[0].checked, didNotAnswer });
  });

  socket.emit("submit answer", answers);
}
