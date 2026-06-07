# 🦷 The Clinical Atelier — Landing Page Premium

Uma landing page responsiva e de altíssimo padrão desenvolvida para o **The Clinical Atelier**, uma clínica boutique fictícia especializada em odontologia estética de luxo.

O design foi concebido com uma estética sofisticada que une minimalismo, tons terrosos, detalhes em dourado e efeitos visuais modernos (como *glassmorphic cards* e animações de partículas fluidas ao fundo).

---

## ✨ Características do Projeto

*   **Design Premium & Imersivo**: Paleta de cores refinada baseada em HSL e tons como *Sanctuary Green* e *Sanctuary Gold/Cream*.
*   **Efeito Glassmorphism**: Cartões e menus semitransparentes com desfoque de fundo (*backdrop-blur*) para um visual de alta sofisticação.
*   **Animações Fluídas**: Fundos dinâmicos com partículas (*blobs*) que respondem de forma sutil à movimentação do mouse.
*   **Responsividade Completa**: Otimizado para dispositivos móveis, tablets e telas de alta resolução.
*   **Integração de Ícones**: Uso da biblioteca *Google Material Symbols Outlined*.
*   **Performance Excepcional**: Desenvolvido em HTML5 estruturado e estilizado com Tailwind CSS moderno.

---

## 🛠️ Tecnologias Utilizadas

*   **HTML5**
*   **Tailwind CSS** (via CDN com plugins de formulários e container-queries)
*   **JavaScript** (interações de parallax e animações de blobs)
*   **Google Fonts** (Fontes *Noto Serif* e *Manrope*)
*   **Google Material Symbols**

---

## 🚀 Como Executar o Projeto Localmente

Como se trata de um projeto estático, você não precisa compilar nada para rodar!

### Opção 1: Direto no Navegador
Basta abrir o arquivo [index.html](file:///C:/Users/Gui%20Santtos/.gemini/antigravity/scratch/clinical_atelier/index.html) dando dois cliques ou arrastando-o para dentro de qualquer navegador moderno.

### Opção 2: Servidor Local (Recomendado)
Para uma melhor experiência com rotas e carregamento de fontes, você pode rodar um servidor de desenvolvimento simples.

Se você tem o **Node.js** instalado, execute o comando abaixo no diretório do projeto:
```bash
npx serve .
```
Ou se tiver o **Python**:
```bash
python -m http.server 8000
```
E acesse `http://localhost:3000` (Node) ou `http://localhost:8000` (Python) no seu navegador.

---

## 📦 Como Subir para o GitHub (Passo a Passo)

Siga estas etapas no terminal (dentro da pasta do projeto) para enviar os arquivos para o seu repositório do GitHub:

1. **Inicialize o repositório Git local:**
   ```bash
   git init
   ```

2. **Adicione todos os arquivos ao controle de versão:**
   ```bash
   git add .
   ```

3. **Crie o primeiro commit:**
   ```bash
   git commit -m "feat: setup inicial da landing page do The Clinical Atelier"
   ```

4. **Defina a branch principal como `main`:**
   ```bash
   git branch -M main
   ```

5. **Conecte ao seu repositório remoto no GitHub:**
   *(Substitua `SEU_USUARIO` e `NOME_DO_REPOSITORIO` pelos seus dados)*
   ```bash
   git remote add origin https://github.com/SEU_USUARIO/NOME_DO_REPOSITORIO.git
   ```

6. **Envie o código para o GitHub:**
   ```bash
   git push -u origin main
   ```
