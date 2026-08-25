create database ACADEMIA;

-- TABELA: TREINADOR
-- PK natural: cref
-- =========================================================
CREATE TABLE TREINADOR (
    cref          VARCHAR(20) PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    telefone      VARCHAR(20)
);

-- =========================================================
-- TABELA: CLIENTE
-- PK natural: cpf
-- =========================================================
CREATE TABLE CLIENTE (
    cpf            VARCHAR(14) PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone       VARCHAR(20),
    email          VARCHAR(100),
    data_cadastro  DATE NOT NULL
);

-- =========================================================
-- TABELA: EQUIPAMENTO
-- PK natural: codigo_patrimonio
-- =========================================================
CREATE TABLE EQUIPAMENTO (
    codigo_patrimonio VARCHAR(30) PRIMARY KEY,
    nome              VARCHAR(100) NOT NULL,
    categoria         VARCHAR(50),
    data_aquisicao    DATE,
    status            VARCHAR(20)
);

-- =========================================================
-- TABELA: MEMBRESIA
-- PK natural: nome_plano
-- =========================================================
CREATE TABLE MEMBRESIA (
    nome_plano    VARCHAR(100) PRIMARY KEY,
    duracao_meses INT NOT NULL,
    valor         DECIMAL(10,2) NOT NULL
);

-- =========================================================
-- TABELA: AULA
-- FK: cref_treinador -> TREINADOR(cref)
-- =========================================================
CREATE TABLE AULA (
    id_aula           INT AUTO_INCREMENT PRIMARY KEY,
    cref_treinador    VARCHAR(20) NOT NULL,
    modalidade        VARCHAR(50) NOT NULL,
    dia_semana        VARCHAR(20) NOT NULL,
    hora_inicio       TIME NOT NULL,
    capacidade_maxima INT NOT NULL,
    CONSTRAINT fk_aula_treinador FOREIGN KEY (cref_treinador)
        REFERENCES TREINADOR (cref)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- TABELA: ROTINA
-- FK: cpf_cliente -> CLIENTE(cpf) | cref_treinador -> TREINADOR(cref)
-- =========================================================
CREATE TABLE ROTINA (
    id_rotina      INT AUTO_INCREMENT PRIMARY KEY,
    cpf_cliente    VARCHAR(14) NOT NULL,
    cref_treinador VARCHAR(20) NOT NULL,
    data_criacao   DATE NOT NULL,
    objetivo       VARCHAR(150),
    CONSTRAINT fk_rotina_cliente FOREIGN KEY (cpf_cliente)
        REFERENCES CLIENTE (cpf)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_rotina_treinador FOREIGN KEY (cref_treinador)
        REFERENCES TREINADOR (cref)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- TABELA: EXERCICIO
-- =========================================================
CREATE TABLE EXERCICIO (
    id_exercicio   INT AUTO_INCREMENT PRIMARY KEY,
    nome_exercicio VARCHAR(100) NOT NULL,
    grupo_muscular VARCHAR(50)
);

-- =========================================================
-- TABELA: ROTINA_EXERCICIO (associativa: ROTINA x EXERCICIO)
-- =========================================================
CREATE TABLE ROTINA_EXERCICIO (
    id_rotina    INT NOT NULL,
    id_exercicio INT NOT NULL,
    series       INT NOT NULL,
    repeticoes   INT NOT NULL,
    carga        DECIMAL(6,2),
    PRIMARY KEY (id_rotina, id_exercicio),
    CONSTRAINT fk_rotexerc_rotina FOREIGN KEY (id_rotina)
        REFERENCES ROTINA (id_rotina)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_rotexerc_exercicio FOREIGN KEY (id_exercicio)
        REFERENCES EXERCICIO (id_exercicio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- TABELA: REGISTRO_ACESSO
-- FK: cpf_cliente -> CLIENTE(cpf)
-- =========================================================
CREATE TABLE REGISTRO_ACESSO (
    id_acesso         INT AUTO_INCREMENT PRIMARY KEY,
    cpf_cliente       VARCHAR(14) NOT NULL,
    data_hora_entrada DATETIME NOT NULL,
    data_hora_saida   DATETIME,
    autorizado        BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_acesso_cliente FOREIGN KEY (cpf_cliente)
        REFERENCES CLIENTE (cpf)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =========================================================
-- TABELA: MANUTENCAO
-- FK: codigo_patrimonio_equipamento -> EQUIPAMENTO(codigo_patrimonio)
-- =========================================================
CREATE TABLE MANUTENCAO (
    id_manutencao                INT AUTO_INCREMENT PRIMARY KEY,
    codigo_patrimonio_equipamento VARCHAR(30) NOT NULL,
    data                         DATE NOT NULL,
    tipo                         VARCHAR(50),
    responsavel                  VARCHAR(100),
    status                       VARCHAR(20),
    CONSTRAINT fk_manutencao_equipamento FOREIGN KEY (codigo_patrimonio_equipamento)
        REFERENCES EQUIPAMENTO (codigo_patrimonio)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =========================================================
-- TABELA: MATRICULA
-- FK: cpf_cliente -> CLIENTE(cpf) | nome_plano -> MEMBRESIA(nome_plano)
-- =========================================================
CREATE TABLE MATRICULA (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    cpf_cliente  VARCHAR(14) NOT NULL,
    nome_plano   VARCHAR(100) NOT NULL,
    data_inicio  DATE NOT NULL,
    data_fim     DATE,
    status       VARCHAR(20),
    CONSTRAINT fk_matricula_cliente FOREIGN KEY (cpf_cliente)
        REFERENCES CLIENTE (cpf)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_matricula_plano FOREIGN KEY (nome_plano)
        REFERENCES MEMBRESIA (nome_plano)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- TABELA: PAGAMENTO
-- FK: id_matricula -> MATRICULA(id_matricula)
-- =========================================================
CREATE TABLE PAGAMENTO (
    id_pagamento    INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula    INT NOT NULL,
    data_pagamento  DATE NOT NULL,
    valor_pago      DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(30),
    numero_fatura   VARCHAR(50),
    CONSTRAINT fk_pagamento_matricula FOREIGN KEY (id_matricula)
        REFERENCES MATRICULA (id_matricula)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =========================================================
-- TABELA: AGENDAMENTO
-- FK: cpf_cliente -> CLIENTE(cpf) | id_aula -> AULA(id_aula)
-- =========================================================
CREATE TABLE AGENDAMENTO (
    id_agendamento   INT AUTO_INCREMENT PRIMARY KEY,
    cpf_cliente      VARCHAR(14) NOT NULL,
    id_aula          INT NOT NULL,
    data_agendamento DATE NOT NULL,
    status           VARCHAR(20),
    CONSTRAINT fk_agendamento_cliente FOREIGN KEY (cpf_cliente)
        REFERENCES CLIENTE (cpf)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_agendamento_aula FOREIGN KEY (id_aula)
        REFERENCES AULA (id_aula)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);