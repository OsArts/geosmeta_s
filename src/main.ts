import { createApp } from "vue";
// import { createPinia } from 'pinia';
import App from "./App.vue";

// Импорт стилей Tailwind CSS и daisyUI
import "./core/styles/tailwind.css";
import "./core/styles/fonts.css";

const app = createApp(App);
// const pinia = createPinia();

// app.use(pinia);
app.mount("#app");

console.log("✅ Приложение инициализировано с Tailwind CSS + daisyUI");
