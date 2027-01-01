/// <reference types="vite/client" />

import type { ISourceOptions } from '@tsparticles/engine';
import type { DefineComponent } from 'vue';

declare module 'vue' {
  // `@tsparticles/vue3` registers this component but does not export its type
  interface GlobalComponents {
    'vue-particles': DefineComponent<{ id: string; options?: ISourceOptions }>;
  }
}
