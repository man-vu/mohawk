var socket = io("http://localhost:3000/");

socket.on("connect", function () {
  socket.emit("userConnected", {
    user: "teacher",
  });
  console.log("Connected to server");
});

socket.on("disconnect", function () {
  socket.emit("userDisconnected", {
    user: "teacher",
  });
  console.log("Disconnected to server");
});

$("#matching-selected").css("display", "none");

socket.on("teacherStatistics", function(data) {
  console.log(data)
})
