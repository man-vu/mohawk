// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

import { createApp } from "vue";
import { createRouter, createWebHistory } from "vue-router";
import store from './store'
import App from "./App.vue";
import NotFound from "./components/nav/NotFound.vue";
import AllGrid from "./components/AllGrid.vue"
import BoilingGrid from "./components/BoilingGrid.vue"
import MashingGrid from "./components/MashingGrid.vue"
import FermentationGrid from "./components/FermentationGrid.vue"

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: "/", redirect: "/all" },
    {
      name: 'all',
      path: '/all',
      components: { default: AllGrid },
    },
    {
      name: 'mashing',
      path: '/mashing',
      components: { default: MashingGrid },
    },
    {
      name: 'boiling',
      path: '/boiling',
      components: { default: BoilingGrid },
    },
    {
      name: 'fermentation',
      path: '/fermentation',
      components: { default: FermentationGrid },
    },
    { path: "/:notFound(.*)", component: NotFound },
  ],
  linkActiveClass: "active",
  scrollBehavior(_, _2, savedPosition) {
    if (savedPosition) {
      return savedPosition;
    }
    return { left: 0, top: 0 };
  },
});

const app = createApp(App);

app.use(store);
app.use(router);

app.mount("#app");
