// Cores e fonte do Tailwind usadas no site.
// O CSS pronto fica em assets/tailwind.css: depois de mudar este arquivo ou de usar
// uma classe do Tailwind nova no index.html, gere de novo (veja ferramentas/gerar-css.ps1).
module.exports = {
  content: ['./index.html'],
  theme: {
    extend: {
      colors: {
        fundo: '#000000',
        placa: '#0A0E18',
        linha: '#1C2740',
        azul: '#2B7BFF',
        gelo: '#F2F6FC',
        nevoa: '#9AA5B5',
        racing: '#FF2A2F',
        zap: '#25D366'
      },
      fontFamily: { sans: ['Archivo', 'system-ui', 'sans-serif'] }
    }
  }
}
