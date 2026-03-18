<template>
  <div class="table-wrapper">
    <table className="table-styling">
      <thead>
        <tr>
          <th>Status</th>
          <th>Type</th>
          <th>Message</th>
          <th>Timestamp</th>
        </tr>
      </thead>
      <tbody>
        <slot name="messageList"></slot>
      </tbody>
    </table>
  </div>
</template>

<style scoped>
.table-styling {
  border-collapse: collapse;
  /* margin: 25px 0; */
  margin-left: 50%;
  margin-right: 50%;
  font-size: 0.9em;
  font-family: sans-serif;
  min-width: 875px;
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
  margin-bottom: 70px;
}

.table-styling thead tr,
.table-styling tfoot tr {
  background-color: #009879;
  color: #ffffff;
  text-align: left;
}

.table-styling th,
.table-styling td {
  padding: 12px 15px;
}

.table-wrapper {
  display: flex;
  justify-content: center;
  margin-bottom: 30px;
}

.list-enter-active,
.list-leave-active {
  transition: all 0.5s;
}
.list-enter, .list-leave-to {
  opacity: 0;
  transform: translateX(30px);
}
</style>