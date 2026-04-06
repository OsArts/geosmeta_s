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
      },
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
  variant?:
    | "primary"
    | "secondary"
    | "accent"
    | "info"
    | "success"
    | "warning"
    | "error"
    | "ghost"
    | "outline";
  size?: "xs" | "sm" | "md" | "lg";
  disabled?: boolean;
  loading?: boolean;
  block?: boolean;
  circle?: boolean;
}

withDefaults(defineProps<Props>(), {
  variant: "primary",
  size: "md",
  disabled: false,
  loading: false,
  block: false,
  circle: false,
});

defineEmits<{
  (e: "click"): void;
}>();

const variantClasses = {
  primary: "btn-primary",
  secondary: "btn-secondary",
  accent: "btn-accent",
  info: "btn-info",
  success: "btn-success",
  warning: "btn-warning",
  error: "btn-error",
  ghost: "btn-ghost",
  outline: "btn-outline",
};

const sizeClasses = {
  xs: "btn-xs",
  sm: "btn-sm",
  md: "btn-md",
  lg: "btn-lg",
};
</script>

<style scoped>
.btn-secondary {
  padding: 50px 20px; /* Поля внутри кнопки */
}
.btn {
  background-color: #026e36;
  color: #e9e9e9;
  border: none; /* Убираем границу */
  border-radius: 5px; /* Скругляем углы */
  padding: 10px 20px; /* Поля внутри кнопки */
  font-size: 16px; /* Размер шрифта */
  transition: background-color 0.3s ease; /* Анимация при наведении */
  cursor: pointer; /* Изменяем курсор при наведении */
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Тень для более глубокого эффекта */
  outline: none; /* Убираем внешнюю обводку */
  outline-offset: 0; /* Убираем отступ внешней обводки */
  margin: 10px; /* Отступы вокруг кнопки */
  width: 100%; /* Ширина кнопки */
  height: 100%; /* Высота кнопки */
  display: flex;
  align-items: center;
  justify-content: center;
  justify-self: center;
  text-align: center;
  text-decoration: none;
  width: 25%;
}
</style>
