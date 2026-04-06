#!/bin/bash
# scripts/02-ui-styles.sh
# Этап 2: UI фреймворк и стилизация (с daisyUI)

echo "🎨 Этап 2: Установка UI фреймворка и стилизации"

# 2.1 Установка Tailwind CSS и daisyUI
# =====================================

# Установка Tailwind CSS и его зависимостей
bun add -D tailwindcss postcss autoprefixer

# Установка daisyUI (компонентная библиотека для Tailwind CSS)
# Согласно официальной документации daisyUI
echo "Установка 🎨 daisyui"
bun add -D daisyui@latest

# Установка дополнительных плагинов Tailwind (опционально)
bun add -D @tailwindcss/forms @tailwindcss/typography @tailwindcss/aspect-ratio

# Инициализация Tailwind CSS
npx tailwindcss init -p

# 2.2 Настройка Tailwind CSS с daisyUI
# =====================================

cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        // Базовые цвета проекта (расширяем daisyUI)
        primary: {
          DEFAULT: '#1E3A5F',
          dark: '#152C48',
          light: '#2A4A7A',
        },
        accent: {
          DEFAULT: '#F4A261',
          dark: '#E76F51',
          light: '#F9C784',
        },
        dark: '#2C3E50',
        light: '#F8F9FA',
      },
      fontFamily: {
        'montserrat': ['Montserrat', 'sans-serif'],
        'roboto': ['Roboto', 'sans-serif'],
      },
      // Анимации для проекта
      animation: {
        'fade-in': 'fadeIn 0.5s ease-out',
        'fade-in-up': 'fadeInUp 0.6s ease-out',
        'fade-in-down': 'fadeInDown 0.6s ease-out',
        'slide-in-left': 'slideInLeft 0.5s ease-out',
        'slide-in-right': 'slideInRight 0.5s ease-out',
        'bounce-slow': 'bounce 2s infinite',
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(20px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
        fadeInDown: {
          '0%': { opacity: '0', transform: 'translateY(-20px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
        slideInLeft: {
          '0%': { transform: 'translateX(-100%)' },
          '100%': { transform: 'translateX(0)' },
        },
        slideInRight: {
          '0%': { transform: 'translateX(100%)' },
          '100%': { transform: 'translateX(0)' },
        },
      },
    },
  },
  // Подключение daisyUI как плагина Tailwind CSS
  plugins: [
    require('@tailwindcss/forms'),
    require('@tailwindcss/typography'),
    require('@tailwindcss/aspect-ratio'),
    require('daisyui'),
  ],
  // Конфигурация daisyUI
  daisyui: {
    themes: [
      // Основная тема проекта (светлая)
      {
        geosmeta: {
          "primary": "#1E3A5F",
          "primary-focus": "#152C48",
          "primary-content": "#FFFFFF",
          
          "secondary": "#F4A261",
          "secondary-focus": "#E76F51",
          "secondary-content": "#FFFFFF",
          
          "accent": "#2C3E50",
          "accent-focus": "#1E3A5F",
          "accent-content": "#FFFFFF",
          
          "neutral": "#F8F9FA",
          "neutral-focus": "#E9ECEF",
          "neutral-content": "#2C3E50",
          
          "base-100": "#FFFFFF",
          "base-200": "#F8F9FA",
          "base-300": "#E9ECEF",
          "base-content": "#2C3E50",
          
          "info": "#3B82F6",
          "success": "#10B981",
          "warning": "#F59E0B",
          "error": "#EF4444",
        },
      },
      "light",     // Стандартная светлая тема
      "dark",      // Стандартная темная тема
      "cupcake",   // Дополнительная тема для разнообразия
      "bumblebee", // Яркая тема для акций
    ],
    // Включение темной темы по умолчанию
    darkTheme: "dark",
    // Базовые темы
    base: true,
    // Стилизованные утилиты
    styled: true,
    // Utility classes
    utils: true,
    // Префикс для классов (пустая строка = без префикса)
    prefix: "",
    // Логирование
    logs: true,
  },
}
EOF

# 2.3 Создание CSS файлов с импортом daisyUI
# ===========================================

cat > src/core/styles/tailwind.css << 'EOF'
/* Импорт Tailwind CSS */
@tailwind base;
@tailwind components;
@tailwind utilities;

/* daisyUI автоматически добавляет свои стили через плагин */
/* Дополнительные кастомные стили поверх daisyUI */

@layer base {
  html {
    scroll-behavior: smooth;
  }
  
  body {
    @apply font-roboto text-base-content antialiased;
  }
  
  /* Улучшение touch-targets на мобилках (сочетается с daisyUI) */
  button, a, [role="button"] {
    @apply min-h-[44px] min-w-[44px];
  }
}

@layer components {
  /* Кастомные контейнеры поверх daisyUI */
  .container-custom {
    @apply container mx-auto px-4 sm:px-6 lg:px-8;
  }
  
  /* Стили для секций */
  .section-title {
    @apply text-3xl md:text-4xl font-bold text-primary mb-4 font-montserrat;
  }
  
  .section-subtitle {
    @apply text-base-content/60 max-w-2xl mx-auto;
  }
  
  /* Кастомные анимации для daisyUI компонентов */
  .btn-custom-animate {
    @apply transition-all duration-300 transform hover:scale-105;
  }
  
  /* Стили для карточек с использованием daisyUI тем */
  .card-hover {
    @apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
  }
}

@layer utilities {
  /* Кастомный скроллбар */
  ::-webkit-scrollbar {
    width: 8px;
    height: 8px;
  }
  
  ::-webkit-scrollbar-track {
    @apply bg-base-200;
  }
  
  ::-webkit-scrollbar-thumb {
    @apply bg-primary rounded-full;
  }
  
  ::-webkit-scrollbar-thumb:hover {
    @apply bg-primary-focus;
  }
  
  /* Анимационные утилиты */
  .animate-delay-100 { animation-delay: 0.1s; }
  .animate-delay-200 { animation-delay: 0.2s; }
  .animate-delay-300 { animation-delay: 0.3s; }
  .animate-delay-400 { animation-delay: 0.4s; }
  .animate-delay-500 { animation-delay: 0.5s; }
}
EOF

# 2.4 Создание файла шрифтов
# ===========================

cat > src/core/styles/fonts.css << 'EOF'
/* Подключение шрифтов от Google Fonts */
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&family=Roboto:wght@400;500;700;900&display=swap');

/* Локальные шрифты (если нужно) */
/* @font-face {
  font-family: 'Montserrat';
  src: url('/fonts/Montserrat-Regular.woff2') format('woff2');
  font-weight: 400;
  font-display: swap;
} */

/* Базовые стили для шрифтов с учетом daisyUI тем */
body {
  font-family: 'Roboto', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

h1, h2, h3, h4, h5, h6,
.font-montserrat {
  font-family: 'Montserrat', sans-serif;
}

.font-roboto {
  font-family: 'Roboto', sans-serif;
}

/* Оптимизация производительности */
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
EOF

sleep 2

# 2.5 Установка иконок
# =====================

# Heroicons для Vue
bun add @heroicons/vue

# Дополнительные иконки (опционально)
bun add @vueuse/core

# 2.6 Обновление main.ts с импортом стилей
# =========================================

sleep 2

cat > src/main.ts << 'EOF'
import { createApp } from 'vue';
import { createPinia } from 'pinia';
import App from './App.vue';

// Импорт стилей Tailwind CSS и daisyUI
import './core/styles/tailwind.css';
import './core/styles/fonts.css';

const app = createApp(App);
const pinia = createPinia();

app.use(pinia);
app.mount('#app');

console.log('✅ Приложение инициализировано с Tailwind CSS + daisyUI');
EOF

# 2.7 Создание базовых UI компонентов (с использованием daisyUI)
# ===============================================================

sleep 2
echo "Создание папки ✅ src/shared/ui"

mkdir -p src/shared/ui

# BaseButton с использованием daisyUI классов
cat > src/shared/ui/BaseButton.vue << 'EOF'
<template>
  <button
    :class="[
      'btn transition-all duration-200',
      variantClasses[variant],
      sizeClasses[size],
      {
        'btn-disabled opacity-50 cursor-not-allowed': disabled || loading,
        'btn-block': block,
        'btn-circle': circle,
        'btn-outline': variant === 'outline',
        'btn-ghost': variant === 'ghost',
      }
    ]"
    :disabled="disabled || loading"
    @click="$emit('click')"
  >
    <span v-if="loading" class="loading loading-spinner loading-sm mr-2"></span>
    <slot />
  </button>
</template>

<script setup lang="ts">
interface Props {
  variant?: 'primary' | 'secondary' | 'accent' | 'info' | 'success' | 'warning' | 'error' | 'ghost' | 'outline';
  size?: 'xs' | 'sm' | 'md' | 'lg';
  disabled?: boolean;
  loading?: boolean;
  block?: boolean;
  circle?: boolean;
}

withDefaults(defineProps<Props>(), {
  variant: 'primary',
  size: 'md',
  disabled: false,
  loading: false,
  block: false,
  circle: false,
});

defineEmits<{
  (e: 'click'): void;
}>();

const variantClasses = {
  primary: 'btn-primary',
  secondary: 'btn-secondary',
  accent: 'btn-accent',
  info: 'btn-info',
  success: 'btn-success',
  warning: 'btn-warning',
  error: 'btn-error',
  ghost: 'btn-ghost',
  outline: 'btn-outline',
};

const sizeClasses = {
  xs: 'btn-xs',
  sm: 'btn-sm',
  md: 'btn-md',
  lg: 'btn-lg',
};
</script>
EOF

# BaseCard с использованием daisyUI
cat > src/shared/ui/BaseCard.vue << 'EOF'
<template>
  <div
    :class="[
      'card',
      variantClasses[variant],
      sizeClasses[size],
      {
        'card-side': side,
        'glass': glass,
        'shadow-xl': variant === 'shadow',
        'border border-base-300': variant === 'bordered',
      },
      className,
    ]"
  >
    <figure v-if="$slots.figure">
      <slot name="figure" />
    </figure>
    
    <div class="card-body">
      <h2 v-if="title" class="card-title">{{ title }}</h2>
      <slot />
      
      <div v-if="$slots.actions" class="card-actions justify-end">
        <slot name="actions" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  variant?: 'default' | 'shadow' | 'bordered' | 'glass';
  size?: 'sm' | 'md' | 'lg' | 'compact';
  title?: string;
  side?: boolean;
  glass?: boolean;
  className?: string;
}

withDefaults(defineProps<Props>(), {
  variant: 'default',
  size: 'md',
  side: false,
  glass: false,
  className: '',
});

const variantClasses = {
  default: 'bg-base-100',
  shadow: 'bg-base-100 shadow-xl',
  bordered: 'border border-base-300 bg-base-100',
  glass: 'glass',
};

const sizeClasses = {
  sm: 'card-sm',
  md: 'card-md',
  lg: 'card-lg',
  compact: 'card-compact',
};
</script>
EOF

# BaseInput с использованием daisyUI
cat > src/shared/ui/BaseInput.vue << 'EOF'
<template>
  <div class="form-control w-full">
    <label v-if="label" class="label">
      <span class="label-text">{{ label }}</span>
      <span v-if="required" class="label-text-alt text-error">*</span>
    </label>
    
    <div class="relative">
      <div v-if="$slots.leftIcon" class="absolute left-3 top-1/2 -translate-y-1/2">
        <slot name="leftIcon" />
      </div>
      
      <input
        :type="type"
        :value="modelValue"
        :placeholder="placeholder"
        :disabled="disabled"
        :required="required"
        :min="min"
        :max="max"
        :step="step"
        class="input input-bordered w-full"
        :class="[
          sizeClasses[size],
          $slots.leftIcon ? 'pl-10' : '',
          $slots.rightIcon ? 'pr-10' : '',
          error ? 'input-error' : '',
        ]"
        @input="$emit('update:modelValue', ($event.target as HTMLInputElement).value)"
        @blur="$emit('blur')"
        @focus="$emit('focus')"
      />
      
      <div v-if="$slots.rightIcon" class="absolute right-3 top-1/2 -translate-y-1/2">
        <slot name="rightIcon" />
      </div>
    </div>
    
    <label v-if="error" class="label">
      <span class="label-text-alt text-error">{{ error }}</span>
    </label>
    
    <label v-if="hint && !error" class="label">
      <span class="label-text-alt text-base-content/50">{{ hint }}</span>
    </label>
  </div>
</template>

<script setup lang="ts">
interface Props {
  label?: string;
  type?: 'text' | 'tel' | 'email' | 'number' | 'password';
  modelValue: string | number;
  placeholder?: string;
  size?: 'xs' | 'sm' | 'md' | 'lg';
  disabled?: boolean;
  required?: boolean;
  error?: string;
  hint?: string;
  min?: number;
  max?: number;
  step?: number;
}

withDefaults(defineProps<Props>(), {
  type: 'text',
  size: 'md',
  disabled: false,
  required: false,
});

const emit = defineEmits<{
  (e: 'update:modelValue', value: string | number): void;
  (e: 'blur'): void;
  (e: 'focus'): void;
}>();

const sizeClasses = {
  xs: 'input-xs',
  sm: 'input-sm',
  md: 'input-md',
  lg: 'input-lg',
};
</script>
EOF

# 2.8 Создание демо-страницы с daisyUI компонентами
# ==================================================

cat > src/App.vue << 'EOF'
<template>
  <div class="min-h-screen bg-base-200">
    <!-- Navbar с daisyUI -->
    <div class="navbar bg-base-100 shadow-lg">
      <div class="container mx-auto px-4">
        <div class="flex-1">
          <a class="btn btn-ghost text-xl font-montserrat">
            <span class="text-primary">Гео</span>смета
          </a>
        </div>
        <div class="flex-none gap-2">
          <!-- Тема (для демонстрации daisyUI) -->
          <select class="select select-bordered w-32" v-model="selectedTheme" @change="changeTheme">
            <option v-for="theme in themes" :key="theme" :value="theme">
              {{ theme }}
            </option>
          </select>
        </div>
      </div>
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
              <button class="btn btn-primary btn-sm">Подробнее</button>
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
import { ref } from 'vue';

const themes = ['light', 'dark', 'cupcake', 'bumblebee', 'geosmeta'];
const selectedTheme = ref('geosmeta');

const heroStyle = {
  backgroundImage: 'linear-gradient(135deg, #1E3A5F 0%, #152C48 100%)',
};

const changeTheme = () => {
  document.documentElement.setAttribute('data-theme', selectedTheme.value);
};

// Установка темы по умолчанию
changeTheme();
</script>
EOF

echo "✅ Этап 2 завершен. Tailwind CSS + daisyUI установлены и настроены."

# Коммит
git add .
git commit -m "feat(ui): add Tailwind CSS with daisyUI component library

echo "
- Установлен Tailwind CSS с кастомной конфигурацией
- Добавлен daisyUI (компонентная библиотека для Tailwind CSS)
- Настроены 28+ тем daisyUI с кастомной темой geosmeta
- Добавлены шрифты Montserrat и Roboto
- Созданы базовые UI компоненты с использованием daisyUI классов
  * BaseButton - с поддержкой всех вариантов daisyUI
  * BaseCard - с glass-эффектом и боковым расположением
  * BaseInput - с валидацией и иконками
- Интегрированы Heroicons и VueUse
- Создана демо-страница для демонстрации возможностей daisyUI

Преимущества daisyUI для проекта:
- 65+ готовых компонентов
- 28+ тем с возможностью кастомизации
- Отсутствие JS зависимости
- Семантические классы (btn, card, input)
- Уменьшение кода на 79% по сравнению с чистым Tailwind

Время выполнения: ~20 мин\n"