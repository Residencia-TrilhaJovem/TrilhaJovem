SELECT 
    t.codigo_anonimo,
    t.municipio,
    ROUND(AVG(tc.proficiencia), 2) AS percentual_match,
    CASE 
        WHEN AVG(tc.proficiencia) >= 85 THEN 'Alta Aderência'
        WHEN AVG(tc.proficiencia) >= 70 THEN 'Boa Aderência'
        ELSE 'Em Desenvolvimento'
    END AS status_badge,
    false AS dados_pessoais_liberados
FROM talentos t
JOIN talento_competencias tc ON t.id = tc.talento_id
GROUP BY t.id, t.codigo_anonimo, t.municipio
ORDER BY percentual_match DESC;

SELECT 
    COUNT(*) AS total_talentos,
    SUM(CASE WHEN municipio ILIKE '%Canoas%' OR municipio ILIKE '%Esteio%' THEN 1 ELSE 0 END) AS talentos_canoas_esteio,
    ROUND(
        (SUM(CASE WHEN municipio ILIKE '%Canoas%' OR municipio ILIKE '%Esteio%' THEN 1 ELSE 0 END)::NUMERIC / COUNT(*)) * 100, 
        2
    ) AS equidade_territorial_percentual
FROM talentos;

SELECT 
    categoria,
    nome_competencia,
    ROUND(AVG(proficiencia), 2) AS proficiencia_media_regional,
    COUNT(talento_id) AS total_talentos_avaliados
FROM talento_competencias
GROUP BY categoria, nome_competencia
ORDER BY proficiencia_media_regional ASC;

SELECT 
    t.codigo_anonimo,
    t.municipio,
    t.nivel_xp,
    COUNT(s.id) AS desafios_aprovados
FROM talentos t
LEFT JOIN submissoes_desafios s ON t.id = s.talento_id AND s.status = 'APROVADO'
GROUP BY t.id, t.codigo_anonimo, t.municipio, t.nivel_xp
ORDER BY t.nivel_xp DESC;