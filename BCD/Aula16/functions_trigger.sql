-- Active: 1794484718469@@127.0.0.1@3306@smartcoffee_procedures_bruno
-- Function: Armazena uma rotina criada dentro do MYSQL que recebe parametros, executa uma logica e devolve um valor com RETURN
-- Exemplos de utilização:
-- - Calculo de frete (valor do frete)
-- - Escola (classificar medias com aprovado e reprovado)
-- - Financeiro (calcular juros - valor corrigido)
-- - Estoque (situação estoque - opções de checagem)


-- Ex0: estrutura básica Modelo
CREATE FUNCTION nome_funcao (parametro TIPO)
RETURNS TIPO_DE_RETORNO
DETERMINISTIC
BEGIN
    -- Processamento
    RETURN valor;
END $$
DELIMITER;

-- OBS: 
    -- RETURNS: Informa qual tipo será devolvido.
    -- RETURN: Informa o resultado devolvido.

-- Ex1: Total de Item

DELIMITER $$

CREATE FUNCTION calcular_total_item
(p_preco DECIMAL(10,2), p_quantidade INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$

DELIMITER;

SELECT nome, preco, calcular_total_item(preco, 3) AS total_3_Unidades
FROM produto;

-- Ex2: Com decisão - Base em fidelidade

DELIMITER $$

CREATE FUNCTION classificar_fidelidade
(p_pontos INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_pontos >= 500 THEN
        RETURN 'OURO';
    ELSEIF p_pontos >= 200 THEN
        RETURN 'PRATA';
    ELSE
        RETURN 'BRONZE';
    END IF;
END $$

DELIMITER;

SELECT nome, pontos_fidelidade, classificar_fidelidade(pontos_fidelidade) AS nivel
FROM cliente;

-- Ex3: Exemplo com variavel local

DELIMITER $$

CREATE FUNCTION calcular_desconto
(
    p_valor DECIMAL(10,2),
    p_pontos INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_percentual DECIMAL(5,2);
    IF p_pontos >= 500 THEN
        SET v_percentual = 0.10;
    ELSEIF p_pontos >= 200 THEN
        SET v_percentual = 0.05;
    ELSE
        SET v_percentual = 0;
    END IF;
    RETURN p_valor * v_percentual;
END $$



DELIMITER;

-- OBS: DETERMINISTIC?
-- Uma funcao marcada como DETERMINISTIC declara que, para os mesmos valores de entrada, o resultado sera o mesmo.

-- Comparacoes entre FUNCTION x PROCEDURE x VIEW
-- VIEW: SELECT ... FROM view - consulta reutilizavel - vw_pedidos_abertos 
-- PROCEDURE: CALL ... - processo com varias etapas - registrar_pedido
-- FUNCTION: dentro da expressão / SELECT - cálculo ou classifição - calcular_desconto

-- ATIVIDADE AMPLIADA - AULAS 14 E 15

-- 1. Function calcular_total_item

DELIMITER $$

CREATE FUNCTION calcular_total_produtos
(
    p_preco DECIMAL(10,2), 
    p_quantidade INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$

DELIMITER;

-- 2. Function classificar_fidelidade

DELIMITER $$

CREATE FUNCTION classificar_fidelidade_cliente
(p_pontos INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_pontos >= 200 THEN
        RETURN 'DIAMOND';
    ELSEIF p_pontos >= 100 THEN
        RETURN 'GOLD';
    ELSE
        RETURN 'IRON';
    END IF;
END $$

DELIMITER;

-- 3. Function calcular_desconto

DELIMITER $$

CREATE FUNCTION calcular_desconto_produto
(
    p_valor DECIMAL(10,2),
    p_pontos INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_percentual DECIMAL(5,2);
    IF p_pontos >= 200 THEN
        RETURN p_valor * 0.85;
    ELSEIF p_pontos >= 100 THEN
        RETURN p_valor * 0.90;
    ELSE
        RETURN p_valor * 1;
    END IF;
END $$

DELIMITER;

-- 4. Function situacao_estoque

DELIMITER $$

CREATE FUNCTION situacao_estoque
(
    e_quantidade INT
)
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
    IF e_quantidade >= 20 THEN
        RETURN 'ESTOQUE BOM';
    ELSEIF e_quantidade >= 10 THEN
        RETURN 'ESTOQUE EM ATENÇÃO';
    ELSE
        RETURN 'ESTOQUE BAIXO';
    END IF;
END $$

DELIMITER;

-- 5. Testar todas em SELECT

-- 1-

SELECT nome, preco, calcular_total_produtos(preco, 5) AS total_Unidades
FROM produto;

-- 2-

SELECT nome, pontos_fidelidade, classificar_fidelidade_cliente(pontos_fidelidade) AS nivel
FROM cliente;

-- 3-

SELECT id_produto, nome, calcular_desconto_produto(preco, 150)
FROM produto;

-- 4-

SELECT e.id_produto, p.nome AS produto, e.quantidade AS quantidade, situacao_estoque(e.quantidade) AS status_estoque
FROM estoque as e
INNER JOIN produto as p
ON e.id_produto = p.id_produto
ORDER BY e.id_produto;


-- Triggers

-- Trigger é uma rotina associada a uma tabela que é executada automaticamente quando ocorre um insert, update ou delete

-- Aplicações no dia a dia
-- - Auditoria: Registrar preço antigo e novo sempre que um produto muda
-- - Segurança: Registrar exclusões importantes
-- - Estoque: Impedir quantidade negativa
-- - Hospital: Registrar alterações em dados críticos
-- - Financeiro: Criar histórico de mudança de status de pagamento

-- Ex1: Auditoria de preço

CREATE TABLE auditoria_preco (
    id_auditoria INT AUTO_INCREMENT,
    id_produto INT NOT NULL,
    preco_anterior DECIMAL(10,2),
    preco_novo DECIMAL(10,2),
    alterado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_auditoria PRIMARY KEY (id_auditoria),
    CONSTRAINT fk_produto_auditoria FOREIGN KEY (id_produto) REFERENCES produto (id_produto)
);

DELIMITER $$

CREATE TRIGGER trg_produto_preco_update
AFTER UPDATE ON produto
FOR EACH ROW
BEGIN
    IF OLD.preco <> NEW.preco THEN
        INSERT INTO auditoria_preco (id_produto, preco_anterior, preco_novo)
        VALUES (NEW.id_produto, OLD.preco, NEW.preco);
    END IF;
END $$

DELIMITER;

SELECT id_produto, nome, preco
FROM produto
WHERE id_produto = 1;

SELECT id_produto, nome, preco
FROM produto
WHERE id_produto = 2;

UPDATE produto
SET preco = 10.00
WHERE id_produto = 1;

UPDATE produto
SET preco = 15.00
WHERE id_produto = 2

SELECT * FROM auditoria_preco
ORDER BY id_auditoria DESC;


-- OBS: BOA PRATICA - SEMPRE MOSTRE O ESTADO ANTES (BEFORE), EXECUTE A
-- MUDANÇA E DEPOIS CONSULTE O ESTADO DEPOIS (AFTER)
-- BEFORE antes de gravar validar estoque negativo
-- AFTER depois de gravar registrar histórico/auditoria
-- INSERT (OLD não) (NEW sim)
-- UPDATE (OLD sim) (NEW sim)
-- DELETE (OLD sim) (NEW nao)

-- Ex2: Validação automática com signal

DELIMITER $$
CREATE TRIGGER trg_estoque_before_update
BEFORE INSERT ON produto
FOR EACH ROW
BEGIN
    IF NEW.preco < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'PREÇO NÃO PODE FICAR NEGATIVO';
    END IF;
END $$

DELIMITER;

INSERT INTO produto (id_categoria, nome, preco, ativo) VALUES (1, 'Café Americano', -2.00, TRUE);

-- Ex4: Exclusão de registro - AFTER DELETE

CREATE TABLE log_exclusão_produto(
    id_log INT AUTO_INCREMENT,
    id_produto INT NOT NULL,
    nome_produto VARCHAR(120),
    excluido_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_log PRIMARY KEY (id_log)
);

DELIMITER $$

CREATE TRIGGER trg_produto_after_delete
AFTER DELETE ON produto
FOR EACH ROW
BEGIN
    INSERT INTO log_exclusão_produto (id_produto, nome_produto)VALUES (OLD.id_produto, OLD.nome);
END $$

DELIMITER;

SELECT * FROM produto;

DELETE FROM produto
WHERE id_produto = 6;

SELECT * FROM log_exclusão_produto;

-- 6. Criar auditoria_preco

CREATE TABLE auditoria_preco_produto (
    id_auditoria INT AUTO_INCREMENT,
    id_produto INT NOT NULL,
    preco_anterior DECIMAL(10,2),
    preco_novo DECIMAL(10,2),
    alterado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_auditoria_produto PRIMARY KEY (id_auditoria),
    CONSTRAINT fk_produto_auditoria_produto FOREIGN KEY (id_produto) REFERENCES produto (id_produto)
);


-- 7. Trigger AFTER UPDATE de preço

DELIMITER $$
CREATE TRIGGER trg_preco_before_update
BEFORE INSERT ON produto
FOR EACH ROW
BEGIN
    IF NEW.preco < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'PREÇO NÃO PODE FICAR NEGATIVO';
    END IF;
END $$

DELIMITER;

-- 8. Trigger BEFORE UPDATE impedindo estoque negativo

DELIMITER $$
CREATE TRIGGER trg_estoque_before_update_produto
BEFORE INSERT ON estoque
FOR EACH ROW
BEGIN
    IF NEW.quantidade < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ESTOQUE NÃO PODE FICAR NEGATIVO';
    END IF;
END $$

DELIMITER;

-- 9. Criar log_exclusao_produto

CREATE TABLE log_exclusão_produto2(
    id_log INT AUTO_INCREMENT,
    id_produto INT NOT NULL,
    nome_produto VARCHAR(120),
    excluido_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_log PRIMARY KEY (id_log)
);

-- 10. Trigger AFTER DELETE

DELIMITER $$

CREATE TRIGGER trg_produto_after_delete2
AFTER DELETE ON produto
FOR EACH ROW
BEGIN
    INSERT INTO log_exclusão_produto2 (id_produto, nome_produto) VALUES (OLD.id_produto, OLD.nome);
END $$

DELIMITER;

-- 11. Demonstrar operação bloqueada

INSERT INTO produto (id_categoria, nome, preco, ativo) VALUES (1, 'Café Americano', -2.00, TRUE);

INSERT INTO estoque (id_produto, quantidade) VALUES (1, -67);

-- 12. Demonstrar histórico gerado automaticamente

SELECT * FROM produto;

DELETE FROM produto
WHERE id_produto = 3;

SELECT * FROM log_exclusão_produto2;


-- 13. SHOW TRIGGERS

SHOW TRIGGERS;

-- 14. SHOW CREATE TRIGGER

SHOW CREATE TRIGGER NOME_TRIGGER;
