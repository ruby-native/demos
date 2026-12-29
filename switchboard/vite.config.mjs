import { defineConfig } from "vite"
import ViteRuby from "vite-plugin-ruby"
import react from "@vitejs/plugin-react"
import vue from "@vitejs/plugin-vue"
import tailwindcss from "@tailwindcss/vite"
import { resolve } from "path"
import { existsSync } from "fs"

const localGemPackages = resolve(import.meta.dirname, "../../gem/packages")
const localGemAliases = existsSync(localGemPackages)
  ? {
      "@ruby-native/react": resolve(localGemPackages, "react/index.js"),
      "@ruby-native/vue": resolve(localGemPackages, "vue/index.js"),
    }
  : {}

export default defineConfig({
  plugins: [ViteRuby(), react(), vue(), tailwindcss()],
  resolve: {
    alias: {
      "~": resolve(import.meta.dirname, "app/frontend"),
      ...localGemAliases,
    },
    dedupe: ["react", "react-dom", "vue"],
  },
})
