## 🚗Projeto de Modelagem de Banco de Dados: Catálogo de Colecionáveis Hot Wheels"
Curso de Ciência da Computação — Universidade Cruzeiro do Sul
Disciplina: Modelagem de Banco de Dados

## Aluno - Vinícius Campacci

## Descrição do Projeto
Este repositório contém o projeto SQL completo desenvolvido para a disciplina de Modelagem de Banco de Dados (ADS - Cruzeiro do Sul Virtual). O objetivo foi modelar, implementar e manipular um banco de dados relacional funcional (em 3ª Forma Normal - 3FN) para gerenciar o Catálogo e Aquisição de Miniaturas Hot Wheels por um grupo de colecionadores.

O projeto foi dividido em quatro etapas principais:
* **Modelo Conceitual:** Definição do minimundo e dos conceitos de dados.
* **Modelo Entidade-Relacionamento (DER):** Criação do diagrama DER, identificando entidades, atributos e cardinalidades.
* **Modelo Lógico:** Conversão do DER em um esquema de tabelas normalizado (3FN).
* **Implementação (SQL):** Criação dos scripts SQL (DDL e DML) para construir e testar o banco de dados.

---

## 1. Documentação do Projeto (Atividades 1, 2 e 3)

Todo o processo de concepção do projeto, desde a análise de requisitos (Minimundo) até o Modelo Conceitual (DER) e o Modelo Lógico (3FN), está documentado nos PDFs desta pasta, conforme a metodologia da disciplina.

* 📄 **Atividade 1: Projeto Conceitual (`Minimundo`)**
* 📄 **Atividade 2: Modelo Conceitual (`DER`)**
* 📄 **Atividade 3: Projeto Lógico (`Formas Normais`)**

---

## 2. Estrutura do Banco de Dados

O modelo lógico final consiste em 7 tabelas principais, todas normalizadas até a 3FN:

* **`COLECIONADOR`**: Cadastra os usuários do sistema.
* **`FABRICANTE`**: Detalha a marca responsável pela produção (Ex: Mattel).
* **`CATEGORIA`**: Classifica o item por tipo e raridade (Ex: Super T-Hunt).
* **`MINIATURA`**: A entidade central da coleção.
* **`COMPRA`**: Registra a transação de aquisição do item.
* **`PACOTE`**: Registra conjuntos de miniaturas (Ex: 5-Packs, Série Premium).
* **`PACOTE_MINIATURA`**: Resolve o relacionamento entre Miniatura e Pacote.

---

## 3. Conteúdo do Repositório

Este repositório contém os scripts SQL e a documentação completa do projeto:

* **`/documentacao`**: Pasta contendo os PDFs das Atividades 1, 2 e 3.
* **`README.md`**: Este arquivo, com a documentação do projeto.
* **`schema.sql`**: (DDL) Script que **cria** a estrutura do banco (`hotwheels_db`) e todas as tabelas (PK e FK).
* **`insert.sql`**: (DML) Script que **popula** o banco de dados com dados coerentes de colecionadores, miniaturas e transações.
* **`consultas.sql`**: (DQL) Contém 5 consultas `SELECT` complexas, utilizando `JOIN`, `GROUP BY`, e `AVG()`para a analise de dados.
* **`manipulacao.sql`**: (DML) Contém os comandos `UPDATE` e `DELETE` para demonstrar a manipulação e a integridade referencial.

---

## 4. Como Executar (MySQL Workbench)

O projeto foi desenvolvido e testado utilizando **MySQL Workbench.**

🚨 Ordem de Execução: É crucial que os scripts sejam executados na ordem correta para que as Chaves Estrangeiras (FKs) funcionem.

1.  `schema.sql`: Cria o banco `hotwheels_db` (com `DROP` e `CREATE`) e todas as tabelas vazias.
2.  `insert.sql`: Popula as tabelas
3.  `consultas.sql`: Executa as 5 consultas de leitura.
4.  `manipulacao.sql`: Testa as regras de atualização e exclusão (contém a linha `SET SQL_SAFE_UPDATES_ = 0;`)

---

## 5. Prova de Execução (Prints do Workbench)

Esta seção deve ser preenchida com os links dos prints do seu próprio ambiente MySQL Workbench, comprovando a execução bem-sucedida de cada script.

---

### 5.1. Criação e Inserção (Action Output): 

*Print mostrando o log de criação das tabelas e a inserção de dados.*

<img width="1100" height="800" alt="imagem log de execução" src="https://github.com/user-attachments/assets/4f6c7fc9-6b61-472a-a028-533500af8f55" />

---

### 5.2. Resultados das Consultas (Result Grid):

*Prints mostrando os resultados (Result Grid) das consultas de análise de dados (especialmente as consultas com `JOIN` e `GROUP BY`).*

<img width="1100" height="389" alt="Imagem Resultados 1" src="https://github.com/user-attachments/assets/fb84faa2-8ee3-4df6-883e-65a753b9a020" />

---

<img width="1100" height="389" alt="Imagem Resultados 2" src="https://github.com/user-attachments/assets/8ab95755-28c6-480c-964a-d54bc16baccd" />

---

<img width="1100" height="389" alt="Imagem Resultados 3" src="https://github.com/user-attachments/assets/88361b0d-16a9-4a25-9978-cfd4e699113e" />

---

<img width="1100" height="389" alt="Imagem Resultados 4" src="https://github.com/user-attachments/assets/d07af88a-4aa5-40f1-85f1-67470b66333a" />

---

<img width="1100" height="389" alt="Imagem Resultados 5" src="https://github.com/user-attachments/assets/435c3f50-cae3-4fee-90ef-b2b84332d075" />

---

### 5.3. Execução da Manipulação (Action Output):

*Print mostrando o log de execução dos comandos `UPDATE` e `DELETE`.*

<img width="1100" height="900" alt="Imagem Log execução" src="https://github.com/user-attachments/assets/09761f4c-2ed6-4853-9413-76ee11352584" />

---
