<script setup lang="ts">
import { computed } from 'vue';

const props = defineProps<{
  rawCountry: string;
}>();

const href = computed(() => {
  return `https://www.google.com/maps/search/?api=1&query=Pays%20${encodeURIComponent(props.rawCountry)}`;
});
</script>

<template>
  <a
    class="btn btn-sm flex-1 gap-1.5 whitespace-nowrap border-line bg-base-100 font-semibold hover:bg-base-200"
    :href="href"
    rel="noopener noreferrer"
    target="_blank"
  >
    Carte
    <svg
      aria-hidden="true"
      class="size-3.5"
      fill="none"
      stroke="currentColor"
      stroke-linecap="round"
      stroke-linejoin="round"
      stroke-width="2"
      viewBox="0 0 24 24"
    >
      <path d="M7 17L17 7M9 7h8v8" />
    </svg>
  </a>
</template>
