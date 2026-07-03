-- Relatório completo: alunos aprovados, com média e ranking
WITH medias AS (
	SELECT aluno_id, ROUND(AVG(nota_final), 1) media, COUNT(*) total_disc
	FROM tb_matriculas
	WHERE nota_final IS NOT NULL
	GROUP BY aluno_id
), aprovados AS (
	SELECT * FROM medias
	WHERE media >= 7.0
)
-- Consulta final: JOIN com alunos + ranking
SELECT a.nome, ap.media, ap.total_disc,
	RANK() OVER (ORDER BY ap.media DESC) AS ranking
FROM aprovados ap
JOIN tb_alunos a ON ap.aluno_id = a.id
ORDER BY ranking;


-- Exercício 03
-- 1
WITH estatisticas AS (
	SELECT aluno_id, ROUND(AVG(nota_final), 1) media, COUNT(*) total_disc,
			MAX(nota_final) max_nota, MIN(nota_final) min_nota
	FROM tb_matriculas WHERE nota_final IS NOT NULL GROUP BY aluno_id
)

SELECT a.nome, e.* FROM estatisticas e JOIN tb_alunos a
ON a.id = e.aluno_id WHERE e.media BETWEEN 6.0 AND 8.0;

-- 2
WITH medias_disc AS (
	SELECT curso_id, ROUND(AVG(nota_final), 1) media FROM tb_matriculas
	GROUP BY curso_id
), disc_hard AS (
	SELECT * FROM medias_disc WHERE media < 7
)

SELECT d.nome, h.media FROM disc_hard h JOIN tb_disciplinas d ON h.curso_id = d.id;

-- 3
WITH media_geral AS (
	SELECT AVG(nota_final) media FROM tb_matriculas
)

SELECT 'ACIMA' tipo, a.nome FROM tb_alunos a JOIN tb_matriculas m 
ON a.id = m.aluno_id, media_geral g WHERE m.nota_final > g.media
UNION ALL
SELECT 'ABAIXO' tipo, a.nome FROM tb_alunos a JOIN tb_matriculas m 
ON a.id = m.aluno_id, media_geral g WHERE m.nota_final < g.media;



