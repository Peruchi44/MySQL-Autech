-- tabela pai para criar relacionamento (1:n)
create table cursos(
	id_curso int auto_increment primary key,
    nome varchar(100) not null, 
    carga_horaria int not null
);

-- tabela filha (lado n) e pai (lado 1)
create table alunos(
	id_aluno int auto_increment primary key,
    nome varchar(150) not null,
    email varchar(100) unique not null,
    id_curso int,
    constraint fk_aluno_curso foreign key (id_curso) references cursos (id_curso)
);

-- ela vai obedecer o relacionamento de (n:n)	
create table disciplinas(
	id_disciplina int auto_increment primary key,
    nome varchar(100) not null,
    creditos int not null
);

-- relacionamento (1:1) - alunos - carteirinha
create table carteirinhas(
	id_carteirinha int auto_increment primary key,
    codigo_barras varchar(20) unique not null,
    data_validade date not null,
    id_aluno int unique not null,
    constraint fk_carteirinha_aluno foreign key (id_aluno) references alunos (id_aluno)
);

-- tablea associativa entre alunos e disciplinas (n:n)
create table matriculas (
	id_aluno int,
    id_disciplina int,
    semestre varchar(10),
    nota decimal(4,2),
    constraint fk_mat_aluno foreign key (id_aluno) references alunos (id_aluno),
    constraint fk_mat_disciplina foreign key (id_disciplina) references disciplinas (id_disciplina),
    constraint pk_matricula primary key (id_aluno, id_disciplina, semestre) 
);
