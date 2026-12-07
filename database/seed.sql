INSERT INTO trilhas (id, titulo, categoria, descricao) VALUES
(1, 'Tecnologia para um Futuro Sustentável', 'TECNICA', 'Desenvolvimento e análise de dados focados em impacto verde.'),
(2, 'Eficiência Energética & Solar', 'VERDE', 'Auditoria e boas práticas de conservação de energia e energias renováveis.'),
(3, 'Comunicação e Resolução de Problemas', 'SOCIOEMOCIONAL', 'Competências comportamentais essenciais para o mercado.');

INSERT INTO desafios (id, trilha_id, titulo, nivel_dificuldade, xp_recompensa, descricao) VALUES
(101, 2, 'Auditoria Básica de Consumo Solar', 2, 25, 'Analise o consumo de um prédio comercial e proponha melhorias solares.'),
(102, 1, 'Mapeie o impacto ambiental', 2, 35, 'Proponha ações sustentáveis para um comércio local e crie indicadores.'),
(103, 1, 'Crie um painel de indicadores ESG', 3, 50, 'Dê vida aos dados utilizando Python/Pandas ou planilhas.');

INSERT INTO talentos (id, codigo_anonimo, nome_completo, email, municipio, nivel_xp) VALUES
(1, 'TALENTO-#042', 'Andrey Gomes Goulart', 'andrey@email.com', 'Canoas - RS', 350),
(2, 'TALENTO-#087', 'Mariana Machado', 'mariana@email.com', 'Canoas - RS', 290),
(3, 'TALENTO-#115', 'Ronaldo Silva', 'ronaldo@email.com', 'Esteio - RS', 410);

INSERT INTO talento_competencias (talento_id, nome_competencia, categoria, proficiencia) VALUES
(1, 'Eficiência Energética', 'VERDE', 88),
(1, 'Análise de Dados', 'TECNICA', 82),
(1, 'Resolução de Problemas', 'SOCIOEMOCIONAL', 90),
(2, 'Organização', 'SOCIOEMOCIONAL', 95),
(2, 'Comunicação', 'SOCIOEMOCIONAL', 96),
(3, 'Automação', 'TECNICA', 89),
(3, 'Energia Solar', 'VERDE', 84);

INSERT INTO recrutadores (id, nome_empresa, responsavel, email) VALUES
(1, 'Nexo Tecnologia & Sustentabilidade', 'Carla Souza', 'carla@nexo.com'),
(2, 'Raiz Circular', 'Marcos Vinicius', 'marcos@raizcircular.com');

INSERT INTO vagas (id, recrutador_id, titulo_cargo, municipio, modalidade, status) VALUES
(10, 1, 'Técnico em Eficiência Energética & Solar', 'Canoas - RS', 'Híbrido', 'ATIVA'),
(11, 2, 'Assistente de Dados & Sustentabilidade', 'Esteio - RS', 'Presencial', 'ATIVA');

INSERT INTO submissoes_desafios (talento_id, desafio_id, url_entrega, status) VALUES
(1, 101, 'https://github.com/talento/desafio-solar', 'APROVADO'),
(2, 102, 'https://github.com/talento/impacto-local', 'APROVADO');

INSERT INTO solicitacoes_entrevista (vaga_id, talento_codigo, recrutador_id, status) VALUES
(10, 'TALENTO-#042', 1, 'AGENDADA');