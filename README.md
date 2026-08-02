# Pedrosas Digital Gateway

Cria um website institucional em HTML5 + Tailwind CSS (sem framework JavaScript, sem React) para a empresa portuguesa "Pedrosas Informática", uma empresa de soluções informáticas para empresas, fundada em 1998.

ESTRUTURA DE PÁGINAS (ficheiros HTML separados, site multi-página, sem router):
- index.html (Homepage)
- servicos.html
- empresas.html
- sobre-nos.html
- contactos.html

DESIGN SYSTEM GLOBAL:
- Tipografia: Manrope em todo o site (importar do Google Fonts) — títulos peso 600, texto corrido peso 400, texto de botões peso 500.
- Cores: laranja #D95B20 (ações e destaques), cinza-carvão #2B2D2A (títulos em fundos claros), bege #F7E1D3 (fundos de secções alternadas), branco.
- Layout: largura máxima de conteúdo 1200-1280px, bastante espaço em branco, botões sempre em pill (border-radius total).
- Ícones: estilo linear/outline. Usa a biblioteca Lucide via CDN (script https://unpkg.com/lucide@latest, ícones com o atributo data-lucide e a chamada lucide.createIcons()).
- Fotografia: usa imagens placeholder do Unsplash (escritórios, tecnologia, servidores, equipas de trabalho) — evita imagens de stock genéricas tipo "aperto de mão". Estas imagens serão substituídas mais tarde por fotografia real da empresa.
- Animações: discretas — fade ao fazer scroll, hover suave nos cartões, transições suaves. Nada exagerado ou "futurista".

NAVBAR (fixa/sticky, presente em todas as páginas):
- Como é HTML puro sem sistema de componentes, cria o bloco de código da Navbar de forma idêntica e reutiliza-o (copiar/colar) em todas as páginas.
- Esquerda: logótipo. Por agora usa um placeholder: quadrado 32x32px, cantos arredondados 8px, fundo laranja #D95B20, letra "P" branca centrada, peso 500. (Vou substituir por um ficheiro de logo real mais tarde.)
- Centro/direita: links Início (index.html), Serviços (servicos.html), Empresas (empresas.html), Sobre Nós (sobre-nos.html), Contactos (contactos.html).
- Extremo direito: botão "Pedir orçamento" em pill, fundo laranja #D95B20, texto branco.
- Comportamento: na Homepage, a navbar começa transparente sobre a hero escura (logo, links e texto em branco) e passa a ter fundo branco sólido com sombra ligeira ao fazer scroll (texto passa a cinza-carvão #2B2D2A) — usa um pequeno script JS inline para o scroll listener. Nas restantes páginas, sem hero escura, a navbar é sempre sólida (fundo branco, texto cinza-carvão) desde o início.

FOOTER (presente em todas as páginas, também repetido de forma idêntica em cada ficheiro HTML):
- Fundo cinza-carvão #2B2D2A, texto claro.
- Logótipo, links rápidos para as páginas do site, lista dos serviços, morada, telefone, email, ícone do Facebook.

---

HOMEPAGE (index.html) — secções por esta ordem:

### 1. Hero (fundo escuro — especificação exacta)
- Fundo: cor sólida #141210 (preto ligeiramente quente), sem foto de fundo.
- Elementos decorativos em absolute, atrás do conteúdo: 2-3 círculos suaves em laranja #D95B20 com opacidade baixa (8-14%), 1 círculo em bege #F2C9A8 com opacidade muito baixa (6-8%), e um traço de luz diagonal subtil no canto superior direito (uma barra fina e outra mais larga e mais transparente, rodadas a cerca de 38º, em laranja com opacidade baixa). O objetivo é sugerir profundidade sem parecer uma landing page futurista de tecnologia.
- Conteúdo, tudo centrado:
  - Eyebrow (texto pequeno acima do título): "Desde 1998 a apoiar empresas" — Manrope 14px peso 500, cor bege/laranja clara (#E7A874), letter-spacing ligeiramente aumentado.
  - Título: "Soluções informáticas para empresas desde 1998." — Manrope peso 600, 56-64px no desktop (responsivo em mobile), branco, largura máxima ~700px.
  - Subtítulo: "Consultoria, servidores, software de gestão, assistência técnica e segurança de dados para garantir uma infraestrutura informática segura e eficiente." — Manrope 18px peso 400, branco a 70% de opacidade, largura máxima ~500px.
  - Botões lado a lado com 20px de espaço:
    - Primário: "Pedir orçamento →" — fundo #D95B20, texto branco, 16px, pill.
    - Secundário: "Ver serviços →" — sem fundo nem contorno, apenas texto branco a 85%.
  - Prova social, subtil, imediatamente abaixo dos botões: três itens com ícone de check, 14px, opacidade 70%: "Desde 1998", "Laboratório próprio", "Suporte técnico especializado".

### 2. Quem Somos
- Fundo bege #F7E1D3.
- Título: "Mais de duas décadas a apoiar empresas com soluções tecnológicas."
- Texto breve (2-3 frases) sobre a experiência e proximidade da empresa.
- Botão "Conheça a Pedrosas" a ligar para sobre-nos.html.
- Imagem placeholder da loja/equipa ao lado do texto.

### 3. Serviços (grid)
- Título: "Os nossos serviços"
- Subtítulo: "Soluções completas para manter a sua infraestrutura informática segura, eficiente e preparada para crescer."
- Grid com 7 cartões: Consultoria Técnica, Soluções Cliente/Servidor, Software de Gestão, Equipamentos Profissionais, Reparação de Equipamentos, Assistência Técnica, Segurança de Dados.
- Cada cartão tem: imagem no topo, ícone, título, subtítulo curto, e um link "Saber mais →". Hover discreto (leve elevação/sombra).
- Botão "Ver todos os serviços" no final, a ligar para servicos.html.

### 4. Como Trabalhamos
- Título: "Um processo simples e eficiente"
- Timeline horizontal com 5 passos ligados por setas: Contacto → Diagnóstico → Proposta → Implementação → Acompanhamento Técnico.

### 5. Soluções para Empresas
- Fundo bege.
- Título: "O parceiro tecnológico da sua empresa" + texto curto.
- Grid com 8 itens: Contratos de Assistência, Servidores, Cloud, Software de Gestão, Backups, Monitorização, Redes, Equipamentos.
- Dois botões: "Solicitar proposta" (pill laranja preenchida) e "Ver soluções para empresas" (pill outline), este último a ligar para empresas.html.

### 6. Porque Escolher a Pedrosas
- Título: "Porque escolher a Pedrosas?"
- 4 cartões: "28 anos de experiência", "Assistência rápida", "Soluções completas", "Acompanhamento personalizado".
- Por baixo, um bloco de reviews/testemunhos de clientes — usa 3 testemunhos placeholder (nome fictício, empresa fictícia, texto curto de 1-2 frases, 5 estrelas), a substituir mais tarde por reviews reais.

### 7. CTA
- Faixa de fundo laranja #D95B20 a toda a largura.
- "Precisa de apoio técnico?" / "Estamos prontos para ajudar."
- Botão branco "Pedir orçamento".

### 8. Contactos (resumo)
- Mapa incorporado (placeholder), morada, telefone, email, horário, e um formulário curto (nome, email, mensagem, botão "Enviar").

### 9. Footer
- Como especificado acima.

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Continue developing this project in the [Lovable editor](https://lovable.dev/projects/8b74be01-ebfa-4dd1-acdf-a94c5c547bab).

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: every change made in Lovable is committed straight to this repository.
- **Full ownership**: this code is yours. Push to `main` on GitHub and your changes sync back into Lovable, ready for your next prompt.

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```

---

## Estrutura do projeto

Site estático — HTML5 + Tailwind CSS, sem framework JavaScript, sem Node/npm. O
resultado final continua a ser 5 ficheiros HTML simples na raiz do projeto;
apenas passaram a ser **gerados** a partir de partials partilhados em vez de
copiados à mão em cada ficheiro.

```
index.html, servicos.html, empresas.html,   Ficheiros finais (gerados por build.ps1,
sobre-nos.html, contactos.html              não editar diretamente)
sitemap.xml, robots.txt, favicon.ico
assets/                                     Imagens da empresa (logo, fotografia) + assets/css/site.css (CSS compilado)
src/
  template.html                             Esqueleto de página com marcadores {{...}}
  input.css                                 Diretivas Tailwind + tema (@theme) + CSS custom (animações, etc.)
  partials/                                 Navbar, footer, botão WhatsApp, scripts e JSON-LD partilhados por todas as páginas
  pages/*.content.html                      Conteúdo `<main>` específico de cada página
build.ps1                                   Script de build (assembla as páginas + compila o CSS)
tools/tailwindcss.exe                       CLI standalone do Tailwind (não commitado — ver abaixo)
```

### Como editar o site

**Não editar diretamente** `index.html`, `servicos.html`, etc. — são gerados e
serão sobrescritos no próximo build. Editar antes:

- conteúdo de uma página → `src/pages/<pagina>.content.html`
- navbar, footer, botão WhatsApp ou dados estruturados (JSON-LD) → `src/partials/`
- cores, tipografia ou animações → `src/input.css`

Depois de editar, correr o build:

```powershell
.\build.ps1
```

Isto regenera os 5 ficheiros HTML e recompila `assets/css/site.css`. Não é
necessário Node, npm nem nenhuma instalação além do binário standalone do
Tailwind CLI em `tools/tailwindcss.exe` (não está no repositório por ser um
binário grande — descarregar de
https://github.com/tailwindlabs/tailwindcss/releases, ficheiro
`tailwindcss-windows-x64.exe`, renomear para `tailwindcss.exe` e colocar em
`tools/`).

### Como executar localmente

Depois do build, basta abrir `index.html` no browser, ou servir a pasta:

```bash
python -m http.server 8000
```
