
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
    cnpj VARCHAR(50) NOT NULL UNIQUE,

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

INSERT INTO setor (taxa_rendimento, mural_aviso, funcao_setor, turno, capacidade_setor) VALUES
(80, 'Aviso de segurança', 'Manutenção', 'DIURNO', 10),
(90, 'Aviso de qualidade', 'Produção', 'NOTURNO', 15),
(85, 'Aviso de limpeza', 'Logística', 'INTEGRAL', 12),
(75, 'Aviso de segurança', 'Manutenção', 'DIURNO', 8),
(95, 'Aviso de qualidade', 'Produção', 'NOTURNO', 20),
(70, 'Aviso de limpeza', 'Logística', 'INTEGRAL', 10),
(88, 'Aviso de segurança', 'Manutenção', 'DIURNO', 12),
(92, 'Aviso de qualidade', 'Produção', 'NOTURNO', 18),
(78, 'Aviso de limpeza', 'Logística', 'INTEGRAL', 14),
(85, 'Aviso de segurança', 'Manutenção', 'DIURNO', 9);

INSERT INTO fornecedor (cidade_fornecedor, email_fornecedor, cpf_fornecedor, nome_fornecedor, cnpj) VALUES
('São Paulo', 'davi@fornecedor.com', '123.456.789-00', 'Davi', '12.345.678'),
('Rio de Janeiro', 'maria@fornecedor.com', '987.654.321-00', 'Maria', '98.765.432'),
('Belo Horizonte', 'joao@fornecedor.com', '456.789.123-00', 'João', '45.678.912'),
('Curitiba', 'ana@fornecedor.com', '321.654.987-00', 'Ana', '32.165.498'),
('Porto Alegre', 'carlos@fornecedor.com', '654.321.987-00', 'Carlos', '65.432.198'),
('Fortaleza', 'lucia@fornecedor.com', '789.123.456-00', 'Lucia', '78.912.345'),
('Recife', 'sofia@fornecedor.com', '159.753.258-00', 'Sofia', '15.975.325'),
('Salvador', 'pedro@fornecedor.com', '357.951.852-00', 'Pedro', '35.795.185'),
('Brasília', 'mariana@fornecedor.com', '246.810.369-00', 'Mariana', '24.681.036'),
('Manaus', 'lucas@fornecedor.com', '369.258.147-00', 'Lucas', '36.925.814');


INSERT INTO maquina (nome_maquina, numero_maquina, ultima_manutencao, status_maquina, horas_uso, id_setor, id_fornecedor) VALUES
('Máquina A', 1001, '2024-01-15', 'OPERANDO', 1200, 1, 1),
('Máquina B', 1002, '2024-02-20', 'EM MANUTENCAO', 800, 2, 2),
('Máquina C', 1003, '2024-03-10', 'PARADA', 1500, 3, 3),
('Máquina D', 1004, '2024-04-05', 'OPERANDO', 600, 4, 4),
('Máquina E', 1005, '2024-05-12', 'EM MANUTENCAO', 900, 5, 5),
('Máquina F', 1006, '2024-06-18', 'PARADA', 1100, 6, 6),
('Máquina G', 1007, '2024-07-22', 'OPERANDO', 700, 7, 7),
('Máquina H', 1008, '2024-08-30', 'EM MANUTENCAO', 1300, 8, 8),
('Máquina I', 1009, '2024-09-14', 'PARADA', 1400, 9, 9),
('Máquina J', 1010, '2024-10-25', 'OPERANDO', 500, 10, 10);

INSERT INTO tecnico (nome_tecnico, telefone_tecnico, funcao_tecnico, email_tecnico, cpf_tecnico, id_setor) VALUES
('Carlos Silva', '11987654321', 'Técnico de Manutenção', 'carlos@tecnico.com', '123.456.789-00', 1),
('Ana Souza', '21987654321', 'Técnica de Produção', 'ana@tecnico.com', '987.654.321-00', 2),
('João Pereira', '31987654321', 'Técnico de Logística', 'joao@tecnico.com', '456.789.123-00', 3),
('Mariana Costa', '41987654321', 'Técnica de Manutenção', 'mariana@tecnico.com', '321.654.987-00', 4),
('Lucas Oliveira', '51987654321', 'Técnico de Produção', 'lucas@tecnico.com', '654.321.987-00', 5),
('Fernanda Lima', '61987654321', 'Técnica de Logística', 'fernanda@tecnico.com', '789.123.456-00', 6),
('Rafael Santos', '71987654321', 'Técnico de Manutenção', 'rafael@tecnico.com', '159.753.258-00', 7),
('Juliana Almeida', '81987654321', 'Técnica de Produção', 'juliana@tecnico.com', '357.951.852-00', 8),
('Bruno Rodrigues', '91987654321', 'Técnico de Logística', 'bruno@tecnico.com', '246.810.369-00', 9),
('Patrícia Fernandes', '101987654321', 'Técnica de Manutenção', 'patricia@tecnico.com', '258.147.369-00', 10);

INSERT INTO requisitante (nome_requisitante, email_requisitante, telefone, cpf, funcao_requisitante, id_setor) VALUES
('Davi Martins', 'davi@requisitante.com', '11987654321', '123.456.789-00', 'Requisitante', 1),
('Maria Oliveira', 'maria@requisitante.com', '21987654321', '987.654.321-00', 'Requisitante', 2),
('Joao Ferreira', 'joao@requisitante.com', '31987654321', '456.789.123-00', 'Requisitante', 3),
('Ana Costa', 'ana@requisitante.com', '41987654321', '321.654.987-00', 'Requisitante', 4),
('Carlos Lima', 'carlos@requisitante.com', '51987654321', '654.321.987-00', 'Requisitante', 5),
('Lucia Santos', 'lucia@requisitante.com', '61987654321', '789.123.456-00', 'Requisitante', 6),
('Sofia Almeida', 'sofia@requisitante.com', '71987654321', '159.753.258-00', 'Requisitante', 7),
('Pedro Rodrigues', 'pedro@requisitante.com', '81987654321', '246.810.369-00', 'Requisitante', 8),
('Mariana Fernandes', 'mariana@requisitante.com', '91987654321', '258.147.369-00', 'Requisitante', 9),
('Lucas Martins', 'lucas@requisitante.com', '101987654321', '369.258.147-00', 'Requisitante', 10);

INSERT INTO servico (status_servico, prioridade_servico, possui_risco, descricao_serivco, data_servico, id_setor, id_requisitante, id_tecnico, id_maquina) VALUES
('ABERTO', 'BAIXA', TRUE, 'Manutenção preventiva da máquina A', '2024-01-15 10:00:00', 1, 1, 1, 1),
('FECHADO', 'MEDIA', FALSE, 'Reparo da máquina B', '2024-02-20 14:30:00', 2, 2, 2, 2),
('ATRASADO', 'ALTA', TRUE, 'Substituição de peças da máquina C', '2024-03-10 09:15:00', 3, 3, 3, 3),
('ABERTO', 'BAIXA', FALSE, 'Inspeção da máquina D', '2024-04-05 11:45:00', 4, 4, 4, 4),
('FECHADO', 'MEDIA', TRUE, 'Manutenção corretiva da máquina E', '2024-05-12 13:20:00', 5, 5, 5, 5),
('ATRASADO', 'ALTA', FALSE, 'Ajuste de calibragem da máquina F', '2024-06-18 15:10:00', 6, 6, 6, 6),
('ABERTO', 'BAIXA', TRUE, 'Limpeza e lubrificação da máquina G', '2024-07-22 08:50:00', 7, 7, 7, 7),
('FECHADO', 'MEDIA', FALSE, 'Revisão geral da máquina H', '2024-08-30 12:40:00', 8, 8, 8, 8),
('ATRASADO', 'ALTA', TRUE, 'Substituição de componentes da máquina I', '2024-09-14 14:55:00', 9, 9, 9, 9),
('ABERTO', 'BAIXA', FALSE, 'Teste de desempenho da máquina J', '2024-10-25 16:30:00', 10, 10, 10, 10);
