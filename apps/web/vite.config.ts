import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { resolve } from "path";
import { fileURLToPath, URL } from "node:url";

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    host: true,
  },
  resolve: {
    alias: {
      "@": fileURLToPath(new URL("./src", import.meta.url)),
      "@/database": fileURLToPath(
        new URL("../../packages/database/src", import.meta.url)
      ),
      "@/shared": fileURLToPath(
        new URL("../../packages/shared/src", import.meta.url)
      ),
      "@/data": fileURLToPath(
        new URL("../../packages/data/src", import.meta.url)
      ),
    },
  },
  build: {
    outDir: "dist",
    sourcemap: true,
  },
});
