# Regras de Negócio — TrilhaJovem

Documento de referência para alinhar o modelo de dados (Mariana), a API Java/Spring Boot (Ronaldo) e as telas em React (Andrey).

---

## 1. Competências e Escala de Proficiência

Cada competência pertence a uma das três categorias do sistema:
* `TECNICA`: lógica, análise de dados, ferramentas digitais e TI verde.
* `VERDE`: sustentabilidade, eficiência energética, economia circular, auditoria ESG e gestão hídrica.
* `SOCIOEMOCIONAL`: comunicação, trabalho em equipe e resolução de problemas.

### Escala de Medição
* **Pontuação no banco:** número inteiro de `0` a `100` (`nivel_proficiencia` na tabela `talento_competencia`).
* **Faixas exibidas na interface:**
  * `0 a 24`: Iniciante
  * `25 a 49`: Básico
  * `50 a 74`: Intermediário
  * `75 a 100`: Avançado

---

## 2. Pontuação por Desafios Práticos

O participante evolui suas competências ao concluir micro-desafios práticos (`desafio_pratico`), cada um vinculado a uma `competencia_id` principal e a uma pontuação (`xp_recompensa`):
* **Nível 1 (Introdutório):** `+15` pontos
* **Nível 2 (Aplicado):** `+25` pontos
* **Nível 3 (Estudo de Caso):** `+35` pontos

### Regra de Aprovação (`submissao_desafio`)
* Status possíveis: `PENDENTE`, `APROVADO` e `REVISAO_SOLICITADA`.
* Ao alterar o status para `APROVADO`, o back-end atualiza o nível do talento somando a recompensa, respeitando o teto de 100 pontos:
  $$\text{Novo Nível} = \min(100, \text{Nível Atual} + \text{xp\_recompensa})$$
* Um mesmo desafio aprovado não pode pontuar mais de uma vez para o mesmo participante.

---

## 3. Cálculo do Skill Match

Cada vaga (`vaga_parceira`) exige de 3 a 6 competências na tabela `vaga_requisito`, definidas por um `nivel_minimo` (ex.: `60`) e um `peso` (inteiro de `1` a `5`).

### Fórmula de Aderência (%)
1. Para cada requisito $i$ da vaga, calcula-se o atendimento proporcional (limitado a $1.0$):
   $$A_i = \min\left(1.0, \frac{\text{nivel\_proficiencia\_talento}_i}{\text{nivel\_minimo\_vaga}_i}\right)$$
2. A aderência final é a média ponderada em percentual:
   $$\text{SkillMatch (\%)} = \left( \frac{\sum_{i=1}^{n} (A_i \times \text{peso}_i)}{\sum_{i=1}^{n} \text{peso}_i} \right) \times 100$$

### Classificação na Tela
* **`>= 80%`**: Alta aderência (pronto para entrevista)
* **`50% a 79%`**: Em evolução (exibe as trilhas que faltam para chegar a 80%)
* **`< 50%`**: Trilha recomendada (sugere os desafios iniciais da área)

---

## 4. Triagem às Cegas (Blind Recruitment)

Para evitar filtro por endereço ou perfil demográfico na etapa inicial, o endpoint de ranking (`GET /api/vagas/{id}/ranking`) oculta dados pessoais via DTO.

* **Campos ocultos na triagem:** `nome_completo`, `foto_url`, `genero`, `data_nascimento`, `logradouro`, `numero` e `cep`.
* **Campos exibidos ao recrutador:** código anônimo (ex.: `TALENTO-#042`), município/região (ex.: `Canoas - RS` ou `Esteio - RS`), percentual de Skill Match, pontuações por competência e lista de desafios concluídos.

Os dados completos de contato só são liberados após o recrutador registrar o pedido formal de entrevista.

---

## 5. Indicadores do Painel de Impacto

Métricas consolidadas exibidas nos dashboards:
1. **Jovens Capacitados:** total de talentos com pelo menos um desafio aprovado.
2. **Horas de Capacitação:** soma da carga horária das trilhas concluídas.
3. **Equidade Territorial:** percentual de candidatos no Top 3 das vagas oriundos de bairros prioritários de Canoas e Esteio.
4. **Vagas e Massa Salarial:** soma da remuneração anual estimada das vagas preenchidas ou em fase de entrevista.
