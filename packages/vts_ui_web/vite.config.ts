import { defineConfig, type Plugin } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'node:path';
import fs from 'node:fs';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

function copyCssPlugin(): Plugin {
  return {
    name: 'copy-vts-css',
    writeBundle() {
      const srcCss = path.resolve(__dirname, 'src/styles/index.css');
      const distCss = path.resolve(__dirname, 'dist/styles.css');
      if (fs.existsSync(srcCss)) {
        fs.mkdirSync(path.dirname(distCss), { recursive: true });
        fs.copyFileSync(srcCss, distCss);
      }
    },
  };
}

export default defineConfig({
  plugins: [react(), copyCssPlugin()],
  build: {
    lib: {
      entry: path.resolve(__dirname, 'src/index.ts'),
      name: 'VtsUiWeb',
      formats: ['es'],
      fileName: () => 'index.js',
    },
    rollupOptions: {
      external: [
        'react',
        'react-dom',
        'react/jsx-runtime',
        'lucide-react',
      ],
      output: {
        globals: {
          react: 'React',
          'react-dom': 'ReactDOM',
          'lucide-react': 'LucideReact',
        },
      },
    },
    sourcemap: true,
    emptyOutDir: true,
  },
});
