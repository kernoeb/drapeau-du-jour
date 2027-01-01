import Particles from '@tsparticles/vue3';
import { loadFull } from 'tsparticles';
import { createApp } from 'vue';

import App from './App.vue';
import './index.css';

createApp(App)
  .use(Particles, {
    init: loadFull,
  })
  .mount('#app');
