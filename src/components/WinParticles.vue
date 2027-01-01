<script setup lang="ts">
const particlesOptions = {
  emitters: {
    position: {
      x: 50,
      y: 100,
    },
    rate: {
      quantity: 5,
      delay: 0.15,
    },
  },
  particles: {
    paint: {
      fill: {
        enable: true,
        color: {
          value: ['#1E00FF', '#FF0061', '#E1FF00', '#00FF9E'],
        },
      },
    },
    move: {
      decay: 0.05,
      direction: 'top' as const,
      enable: true,
      gravity: {
        enable: true,
      },
      outModes: {
        top: 'none' as const,
        default: 'destroy' as const,
      },
      speed: {
        min: 75,
        max: 150,
      },
    },
    number: {
      value: 0,
    },
    opacity: {
      value: 1,
    },
    rotate: {
      value: {
        min: 0,
        max: 360,
      },
      direction: 'random' as const,
      animation: {
        enable: true,
        speed: 30,
      },
    },
    tilt: {
      direction: 'random' as const,
      enable: true,
      value: {
        min: 0,
        max: 360,
      },
      animation: {
        enable: true,
        speed: 30,
      },
    },
    size: {
      value: 3,
      animation: {
        enable: true,
        startValue: 'min' as const,
        count: 1,
        speed: 16,
        sync: true,
      },
    },
    roll: {
      darken: {
        enable: true,
        value: 25,
      },
      enlighten: {
        enable: true,
        value: 25,
      },
      enable: true,
      speed: {
        min: 5,
        max: 15,
      },
    },
    wobble: {
      distance: 30,
      enable: true,
      speed: {
        min: -7,
        max: 7,
      },
    },
    shape: {
      type: ['circle', 'square'],
      options: {},
    },
  },
};
</script>

<template>
  <!-- Fixed from the start: the canvas is in the page flow until tsparticles styles it -->
  <div class="pointer-events-none fixed inset-0">
    <vue-particles id="particles" :options="particlesOptions" />
  </div>
</template>
