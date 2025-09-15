CREATE TABLE agencia (
  id_agencia NUMBER PRIMARY KEY,
  nome_agencia VARCHAR2(100),
  cidade VARCHAR2(100),
  endereco VARCHAR2(200)
);

CREATE TABLE cliente (
  id_cliente NUMBER PRIMARY KEY,
  nome VARCHAR2(100),
  cidade VARCHAR2(100)
);

CREATE TABLE conta (
  numero_conta NUMBER PRIMARY KEY,
  id_cliente NUMBER,
  id_agencia NUMBER,
  saldo NUMBER(14,2),
  data_abertura DATE,
  CONSTRAINT fk_conta_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  CONSTRAINT fk_conta_agencia FOREIGN KEY (id_agencia) REFERENCES agencia(id_agencia)
);

CREATE TABLE emprestimo (
  id_emprestimo NUMBER PRIMARY KEY,
  id_cliente NUMBER,
  numero_conta NUMBER,
  valor NUMBER(14,2),
  data_contratacao DATE,
  CONSTRAINT fk_empre_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  CONSTRAINT fk_empre_conta FOREIGN KEY (numero_conta) REFERENCES conta(numero_conta)
);

-- ============================================
-- INSERÇÃO DE DADOS DE TESTE
-- ============================================
INSERT INTO agencia VALUES (1,'Agência Centro','Niterói','Rua A, 100');
INSERT INTO agencia VALUES (2,'Agência Sul','Resende','Av. B, 200');
INSERT INTO agencia VALUES (3,'Agência Norte','São Gonçalo','Rua C, 50');
INSERT INTO agencia VALUES (4,'Agência Oeste','Belford Roxo','Praça D, 10');

INSERT INTO cliente VALUES (1,'Ana Silva','Niterói');
INSERT INTO cliente VALUES (2,'Bruno Souza','Resende');
INSERT INTO cliente VALUES (3,'Carlos Pereira',NULL);
INSERT INTO cliente VALUES (4,'Dona Maria','Rio de Janeiro');
INSERT INTO cliente VALUES (5,'Eduardo Lima','Niterói');

INSERT INTO conta VALUES (1001,1,1,2350.75,TO_DATE('2024-01-10','YYYY-MM-DD'));
INSERT INTO conta VALUES (1002,2,2,NULL,TO_DATE('2023-06-01','YYYY-MM-DD'));
INSERT INTO conta VALUES (1003,3,3,999.99,TO_DATE('2022-11-20','YYYY-MM-DD'));
INSERT INTO conta VALUES (1004,4,1,15000.00,TO_DATE('2021-03-05','YYYY-MM-DD'));
INSERT INTO conta VALUES (1005,5,1,50.25,TO_DATE('2024-12-01','YYYY-MM-DD'));

INSERT INTO emprestimo VALUES (1,1,1001,5000.00,TO_DATE('2024-02-15','YYYY-MM-DD'));
INSERT INTO emprestimo VALUES (2,2,1002,15000.00,TO_DATE('2023-07-10','YYYY-MM-DD'));

COMMIT;

------------------------------------------------------------
-- PARTE 1 – FUNÇÕES DE CARACTERES, NÚMEROS E DATAS
------------------------------------------------------------

-- 1. Nomes em maiúsculas
SELECT UPPER(nome) AS nome_maiusculo FROM cliente;

-- 2. Apenas a primeira letra maiúscula
SELECT INITCAP(nome) AS nome_formatado FROM cliente;

-- 3. Três primeiras letras
SELECT SUBSTR(nome,1,3) AS iniciais FROM cliente;

-- 4. Número de caracteres
SELECT nome, LENGTH(nome) AS qtd_caracteres FROM cliente;

-- 5. Saldo arredondado
SELECT numero_conta, ROUND(NVL(saldo,0)) AS saldo_arredondado FROM conta;

-- 6. Saldo truncado
SELECT numero_conta, TRUNC(NVL(saldo,0)) AS saldo_truncado FROM conta;

-- 7. Resto da divisão por 1000
SELECT numero_conta, MOD(TRUNC(NVL(saldo,0)),1000) AS resto FROM conta;

-- 8. Data atual
SELECT SYSDATE AS data_atual FROM dual;

-- 9. Data atual + 30 dias
SELECT SYSDATE + 30 AS data_vencimento_simulada FROM dual;

-- 10. Dias desde abertura
SELECT numero_conta, TRUNC(SYSDATE - data_abertura) AS dias_abertura FROM conta;

------------------------------------------------------------
-- PARTE 2 – CONVERSÃO E NULOS
------------------------------------------------------------

-- 11. Saldo formatado como moeda
SELECT numero_conta, TO_CHAR(NVL(saldo,0),'L999G999G990D00') AS saldo_formatado FROM conta;

-- 12. Data em dd/mm/yyyy
SELECT numero_conta, TO_CHAR(data_abertura,'DD/MM/YYYY') AS data_abertura_formatada FROM conta;

-- 13. Saldo nulo substituído por 0
SELECT numero_conta, NVL(saldo,0) AS saldo_sem_nulo FROM conta;

-- 14. Cidade nula substituída por 'Sem cidade'
SELECT nome, NVL(cidade,'Sem cidade') AS cidade_corrigida FROM cliente;

-- 15. Classificação por região
SELECT nome, cidade,
       CASE
         WHEN cidade = 'Niterói' THEN 'Região Metropolitana'
         WHEN cidade = 'Resende' THEN 'Interior'
         ELSE 'Outra Região'
       END AS classificacao
FROM cliente;

------------------------------------------------------------
-- PARTE 3 – JUNÇÕES
------------------------------------------------------------

-- 16. Cliente, conta e saldo
SELECT c.nome, co.numero_conta, co.saldo
FROM cliente c
JOIN conta co ON c.id_cliente = co.id_cliente;

-- 17. Cliente e agência
SELECT c.nome, a.nome_agencia
FROM cliente c
JOIN conta co ON c.id_cliente = co.id_cliente
JOIN agencia a ON co.id_agencia = a.id_agencia;

-- 18. Todas as agências, mesmo sem clientes
SELECT a.nome_agencia, c.nome
FROM agencia a
LEFT JOIN conta co ON a.id_agencia = co.id_agencia
LEFT JOIN cliente c ON co.id_cliente = c.id_cliente;
