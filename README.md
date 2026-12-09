# Modelagem de Banco de Dados Acadêmico (MySQL)

Script SQL para criação da estrutura de um banco de dados relacional voltado para gestão acadêmica, desenvolvido no MySQL Workbench. O projeto demonstra na prática a implementação de relacionamentos **1:1**, **1:N** e **N:N**, chaves primárias compostas e restrições de integridade referencial.

## Estrutura das Tabelas

* **`cursos`**: Armazena os cursos oferecidos (`id_curso`, `nome`, `carga_horaria`).
* **`alunos`**: Cadastro dos estudantes (`id_aluno`, `nome`, `email` único e `id_curso` como chave estrangeira).
* **`disciplinas`**: Registra as matérias disponíveis (`id_disciplina`, `nome`, `creditos`).
* **`carteirinhas`**: Dados da carteirinha estudantil (`id_carteirinha`, `codigo_barras` único, `data_validade` e `id_aluno` com restrição `UNIQUE`).
* **`matriculas`**: Tabela associativa que registra o vínculo entre alunos e disciplinas por período (`id_aluno`, `id_disciplina`, `semestre`, `nota`), utilizando chave primária composta por `(id_aluno, id_disciplina, semestre)`.

## Relacionamentos Implementados

| Relacionamento | Cardinalidade | Implementação |
| :--- | :---: | :--- |
| `cursos` ↔ `alunos` | **1:N** | Um curso pode ter vários alunos; cada aluno referencia um curso via `fk_aluno_curso`. |
| `alunos` ↔ `carteirinhas` | **1:1** | Cada aluno possui uma única carteirinha, garantida pela constraint `UNIQUE` em `id_aluno` (`fk_carteirinha_aluno`). |
| `alunos` ↔ `disciplinas` | **N:N** | Resolvido pela tabela associativa `matriculas` (`fk_mat_aluno` e `fk_mat_disciplina`), permitindo que um aluno curse a mesma disciplina em semestres diferentes. |

## Tecnologias

* **MySQL**
* **MySQL Workbench**

## Como Executar

1. Clone o repositório ou baixe o arquivo `.sql`.
2. Abra o **MySQL Workbench** e conecte-se à sua instância local.
3. Crie e selecione um banco de dados para rodar o script:
   ```sql
   CREATE DATABASE sistema_academico;
   USE sistema_academico;
