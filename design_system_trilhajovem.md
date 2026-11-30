# Design System — TrilhaJovem

Guia visual e catálogo de componentes para o front-end em React.js. O objetivo é manter consistência entre o Painel do Talento, a Arena de Desafios e o Portal do Recrutador.

---

## 1. Paleta de Cores

Tema **Clean Light** com alto contraste para facilitar leitura em dispositivos móveis e desktops, destacando indicadores de sustentabilidade e tecnologia.

### Fundos e Superfícies
* **Fundo Principal (`--bg-main`):** `#F8FAFC` (Slate 50)
* **Cards e Containers (`--bg-surface`):** `#FFFFFF` (Branco puro com borda `#E2E8F0`)
* **Destaque Sutil / Hover (`--bg-subtle`):** `#F1F5F9` (Slate 100)

### Identidade e Ação
* **Primária — Economia Verde (`--color-primary`):** `#10B981` (Emerald 500) | Hover: `#059669`
* **Secundária — Tecnologia & Dados (`--color-secondary`):** `#0284C7` (Sky 600) | Hover: `#0369A1`
* **Texto Principal (`--text-primary`):** `#0F172A` (Slate 900)
* **Texto Secundário (`--text-secondary`):** `#475569` (Slate 600)

### Semântica e Faixas de Skill Match
* **Alta Aderência (`>= 80%`) / Aprovado:** `#16A34A` (texto `#14532D` sobre fundo `#DCFCE7`)
* **Em Evolução (`50% a 79%`) / Pendente:** `#D97706` (texto `#78350F` sobre fundo `#FEF3C7`)
* **Trilha Recomendada (`< 50%`) / Neutro:** `#475569` (texto `#1E293B` sobre fundo `#E2E8F0`)
* **Erro / Revisão Solicitada:** `#DC2626` (texto `#7F1D1D` sobre fundo `#FEE2E2`)

### Cores das Categorias no Gráfico Radar
* `TECNICA`: `#0284C7` (Azul)
* `VERDE`: `#10B981` (Verde Esmeralda)
* `SOCIOEMOCIONAL`: `#8B5CF6` (Violeta)

---

## 2. Tipografia

* **Fonte Principal (Títulos e Interface):** `Inter` (pesos `400`, `500`, `600` e `700`)
* **Fonte Monoespaçada (Códigos Anônimos e Métricas):** `JetBrains Mono` (ex.: `TALENTO-#042`, `89.5%`)

### Hierarquia de Tamanhos
* **Título de Página (`H1`):** `24px` (`1.5rem`), peso `700`
* **Título de Seção (`H2`):** `18px` (`1.125rem`), peso `600`
* **Título de Card (`H3`):** `16px` (`1rem`), peso `600`
* **Corpo de Texto:** `14px` (`0.875rem`), peso `400`
* **Badges e Legendas:** `12px` (`0.75rem`), peso `500`

---

## 3. Espaçamento e Bordas

* **Grid / Espaçamento Base:** múltiplos de `4px` (`8px`, `12px`, `16px`, `24px`, `32px`).
* **Arredondamento (`border-radius`):**
  * Cards e Modais: `12px`
  * Botões e Inputs: `8px`
  * Badges de Status/Match: `9999px` (pílula)

---

## 4. Catálogo de Componentes React (MVP)

Mapeamento dos componentes reutilizáveis que serão implementados no **Card #10**:

| Componente | Responsabilidade | Props Principais |
| :--- | :--- | :--- |
| `Navbar` | Navegação superior e alternância rápida entre visão Talento / Recrutador / Impacto. | `perfilAtivo` |
| `KpiCard` | Exibe os 4 indicadores consolidados na tela inicial e no painel ESG. | `titulo`, `valor`, `subtitulo`, `icone` |
| `SkillRadarChart` | Gráfico radar (`0 a 100`) com as competências do talento agrupadas por categoria. | `competencias` (array de `{ nome, categoria, nivel }`) |
| `VagaMatchCard` | Card de vaga no painel do talento com barra/badge de aderência e trilhas sugeridas. | `vaga`, `percentualMatch`, `trilhasFaltantes` |
| `DesafioCard` | Card de micro-desafio prático indicando dificuldade, XP (`+15/+25/+35`) e status. | `desafio`, `statusSubmissao`, `onAbrirModal` |
| `SubmissaoModal` | Modal para envio do link ou texto de resolução de um desafio prático. | `desafio`, `isOpen`, `onClose`, `onSubmit` |
| `CandidatoBlindCard` | Card anônimo do ranking do recrutador (`TALENTO-#XXX`, município, radar e botão de entrevista). | `candidato`, `onSolicitarEntrevista` |
| `MatchBadge` | Etiqueta colorida que aplica automaticamente a cor da faixa (`>=80%`, `50-79%`, `<50%`). | `percentual` |