return {
  cmd = { 'tailwindcss-language-server', '--stdio' },
  filetypes = {
    'html', 'css', 'scss', 'sass', 'less',
    'javascript', 'javascriptreact',
    'typescript', 'typescriptreact',
    'vue', 'svelte', 'astro',
  },
  root_markers = {
    'tailwind.config.js', 'tailwind.config.cjs',
    'tailwind.config.mjs', 'tailwind.config.ts',
    'postcss.config.js', 'postcss.config.ts',
    'package.json', '.git',
  },
  settings = {
    tailwindCSS = {
      validate = true,
      classAttributes = { 'class', 'className', 'class:list', 'classList', 'ngClass' },
    },
  },
}
