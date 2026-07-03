SELECT a.nome, a.email, 
	(SELECT COUNT(*) FROM tb_matriculas m
		WHERE m.aluno_id = a.id) total_matriculas
	FROM tb_alunos a;

SELECT nome, preco FROM tb_disciplinas
	WHERE preco > (
		SELECT AVG(preco) FROM tb_disciplinas
	);

SELECT cidade, COUNT(*) total FROM tb_alunos
GROUP BY cidade;


SELECT a.nome, resumo.media
FROM tb_alunos a
JOIN (
	SELECT aluno_id, ROUND(AVG(nota_final), 1) media
	FROM tb_matriculas
	WHERE nota_final IS NOT NULL
	GROUP BY aluno_id
) resumo ON a.id = resumo.aluno_id
WHERE resumo.media >= 7.0;


-- Exercícios 01
-- 1
SELECT a.nome, m.nota_final FROM tb_matriculas m
JOIN tb_alunos a ON m.aluno_id = a.id
WHERE m.nota_final > (
		SELECT AVG(nota_final) FROM tb_matriculas
	);

-- 2
SELECT d.nome, (
		SELECT COUNT(*) FROM tb_matriculas m WHERE m.curso_id = d.id) AS alunos
FROM tb_disciplinas d;

-- 3
SELECT nome from tb_alunos WHERE id IN ( --1º camada
			SELECT DISTINCT aluno_id FROM tb_matriculas WHERE curso_id IN ( --2º camada
				SELECT id FROM tb_disciplinas WHERE preco > 250	-- 3º camada
		)
	)

-- 4
SELECT nome FROM tb_alunos WHERE id NOT IN (
	SELECT aluno_id FROM tb_matriculas m JOIN tb_disciplinas d ON m.curso_id = d.id
	WHERE d.nome ILIKE 'Banco de Dados%'
)

-- 5
SELECT * FROM (SELECT cidade, COUNT(*) qtd FROM tb_alunos GROUP BY cidade) subq WHERE qtd > 2

/* ----------------------------------------------------------------------------------------------------------------------  */

SELECT a.nome FROM tb_alunos a 
WHERE EXISTS (
	SELECT 1 FROM tb_matriculas m 
	WHERE m.aluno_id = a.id
)

SELECT a.nome FROM tb_alunos a 
WHERE NOT EXISTS (
	SELECT 1 FROM tb_matriculas m 
	WHERE m.aluno_id = a.id
)

-- Exercícios 02
-- 1
SELECT d.nome FROM tb_disciplinas d
WHERE EXISTS (
	SELECT 1 FROM tb_matriculas m WHERE m.curso_id = d.id
)

-- 2
SELECT d.nome FROM tb_disciplinas d
WHERE NOT EXISTS (
	SELECT 1 FROM tb_matriculas m WHERE m.curso_id = d.id
)

-- 3
SELECT d.nome FROM tb_disciplinas d 
WHERE EXISTS (
	SELECT 1 FROM tb_matriculas m
	WHERE m.curso_id = d.id AND m.nota_final >= 9.0
)

-- 4
SELECT a.nome, m.nota_final FROM tb_matriculas m JOIN tb_alunos a ON a.id = m.aluno_id
WHERE m.nota_final > (
		SELECT AVG(m2.nota_final) FROM tb_matriculas m2 WHERE m2.aluno_id = m.aluno_id
	)


