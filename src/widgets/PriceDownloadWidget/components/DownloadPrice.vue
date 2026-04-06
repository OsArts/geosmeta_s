<!-- src/widgets/PriceDownloadWidget/components/DownloadPrice.vue -->
<template>
  <div class="download-price text-center py-8">
    <!-- <h3 class="text-lg font-semibold mb-4">Скачайте актуальный прайс-лист</h3> -->
    <button
      @click="downloadPrice"
      class="btn btn-secondary hover:bg-secondary-focus transition"
    >
      💾 Скачать прайс (PDF)
    </button>
  </div>
</template>

<script setup lang="ts">
const downloadPrice = () => {
  // Файл должен быть в /public/price.pdf
  const url = '/price_2026_04.pdf';
  const link = document.createElement('a');
  link.href = url;
  link.download = 'geosmeta77.ru_+7(968)446-49-44_price_2026_04.pdf'; // Имя, под которым сохранится файл
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
};
</script>

<style scoped>
/* Можно убрать, если используете daisyUI стили */
.btn {
  padding: 10px 20px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 600;
}

.btn-secondary {
  background-color: #fbbf24;
  color: #1f2937;
}

.btn-secondary:hover {
  background-color: #f59e0b;
}
</style>