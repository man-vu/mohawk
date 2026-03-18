<template>
  <div class="box">
    <slot name="toggleButton"></slot>
  </div>
</template>

<script>
export default {};
</script>

<style scoped>
.box {
  text-align: center;
  margin-bottom: 30px;
}

.toggle_container {
  margin: 0px auto;
  background: #efefef;
  width: 120px;
  padding: 10px 0;
  border-radius: 30px;
  transition: all 0.25s;
}
.toggle_container.active {
  background: #e9ffef;
}
</style>