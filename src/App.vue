<template>
  <OnePage  />
  
</template>

<script setup lang="ts">
import { ref } from "vue";
import OnePage from "./components/OnePage.vue";

// const themes = ["light", "dark", "cupcake", "bumblebee", "geosmeta"];
const selectedTheme = ref("geosmeta");



const changeTheme = () => {
  document.documentElement.setAttribute("data-theme", selectedTheme.value);
};

// Установка темы по умолчанию
changeTheme();
</script>
