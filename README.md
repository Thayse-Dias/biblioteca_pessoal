## 🛠️ Tecnologias utilizadas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)

![pgAdmin 4](https://img.shields.io/badge/pgAdmin-4-326690?style=for-the-badge&logo=postgresql&logoColor=white)

![SQL](https://img.shields.io/badge/SQL-Database-4479A1?style=for-the-badge)


# Biblioteca Pessoal

## Sobre o projeto

Este projeto consiste na criação e evolução de um banco de dados relacional para catalogar e organizar uma biblioteca pessoal.

O desenvolvimento tem como objetivo aplicar conhecimentos de SQL e modelagem de dados utilizando PostgreSQL, desde a criação das tabelas e relacionamentos até consultas, atualizações e análises das informações armazenadas.

## Tecnologias utilizadas

- PostgreSQL 17
- pgAdmin 4
- SQL

## Estrutura do banco de dados

O banco de dados possui quatro tabelas principais:

- **editoras:** armazena as editoras dos livros.
- **autores:** armazena os autores.
- **livros:** registra os dados bibliográficos dos livros.
- **livro_autores:** estabelece o relacionamento entre livros e autores.

### Relacionamentos

- Uma editora pode estar relacionada a vários livros.
- Um livro pode possuir vários autores.
- Um autor pode estar relacionado a vários livros.

O relacionamento entre livros e autores é implementado por meio da tabela associativa `livro_autores`.

## Estrutura do repositório

```text
biblioteca-pessoal/
├── README.md
├── .gitignore
├── docs/
│   └── Documentacao_Tecnica.docx
└── sql/
    └── biblioteca_pessoal.sql
```

## Evolução do projeto

O banco de dados será aprimorado progressivamente, conforme o avanço dos estudos de SQL.

Entre os próximos passos estão:

- Consultas com filtros e ordenação.
- Funções de texto e tratamento de valores nulos.
- Funções de agregação.
- JOINs e subconsultas.
- CTEs e views.
- Auditoria e atualização dos dados.
- Transações e boas práticas de integridade.

## Objetivo de aprendizagem

Este repositório documenta a evolução prática dos conhecimentos em banco de dados relacionais e SQL, servindo também como material de consulta e portfólio profissional.

---

**Autora:** Thayse Dias