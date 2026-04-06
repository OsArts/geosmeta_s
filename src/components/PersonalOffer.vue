<template>
  <section class="p_offer" >
    <div class="text-center py-8">
      <h3 class="text-lg font-semibold mb-4">Скачайте актуальный прайс-лист</h3>
      <span>
        Чтобы
        ПОЛУЧИТЬ СКИДКУ<br>
        и персональное вознаграждение<br>
        Нажмите на кнопку<br>
      </span>      
    </div>
    <div>
      <!-- <BaseButton>СКАЧАТЬ АКТУАЛЬНЫЙ ПРАЙС ЛИСТ - ГЕОРЕШЕТКА</BaseButton> -->
      <DownloadPrice />
    </div>
  </section>
</template>

<script setup lang="ts">
  // import BaseButton from "../shared/ui/BaseButton.vue";
  import DownloadPrice from "@/widgets/PriceDownloadWidget/components/DownloadPrice.vue";

  // const heroStyle = {
  //   backgroundImage: "linear-gradient(135deg, #1E3A5F 0%, #152C48 100%)",
  // };
</script>

<style>
.p_offer {
  align-items: center;
  padding-bottom: 40px;
  /* background-color: #1E3A5F;  oklch(60% 0.118 184.704) */
  /* background-color: oklch(60% 0.118 184.704); */
  background-color: oklch(38.6% 0.063 188.416);

  color: #e9e9e9;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  height: 100%;
  margin: 0;
  font-size: 16px;
  font-weight: 500;
  line-height: 1.5;
  text-align: center;
  transition: background-color 0.3s ease;
 
  outline: none;
  outline-offset: 0;

  /* Добавим flex для центрирования содержимого по вертикали и горизонтали */
  display: flex;
  flex-direction: column;
  justify-content: center;

  /* Убедимся, что внутренние отступы не увеличивают общую ширину */
  box-sizing: border-box;
}

/* Мобильные устройства (до 480px) */
@media (max-width: 480px) {
  .p_offer {
    font-size: 12px;
    padding: 2px 4px 6px;
    border-radius: 28px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    height: 160px;
  }
}

/* Планшеты (481px – 768px) */
@media (min-width: 481px) and (max-width: 768px) {
  .p_offer {
    font-size: 12px;
    padding-bottom: 35px;
    padding-left: 10px;
    padding-right: 10px;
    
  }
}

/* Десктоп (от 769px) */
@media (min-width: 769px) {
  .p_offer {
    font-size: 16px;
    padding-bottom: 40px;
  }
}

  .upsale {
    /* background-color: #FFD700; */
    /* color: #000; */
    /* padding: 5px; */
    border-radius: 5px;
    font-weight: bold;
    font-size: 18px;
    margin: 10px;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;

  }
</style>