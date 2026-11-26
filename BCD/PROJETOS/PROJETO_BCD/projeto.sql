-- criando banco de dados
CREATE DATABASE IF NOT EXISTS Devsenterprises_Manutenção_Industrial;
DROP DATABASE Devsenterprises_Manutenção_Industrial;

-- criando tabelas

-- tabela setor
CREATE TABLE if NOT EXISTS setor(
    id_setor INT AUTO_INCREMENT,
    taxa_rendimento INT,
    mural_aviso VARCHAR (120),
    funcao_setor VARCHAR(120),
    turno VARCHAR(20) DEFAULT 'DIURNO' CHECK (turno in ('NOTURNO', 'INTEGRAL', 'DIURNO')),
    capacidade_setor INT NOT NULL,

    CONSTRAINT pk_setor PRIMARY KEY (id_setor)
);

CREATE TABLE if NOT EXISTS fornecedor(
    id_fornecedor INT AUTO_INCREMENT,
    cidade_fornecedor VARCHAR(30),
    email_fornecedor VARCHAR(120),
    cpf_fornecedor VARCHAR(14) NOT NULL UNIQUE,
    nome_fornecedor VARCHAR(60) NOT NULL,
    cnpj VARCHAR(14) NOT NULL UNIQUE,

    CONSTRAINT pk_fornecedor PRIMARY KEY (id_fornecedor)
);

-- tabela maquina
CREATE TABLE if NOT EXISTS maquina(
    id_maquina INT AUTO_INCREMENT,
    nome_maquina VARCHAR(60) NOT NULL,
    numero_maquina INT UNIQUE NOT NULL,
    ultima_manutencao DATE,
    status_maquina VARCHAR(20) DEFAULT 'OPERANDO' CHECK(status_maquina in('OPERANDO', 'EM MANUTENCAO', 'PARADA')),
    horas_uso INT,

    id_setor INT NOT NULL,
    id_fornecedor INT NOT NULL,

    CONSTRAINT pk_maquina PRIMARY KEY (id_maquina),
    CONSTRAINT fk_setor_maquina FOREIGN KEY (id_setor) REFERENCES setor (id_setor),
    CONSTRAINT fk_fornecedor_maquina FOREIGN KEY (id_fornecedor) REFERENCES fornecedor (id_fornecedor),
    CONSTRAINT uq_numero_maquina UNIQUE (numero_maquina)
);

CREATE TABLE if NOT EXISTS tecnico(
    id_tecnico INT AUTO_INCREMENT,
    nome_tecnico VARCHAR(60) NOT NULL,
    telefone_tecnico VARCHAR(20) NOT NULL,
    funcao_tecnico VARCHAR(50) NOT NULL,
    email_tecnico VARCHAR(120) UNIQUE,
    cpf_tecnico VARCHAR(14) UNIQUE NOT NULL,

    id_setor INT NOT NULL,

    CONSTRAINT pk_tecnico PRIMARY KEY (id_tecnico),
    CONSTRAINT fk_setor_tecnico FOREIGN KEY (id_setor) REFERENCES setor (id_setor),
    CONSTRAINT uq_email_tecnico UNIQUE (email_tecnico),
    CONSTRAINT uq_cpf_tecnico UNIQUE (cpf_tecnico)
);

CREATE TABLE if NOT EXISTS requisitante(
    id_requisitante INT AUTO_INCREMENT,
    nome_requisitante VARCHAR(60) NOT NULL,
    email_requisitante VARCHAR(100) UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    funcao_requisitante VARCHAR(50) NOT NULL,

    id_setor INT NOT NULL,

    CONSTRAINT pk_requisitante PRIMARY KEY (id_requisitante),
    CONSTRAINT fk_setor_requisitante FOREIGN KEY (id_setor) REFERENCES setor (id_setor),
    CONSTRAINT uq_email_requisitante UNIQUE (email_requisitante),
    CONSTRAINT uq_cpf_requisitante UNIQUE (cpf)
);

CREATE TABLE if NOT EXISTS servico(
    id_servico INT AUTO_INCREMENT,
    status_servico VARCHAR(30) DEFAULT 'ABERTO' CHECK(status_servico in ('ABERTO', 'FECHADO', 'ATRASADO')),
    prioridade_servico VARCHAR(30) DEFAULT 'BAIXA' CHECK(prioridade_servico in ('BAIXA', 'MEDIA', 'ALTA')),
    possui_risco BOOLEAN DEFAULT TRUE,
    descricao_serivco VARCHAR(100) NOT NULL,
    data_servico DATETIME DEFAULT CURRENT_TIMESTAMP,

    id_setor INT NOT NULL,
    id_requisitante INT NOT NULL,
    id_tecnico INT NOT NULL,
    id_maquina INT NOT NULL,

    CONSTRAINT pk_servico PRIMARY KEY (id_servico),
    CONSTRAINT fk_setor_servico FOREIGN KEY (id_setor) REFERENCES setor (id_setor),
    CONSTRAINT fk_requisitante_servico FOREIGN KEY (id_requisitante) REFERENCES requisitante (id_requisitante),
    CONSTRAINT fk_tecnico_servico FOREIGN KEY (id_tecnico) REFERENCES tecnico (id_tecnico),
    CONSTRAINT fk_maquina_servico FOREIGN KEY (id_maquina) REFERENCES maquina (id_maquina)
);

