# Contrato de API & Especificação Completa — TrilhaJovem MVP (Card #03)

Este documento centraliza todas as especificações de endpoints REST, payloads JSON e regras contratuais de comunicação para a integração entre o Front-end (React.js) e o Back-end (Java + Spring Boot) do MVP.

---

## 1. Módulo: Talentos & Perfil

### `GET /api/talentos/{id}`
Retorna os dados cadastrais e o consolidado de competências de um talento específico.

* **Response (200 OK):**
```json
{
  "id": 1,
  "codigoAnonimo": "TALENTO-#042",
  "municipio": "Canoas - RS",
  "nivelXp": 350,
  "competencias": [
    { "id": 1, "nome": "Eficiência Energética", "categoria": "VERDE", "proficiencia": 88 },
    { "id": 2, "nome": "Análise de Dados", "categoria": "TECNICA", "proficiencia": 82 },
    { "id": 3, "nome": "Resolução de Problemas", "categoria": "SOCIOEMOCIONAL", "proficiencia": 90 }
  ]
}
```

---

## 2. Módulo: Arena de Desafios Práticos

### `GET /api/desafios`
Lista todos os micro-desafios disponíveis divididos por trilha e categoria.

* **Response (200 OK):**
```json
[
  {
    "id": 101,
    "titulo": "Auditoria Básica de Consumo Solar",
    "categoria": "VERDE",
    "nivelDificuldade": 2,
    "xpRecompensa": 25,
    "statusSubmissao": "PENDENTE"
  }
]
```

### `POST /api/submissoes`
Submete a resolução de um desafio prático pelo talento para validação.

* **Request Body:**
```json
{
  "talentoId": 1,
  "desafioId": 101,
  "urlEntrega": "https://github.com/talento/desafio-solar"
}
```

* **Response (201 Created):**
```json
{
  "submissaoId": 504,
  "status": "PENDENTE",
  "dataSubmissao": "2026-11-30T16:00:00Z",
  "mensagem": "Submissão enviada com sucesso para validação."
}
```

---

## 3. Módulo: Vagas e Blind Recruitment

### `GET /api/vagas/{vagaId}/candidatos`
Retorna o ranking de talentos para uma vaga utilizando o algoritmo de Skill Match e anonimização.

* **Response (200 OK):**
```json
{
  "vagaId": 10,
  "tituloCargo": "Técnico em Eficiência Energética & Solar",
  "totalCandidatos": 18,
  "equidadeTerritorial": "72% Canoas / Esteio",
  "ranking": [
    {
      "posicao": 1,
      "codigoAnonimo": "TALENTO-#042",
      "municipio": "Canoas - RS",
      "percentualMatch": 91.5,
      "statusBadge": "Alta Aderência",
      "dadosPessoaisLiberados": false
    }
  ]
}
```

### `POST /api/recrutamento/solicitar-entrevista`
Solicita a revelação dos dados de contato de um talento anônimo pelo recrutador.

* **Request Body:**
```json
{
  "vagaId": 10,
  "talentoCodigo": "TALENTO-#042",
  "recrutadorEmpresa": "Petrobras / Parceira"
}
```

* **Response (200 OK):**
```json
{
  "sucesso": true,
  "nomeCompleto": "Andrey Gomes Goulart",
  "email": "andrey@email.com",
  "municipio": "Porto Alegre / Canoas - RS",
  "mensagem": "Dados de contato liberados com sucesso para agendamento."
}
```