#!/bin/bash
# scripts/02-ui-styles.sh
# Этап 2: UI фреймворк и стилизация

echo "🎨 Этап 2: Установка UI фреймворка и стилизации"

# 2.1 Установка Tailwind CSS и зависимостей
# ==========================================

bun add -D tailwindcss postcss autoprefixer
bun add -D @tailwindcss/forms @tailwindcss/typography @tailwindcss/aspect-ratio

# Инициализация Tailwind
npx tailwindcss init -p

# 2.2 Настройка Tailwind
# =======================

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
  plugins: [
    require('@tailwindcss/forms'),
    require('@tailwindcss/typography'),
    require('@tailwindcss/aspect-ratio'),
  ],
}
EOF

# 2.3 Создание CSS файлов
# ========================

cat > src/core/styles/tailwind.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  html {
    scroll-behavior: smooth;
  }
  
  body {
    @apply font-roboto text-dark antialiased;
  }
  
  button, a, [role="button"] {
    @apply min-h-[44px] min-w-[44px];
  }
}

@layer components {
  .container-custom {
    @apply container mx-auto px-4 sm:px-6 lg:px-8;
  }
  
  .section-title {
    @apply text-3xl md:text-4xl font-bold text-primary mb-4 font-montserrat;
  }
  
  .section-subtitle {
    @apply text-dark/60 max-w-2xl mx-auto;
  }
}

@layer utilities {
  ::-webkit-scrollbar {
    width: 8px;
    height: 8px;
  }
  
  ::-webkit-scrollbar-track {
    @apply bg-light;
  }
  
  ::-webkit-scrollbar-thumb {
    @apply bg-primary rounded-full;
  }
  
  ::-webkit-scrollbar-thumb:hover {
    @apply bg-primary-dark;
  }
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

/* Базовые стили для шрифтов */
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

# 2.5 Установка иконок (опционально)
# ====================================

# Heroicons
bun add @heroicons/vue

# VueUse для утилит
bun add @vueuse/core

# 2.6 Обновление main.ts с импортом стилей
# =========================================

cat > src/main.ts << 'EOF'
import { createApp } from 'vue';
import { createPinia } from 'pinia';
import App from './App.vue';

// Импорт стилей
import './core/styles/tailwind.css';
import './core/styles/fonts.css';

const app = createApp(App);
const pinia = createPinia();

app.use(pinia);
app.mount('#app');

console.log('✅ Приложение инициализировано со стилями');
EOF

# 2.7 Создание базовых UI компонентов
# ====================================

mkdir -p src/shared/ui

# BaseButton
cat > src/shared/ui/BaseButton.vue << 'EOF'
<template>
  <button
    :class="[
      'inline-flex items-center justify-center font-semibold transition-all duration-200',
      'focus:outline-none focus:ring-2 focus:ring-offset-2',
      variantClasses[variant],
      sizeClasses[size],
      { 'opacity-50 cursor-not-allowed': disabled || loading }
    ]"
    :disabled="disabled || loading"
    @click="$emit('click')"
  >
    <svg 
      v-if="loading" 
      class="animate-spin mr-2 h-4 w-4" 
      viewBox="0 0 24 24"
    >
      <circle 
        class="opacity-25" 
        cx="12" cy="12" r="10" 
        stroke="currentColor" 
        stroke-width="4" 
        fill="none" 
      />
      <path 
        class="opacity-75" 
        fill="currentColor" 
        d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" 
      />
    </svg>
    <slot />
  </button>
</template>

<script setup lang="ts">
interface Props {
  variant?: 'primary' | 'secondary' | 'outline' | 'ghost';
  size?: 'sm' | 'md' | 'lg';
  disabled?: boolean;
  loading?: boolean;
}

withDefaults(defineProps<Props>(), {
  variant: 'primary',
  size: 'md',
  disabled: false,
  loading: false,
});

defineEmits<{
  (e: 'click'): void;
}>();

const variantClasses = {
  primary: 'bg-primary text-white hover:bg-primary-dark focus:ring-primary',
  secondary: 'bg-accent text-white hover:bg-accent-dark focus:ring-accent',
  outline: 'border-2 border-primary text-primary hover:bg-primary hover:text-white',
  ghost: 'text-primary hover:bg-light',
};

const sizeClasses = {
  sm: 'px-3 py-1.5 text-sm rounded-md',
  md: 'px-4 py-2 text-base rounded-lg',
  lg: 'px-6 py-3 text-lg rounded-xl',
};
</script>
EOF

echo "✅ Этап 2 завершен. UI фреймворк и стили установлены."

# Коммит
git add .
git commit -m "feat(ui): add Tailwind CSS and base UI components

echo "
- Установлен Tailwind CSS с кастомной конфигурацией 
- Добавлены шрифты Montserrat и Roboto 
- Созданы базовые CSS файлы со стилями 
- Добавлен BaseButton компонент 
- Настроены анимации и утилиты
- Интегрированы Heroicons и VueUse\n
Время выполнения: ~20 мин\n"
