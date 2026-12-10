-- tabela pai (lado 1) para paciente
create table tutor (
    id_tutor int auto_increment primary key,
    nome varchar(150) not null,
    cpf varchar(14) unique not null,
    email varchar(100) unique not null,
    telefone varchar(20) not null
);

-- tabela pai (lado 1) para consulta
create table veterinario (
    id_veterinario int auto_increment primary key,
    nome varchar(150) not null,
    crmv varchar(20) unique not null,
    especialidade varchar(100) not null,
    telefone varchar(20) not null
);

-- tabela filha de tutor (1:n) e pai de consulta e vacina
create table paciente (
    id_paciente int auto_increment primary key,
    nome varchar(100) not null,
    especie varchar(50) not null,
    raca varchar(50),
    sexo char(1),
    data_nascimento date,
    peso decimal(5,2),
    id_tutor int not null,
    constraint fk_paciente_tutor foreign key (id_tutor) references tutor (id_tutor)
);

-- tabela filha de paciente (1:n)
create table vacina (
    id_vacina int auto_increment primary key,
    nome_vacina varchar(100) not null,
    data_aplicacao date not null,
    data_reforco date,
    fabricante varchar(100),
    id_paciente int not null,
    constraint fk_vacina_paciente foreign key (id_paciente) references paciente (id_paciente)
);

-- tabela filha de veterinario (1:n) e paciente (1:n)
create table consulta (
    id_consulta int auto_increment primary key,
    data_horario datetime not null,
    motivo varchar(255) not null,
    estado varchar(30) not null,
    id_veterinario int not null,
    id_paciente int not null,
    constraint fk_consulta_veterinario foreign key (id_veterinario) references veterinario (id_veterinario),
    constraint fk_consulta_paciente foreign key (id_paciente) references paciente (id_paciente)
);

-- relacionamento (1:1) com consulta (id_consulta com unique) e pai de exame (1:n)
create table prontuario (
    id_prontuario int auto_increment primary key,
    sintomas text,
    diagnostico text,
    procedimentos text,
    orientacoes text,
    id_consulta int unique not null,
    constraint fk_prontuario_consulta foreign key (id_consulta) references consulta (id_consulta)
);

-- tabela filha de prontuario (1:n)
create table exame (
    id_exame int auto_increment primary key,
    tipo_exame varchar(100) not null,
    data_solicitacao date not null,
    resultado text,
    url_laudo varchar(255),
    id_prontuario int not null,
    constraint fk_exame_prontuario foreign key (id_prontuario) references prontuario (id_prontuario)
);