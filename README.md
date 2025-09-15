# Atividade Prática – SQL com Oracle APEX

**Tema:** Funções de linha única, manipulação de nulos, conversões e junções  
**Base de dados:** Sistema bancário (tabelas `agencia`, `cliente`, `conta`, `emprestimo`)  
**Ferramenta:** Oracle APEX – SQL Workshop  

---

## 📂 Estrutura do projeto
- `atividade.sql` → script único contendo:
  - Criação das tabelas
  - Inserção de dados de teste
  - Todas as queries da atividade (partes 1, 2 e 3)

---

## ▶️ Como executar no Oracle APEX
1. Acesse o **Oracle APEX**.
2. No menu lateral vá em: **SQL Workshop → SQL Commands**.
3. Cole o conteúdo do arquivo `atividade.sql` e clique em **Run Script**.
   - Alternativamente: **SQL Workshop → SQL Scripts → Upload** do `.sql` → Execute.
4. O script cria as tabelas, insere alguns dados de teste e em seguida já disponibiliza as queries.

---

## 📌 Observações
- As tabelas são criadas do zero (`CREATE TABLE`).  
- Os inserts trazem **dados fictícios** para Niterói, Resende, Rio etc., incluindo alguns `NULL` em saldo/cidade para testar as funções `NVL` e `CASE`.  
- As consultas seguem exatamente os **18 exercícios** propostos.  

---

👨‍💻 Desenvolvido para a disciplina 5SBD.
