/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{vue,js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        // Базовые цвета проекта (расширяем daisyUI)
        primary: {
          DEFAULT: "#1E3A5F",
          dark: "#152C48",
          light: "#2A4A7A",
        },
        accent: {
          DEFAULT: "#F4A261",
          dark: "#E76F51",
          light: "#F9C784",
        },
        dark: "#2C3E50",
        light: "#F8F9FA",
      },
      fontFamily: {
        montserrat: ["Montserrat", "sans-serif"],
        roboto: ["Roboto", "sans-serif"],
      },
      // Анимации для проекта
      animation: {
        "fade-in": "fadeIn 0.5s ease-out",
        "fade-in-up": "fadeInUp 0.6s ease-out",
        "fade-in-down": "fadeInDown 0.6s ease-out",
        "slide-in-left": "slideInLeft 0.5s ease-out",
        "slide-in-right": "slideInRight 0.5s ease-out",
        "bounce-slow": "bounce 2s infinite",
      },
      keyframes: {
        fadeIn: {
          "0%": { opacity: "0" },
          "100%": { opacity: "1" },
        },
        fadeInUp: {
          "0%": { opacity: "0", transform: "translateY(20px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
        fadeInDown: {
          "0%": { opacity: "0", transform: "translateY(-20px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
        slideInLeft: {
          "0%": { transform: "translateX(-100%)" },
          "100%": { transform: "translateX(0)" },
        },
        slideInRight: {
          "0%": { transform: "translateX(100%)" },
          "100%": { transform: "translateX(0)" },
        },
      },
    },
  },
  // Подключение daisyUI как плагина Tailwind CSS
  plugins: [
    require("@tailwindcss/forms"),
    require("@tailwindcss/typography"),
    require("@tailwindcss/aspect-ratio"),
    require("daisyui"),
  ],
  // Конфигурация daisyUI
  daisyui: {
    themes: [
      // Основная тема проекта (светлая)
      {
        geosmeta: {
          primary: "#1E3A5F",
          "primary-focus": "#152C48",
          "primary-content": "#FFFFFF",

          secondary: "#F4A261",
          "secondary-focus": "#E76F51",
          "secondary-content": "#FFFFFF",

          accent: "#2C3E50",
          "accent-focus": "#1E3A5F",
          "accent-content": "#FFFFFF",

          neutral: "#F8F9FA",
          "neutral-focus": "#E9ECEF",
          "neutral-content": "#2C3E50",

          "base-100": "#FFFFFF",
          "base-200": "#F8F9FA",
          "base-300": "#E9ECEF",
          "base-content": "#2C3E50",

          info: "#3B82F6",
          success: "#10B981",
          warning: "#F59E0B",
          error: "#EF4444",
        },
      },
      "light", // Стандартная светлая тема
      "dark", // Стандартная темная тема
      "cupcake", // Дополнительная тема для разнообразия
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
};
