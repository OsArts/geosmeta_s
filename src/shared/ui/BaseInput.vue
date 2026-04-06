<template>
  <div class="form-control w-full">
    <label v-if="label" class="label">
      <span class="label-text">{{ label }}</span>
      <span v-if="required" class="label-text-alt text-error">*</span>
    </label>

    <div class="relative">
      <div
        v-if="$slots.leftIcon"
        class="absolute left-3 top-1/2 -translate-y-1/2"
      >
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
        @input="
          $emit('update:modelValue', ($event.target as HTMLInputElement).value)
        "
        @blur="$emit('blur')"
        @focus="$emit('focus')"
      />

      <div
        v-if="$slots.rightIcon"
        class="absolute right-3 top-1/2 -translate-y-1/2"
      >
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
  type?: "text" | "tel" | "email" | "number" | "password";
  modelValue: string | number;
  placeholder?: string;
  size?: "xs" | "sm" | "md" | "lg";
  disabled?: boolean;
  required?: boolean;
  error?: string;
  hint?: string;
  min?: number;
  max?: number;
  step?: number;
}

withDefaults(defineProps<Props>(), {
  type: "text",
  size: "md",
  disabled: false,
  required: false,
});

const emit = defineEmits<{
  (e: "update:modelValue", value: string | number): void;
  (e: "blur"): void;
  (e: "focus"): void;
}>();

const sizeClasses = {
  xs: "input-xs",
  sm: "input-sm",
  md: "input-md",
  lg: "input-lg",
};
</script>
