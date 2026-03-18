$("#form-message").submit(function (e) {
  e.preventDefault();
  socket.emit("chat message", $("#m").val());
  $("#m").val("");
  return false;
});

$("#question-type").change(function (e) {
  $("#multiple-choice-options").empty();

  const selected = this.value;

  if (selected === "multiple") {
    $("#multiple-choice-selected").css("display", "block");
    $("#matching-selected").css("display", "none");
  } else {
    $("#multiple-choice-selected").css("display", "none");
    $("#matching-selected").css("display", "block");
  }
});

socket.on("chat message", function (msg) {
  $("#messages").append($("<li>").text(msg));
});

$("#add-multiple-choice-option").click(function () {
  const text = $("#option-text").val();
  const id = $("#multiple-choice-options input[type=checkbox]").length + 1;

  const newElement = `
      <input type="checkbox" id="option${id}" name="option${id}" value="${text}">
      <label for="${id}">${text}</label><br>
    `;

  $("#multiple-choice-options").append(newElement);
});

$("#add-matching-option").click(function () {
  const columnA = $("#columnAtext").val();
  const columnB = $("#columnBtext").val();

  const newRow = `<tr>
                      <td>${columnA}</td>
                      <td>${columnB}</td>
                    </tr>`;

  $("#matching-options-content").append(newRow);
});

$("#form-question").submit(async function (e) {
  e.preventDefault();

  const selectedQuestionType = $("#question-type").val();
  const timeLimit = $("#question-time-limit").val();
  const expiredTime = new Date();
  expiredTime.setSeconds(expiredTime.getSeconds() + parseInt(timeLimit));

  if (selectedQuestionType === "multiple") {
    const question = $("#question-text").val();
    const checkboxes = $("#multiple-choice-options input[type=checkbox]");
    let options = [];

    checkboxes.each(function (index) {
      options.push({ text: $(this).val(), correct: $(this)[0].checked });
    });

    const oneSelection =
      options.filter((o) => o.correct === true).length === 1 ? true : false;

    const json = {
      question,
      options,
      expiredTime,
      type: "multiple",
      oneSelection,
    };

    socket.emit("submit question", json);
  } else {
    const content = $("#matching-options-content");
    let matches = [];

    for (let i = 0; i < content.children().length; i++) {
      let tr = content.children()[i].children;
      let columnA = tr[0].innerHTML;
      let columnB = tr[1].innerHTML;

      let index = `${i}`;
      let entry = {};
      entry[index] = {
        columnA,
        columnB,
      };

      matches.push(entry);
    }

    console.log(matches);

    const json = {
      expiredTime,
      matches,
      type: "matching",
    };

    socket.emit("submit question", json);
  }

  displayCountdownTimer(timeLimit);
  $("#form-question").css("display", "none");
});
