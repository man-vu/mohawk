<template>
  <div>
    <messages-grid>
      <template #messageList>
        <transition-group name="list">
          <messages-grid-item
            v-for="msg in messages"
            :key="msg.id"
            :id="msg.id"
            :status="msg.status"
            :type="msg.type"
            :message="msg.message"
            :timestamp="msg.timestamp"
            class="list-item"
          ></messages-grid-item>
        </transition-group>
      </template>
    </messages-grid>
  </div>
</template>

<script>
import MessagesGrid from "./UI/MessagesGrid.vue";
import MessagesGridItem from "./UI/MessagesGridItem.vue";

export default {
  components: { MessagesGrid, MessagesGridItem },
  computed: {
    messages() {
      return this.$store.getters.fermentationMessages;
    },
  },
};
</script>