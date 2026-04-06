<template>
  <div class="min-h-screen bg-base-200">
    <!-- Navbar с daisyUI -->

    <div class="navbar bg-base-100 shadow-lg">
      <!-- <div class="container mx-auto px-z4">
        <div class="flex-1">
          <a class="btn btn-ghost text-xl font-montserrat">
            <span class="text-primary">Гео</span>смета
          </a>
        </div>
        <div class="flex-none gap-2">
          <!-- Тема (для демонстрации daisyUI) -->
      <!-- <select class="select select-bordered w-32" v-model="selectedTheme" @change="changeTheme">
            <option v-for="theme in themes" :key="theme" :value="theme">
              {{ theme }}
            </option>
          </select>
        </div>
      </div> -->
    </div>

    <!-- Hero секция с daisyUI -->
    <div class="hero min-h-[80vh]" :style="heroStyle">
      <div class="hero-overlay bg-opacity-60"></div>
      <div class="hero-content text-center text-neutral-content">
        <div class="max-w-md">
          <h1 class="mb-5 text-5xl font-bold font-montserrat">
            ГЕОРЕШЕТКА <span class="text-secondary">ОБЪЁМНАЯ</span>
          </h1>
          <p class="mb-5">
            Для дорог, склонов и откосов, участков, парковок, ландшафтных работ
          </p>
          <button class="btn btn-primary">Рассчитать стоимость</button>
        </div>
      </div>
    </div>

    <!-- Пример карточек с daisyUI -->
    <div class="container mx-auto px-4 py-16">
      <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="card bg-base-100 shadow-xl">
          <div class="card-body">
            <h2 class="card-title">Мгновенный расчет</h2>
            <p>Результат за секунду с учетом всех параметров</p>
            <div class="card-actions justify-end">
              <button class="btn btn-primary btn-sm">Подробнее</button>
            </div>
          </div>
        </div>

        <div class="card bg-base-100 shadow-xl">
          <div class="card-body">
            <h2 class="card-title">Точные цены</h2>
            <p>Актуальный прайс-лист от производителя</p>
            <div class="card-actions justify-end">
              <button class="btn btn-primary btn-sm">Подробнее</button>
            </div>
          </div>
        </div>

        <div class="card bg-base-100 shadow-xl">
          <div class="card-body">
            <h2 class="card-title">Кэшбек до 25%</h2>
            <p>Персональное вознаграждение на карту</p>
            <div class="card-actions justify-end">
              <!-- <button class="btn btn-primary btn-sm">Подробнее</button> -->
              <BaseButton>Точно стиль</BaseButton>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Footer с daisyUI -->
    <footer class="footer footer-center p-10 bg-primary text-primary-content">
      <aside>
        <p class="font-bold">Геосмета</p>
        <p>Copyright © 2026 - Все права защищены</p>
      </aside>
    </footer>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import BaseButton from "./shared/ui/BaseButton.vue";

const themes = ["light", "dark", "cupcake", "bumblebee", "geosmeta"];
const selectedTheme = ref("geosmeta");

const heroStyle = {
  backgroundImage: "linear-gradient(135deg, #1E3A5F 0%, #152C48 100%)",
};

const changeTheme = () => {
  document.documentElement.setAttribute("data-theme", selectedTheme.value);
};

// Установка темы по умолчанию
changeTheme();
</script>
