<template>
  <div class="form-control">
    <input
      type="text"
      placeholder="Enter filter keyword"
      v-model="keyword"
      @keyup="$emit('filterUpdate', keyword)"
    />
  </div>
</template>

<script>
export default {
  data() {
    return {
        keyword: '',
    };
  },
};
</script>

<style scoped>
</style>