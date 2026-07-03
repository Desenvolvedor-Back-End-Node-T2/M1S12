import { pool } from "./config/db";
import { criarAluno } from "./repositories/alunoRepository";

async function main() {
  try {
   const aluno =  await criarAluno("João", "joao@example.com", "Engenharia");
   console.log("Aluno criado:", aluno);
  } catch (err: any) {
    if (err.code === "23505") {
      console.error("E-mail já cadastrado");
    } else {
      console.error("Erro inesperado:", err.message);
    }
  }finally{
    await pool.end();
  }
}

main();
