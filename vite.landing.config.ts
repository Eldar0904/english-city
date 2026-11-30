import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  root: 'landing',
  base: '/english-city/',
  publicDir: '../public',
  plugins: [react()],
  build: { outDir: '../dist-landing', emptyOutDir: true },
});
