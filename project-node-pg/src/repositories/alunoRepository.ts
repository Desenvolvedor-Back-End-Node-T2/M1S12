import { pool } from "../config/db";
import { Aluno } from "../types/aluno";

export async function criarAluno(
  nome: string,
  email: string,
  curso: string,
): Promise<Aluno | null> {
  const sql = `
    INSERT INTO alunos (nome, email, curso)
    VALUES ($1, $2, $3)
    RETURNING *`;

  const result = await pool.query<Aluno>(sql, [nome, email, curso]);

  return result.rows[0] ?? null;
}

async function atualizarAluno(
  id: number,
  curso: string,
): Promise<Aluno | null> {
  const sql = `
    UPDATE alunos
    SET curso = $1
    WHERE id = $2
    RETURNING *`;
  const r = await pool.query<Aluno>(sql, [curso, id]);
  return r.rows[0] ?? null;
}

async function deletarAluno(
  id: number
): Promise<boolean> {
  const sql =
    `DELETE FROM alunos
     WHERE id = $1`;
  const r = await pool.query(
    sql, [id]
  );
  return (r.rowCount ?? 0) > 0;
}
