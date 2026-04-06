<template>
 <div class="one-page min-h-screen bg-base-200">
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
        <PhoneManager />
        <div class="max-w-md">
          
          <h1 class="mb-5 text-5xl font-bold font-montserrat">
            
            ГЕОРЕШЕТКА <span class="text-secondary">ОБЪЁМНАЯ</span>
          </h1>
          <p class="mb-5">
            Для дорог, склонов и откосов, участков, парковок, ландшафтных работ
          </p>
          <!-- <button class="btn btn-primary">Рассчитать стоимость</button> -->
        </div>
      </div>
    </div>


    <section>
        <div class="attantion">
            <p>
                <span>
                    На данном сайте Вы можете узнать актуальные цены Георешетки для Вашего проекта.<br>
                    А также узнать размер персонального Вознаграждения за сделанный Заказ.
                </span>
            </p>
            <p class="attantion-2">
              <span>
                 «Мы решили пересмотреть свой подход к рекламному бюджету и выплачивать вознаграждение<br>
                 за фактический привлеченный заказ на прямую, избегая расходов на рекламу».
              </span>
            </p>


           

        </div>
        <PersonalOffer />
    </section>




    <!-- Пример карточек с daisyUI -->
    <!-- <div class="container mx-auto px-4 py-16">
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
              <!-- <BaseButton>Точно стиль</BaseButton>
            </div>
          </div>
        </div>
      </div>
    </div> -->


    <!-- <DownloadPrice /> -->
    <!-- Footer с daisyUI -->
    <Footer />
 </div> 

</template>

<script setup lang="ts">
  // import BaseButton from "../shared/ui/BaseButton.vue";
  import PersonalOffer from "./PersonalOffer.vue";
  import Footer from "./Footer.vue";
  import PhoneManager from "./PhoneManager.vue";
  // import DownloadPrice from "@/widgets/PriceDownloadWidget/components/DownloadPrice.vue";
  const heroStyle = {
    backgroundImage: "linear-gradient(135deg, #1E3A5F 0%, #152C48 100%)",
  };
</script>

<style>
  .one-page {
    height: auto;
  }

    .hero-content {
        text-align: center;
        color: #fff;
        font-size: 14px;
        font-weight: bold;
        margin-bottom: 5px;
        background-color: oklch(50% 0.134 242.749);
        padding: 10px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        max-width: 800px;
        /* margin: 0 auto; */
        background-color: #1E3A5F;
        background-image: linear-gradient(135deg, #1E3A5F 0%, #152C48 100%); 
        padding-bottom: 4px;
        padding-top: 4px;
    }

    .attantion {
      text-align: center;
      font-size: 14px;
      font-weight: normal;
      /* color: #fff; */
      /* background-color: #0c70a2; */
      color: #0c70a2;
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
      max-width: 800px;
      margin: 0 auto;
      padding-bottom: 10px;
      padding-top: 10px;
    }

    .attantion-2 {
      font-weight: bolder;
      color: oklch(12.9% 0.042 264.695);
      padding-top: 10px;
      padding-bottom: 10px;
      font-size: 16px;
    }
</style>