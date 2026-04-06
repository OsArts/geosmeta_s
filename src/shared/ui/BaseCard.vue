<template>
  <div
    :class="[
      'card',
      variantClasses[variant],
      sizeClasses[size],
      {
        'card-side': side,
        glass: glass,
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
  variant?: "default" | "shadow" | "bordered" | "glass";
  size?: "sm" | "md" | "lg" | "compact";
  title?: string;
  side?: boolean;
  glass?: boolean;
  className?: string;
}

withDefaults(defineProps<Props>(), {
  variant: "default",
  size: "md",
  side: false,
  glass: false,
  className: "",
});

const variantClasses = {
  default: "bg-base-100",
  shadow: "bg-base-100 shadow-xl",
  bordered: "border border-base-300 bg-base-100",
  glass: "glass",
};

const sizeClasses = {
  sm: "card-sm",
  md: "card-md",
  lg: "card-lg",
  compact: "card-compact",
};
</script>
