CREATE TABLE usuario (
	id_usuario INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(45),
	email_principal VARCHAR(90),
	data_cadastro DATETIME
    );

CREATE TABLE credencial(
	id_credencial INT PRIMARY KEY AUTO_INCREMENT,
	id_usuario INT,
	CONSTRAINT fkUsuario_Credencial
		FOREIGN KEY (id_usuario)
			REFERENCES usuario (id_usuario),
	username VARCHAR(45),
    senha_hash VARCHAR(45),
    ultimo_login DATETIME
);

CREATE TABLE sessao (
	id_sessao VARCHAR(45) PRIMARY KEY,
	id_usuario INT,
    CONSTRAINT fkUsuario_Sessao
		FOREIGN KEY (id_usuario)
			REFERENCES usuario (id_usuario),
    inicio_sessao DATETIME,
    expira_em DATETIME,
    ip_acesso VARCHAR(45)
);

CREATE TABLE papel (
	id_papel INT PRIMARY KEY AUTO_INCREMENT,
    nome_papel VARCHAR(45),
    descricao TEXT
);

CREATE TABLE usuario_papel (
	id_usuario INT,
    CONSTRAINT fkUsuarioPapel_Usuario
		FOREIGN KEY (id_usuario)
			REFERENCES usuario (id_usuario),
    id_papel INT,
	CONSTRAINT fkUsuarioPapel_Papel
		FOREIGN KEY (id_papel)
			REFERENCES papel (id_papel),
	atribuido_em DATETIME,
    CONSTRAINT pkUsuarioPapel
    
		PRIMARY KEY (id_usuario, id_papel, atribuido_em)
);

INSERT INTO usuario (nome, email_principal, data_cadastro) VALUES 
	('Robertão', 'roberto@gmail.com', '2025-12-11');
    
INSERT INTO credencial (id_usuario, username, senha_hash, ultimo_login) VALUES
	(2, 'robertogamesgames', '32345#', '2025-11-12');
    
INSERT INTO sessao (id_sessao, id_usuario, inicio_sessao, expira_em, ip_acesso) VALUES
	('robertao.jr', 2, '2025-10-12 12:00:00', '2025-12-18 12:00:00', '192.168.0.1');

INSERT INTO papel (nome_papel, descricao) VALUES
	('Executivo', 'DAORA2');
    
INSERT usuario_papel (id_usuario, id_papel, atribuido_em) VALUES
	(2, 2, '2025-12-11'); 

SELECT u.nome AS 'Nome do Usuário',
	COUNT(s.id_sessao) AS 'ID da Sessão',
	ROUND(AVG(s.expira_em - s.inicio_sessao)) AS 'Tempo médio de Sessão'
    FROM usuario u
		JOIN sessao s
			ON u.id_usuario = s.id_usuario
	GROUP BY u.nome;
	
-- PDF

CREATE DATABASE venda;

USE venda;

CREATE TABLE produto (
	id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    descricao VARCHAR(45),
    preco DECIMAL(10,2)
);

CREATE TABLE cliente (
	id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    fk_indicacao INT,
    FOREIGN KEY (fk_indicacao)
		REFERENCES cliente(id_cliente),
	nome VARCHAR(45),
    email VARCHAR(45),
    endereco VARCHAR(45)
);

CREATE TABLE venda (
	id_venda INT AUTO_INCREMENT,
	fk_cliente INT,
    FOREIGN KEY (fk_cliente)
		REFERENCES cliente (id_cliente),
	fk_produto INT,
	FOREIGN KEY (fk_produto)
		REFERENCES produto (id_produto),
    desconto DECIMAL(10,2),
    dtVenda DATETIME,
	PRIMARY KEY (id_venda, fk_cliente, fk_produto)
);

INSERT INTO produto (nome, descricao, preco) VALUES 
	('Cookie', 'Cookie de Chocolate', 175.00),
	('Xícara', 'Xícara do Mao Tse Tung', 20.00),
	('Mesa', 'Mesa de Madeira', 35.00),
	('Cadeira', 'Cadeira de Madeira', 50.00);
    
INSERT INTO cliente (fk_indicacao, nome, email, endereco) VALUES
	(1, 'Lucas', 'lucas@email.com', 'Rua Roberto'),
	(2, 'Lucass', 'lucass@email.com', 'Rua Yuji'),
	(2, 'Lucases', 'lucases@email.com', 'Rua Yudi'),
	(3, 'Lucassos', 'lucassos@email.com', 'Rua Matheus');
    
INSERT INTO venda (fk_cliente, fk_produto, desconto, dtVenda) VALUES
	(1, 1, 30.0, '2025-10-14'),
	(2, 2, 50.0, '2025-09-13'),
	(2, 2, 10.0, '2025-08-12'),
	(3, 3, 2.5, '2025-07-11');
    
-- Exibindo dados separadamente

SELECT * FROM produto;

SELECT * FROM cliente;

SELECT * FROM venda;

SELECT * FROM cliente
	JOIN venda
		ON fk_cliente = id_cliente;
        
SELECT * FROM cliente
	JOIN venda
		ON fk_cliente = id_cliente
	WHERE cliente.nome = 'Lucas';
    
SELECT c.nome AS 'Nome do Cliente',
	i.fk_indicacao AS 'FK de Indicação'
    FROM cliente c
		JOIN cliente i
			ON c.id_cliente = i.fk_indicacao;
            
SELECT c.nome AS 'Nome do Cliente',
	i.fk_indicacao AS 'FK de Indicação'
    FROM cliente c
		JOIN cliente i
			ON c.id_cliente = i.fk_indicacao
	WHERE i.fk_indicacao = 'Lucas';
    
SELECT c.nome AS 'Nome do Cliente',
	i.fk_indicacao AS 'FK de Indicacação',
    fk_produto AS 'FK de Produto',
	
    FROM cliente c
		JOIN cliente i
			ON c.id_cliente = i.fk_indicacao
		JOIN 