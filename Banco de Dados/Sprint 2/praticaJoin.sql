USE adsb;

-- Exercício 1: Tabela Pessoa e Reserva

-- Criar tabelas e inserir dados

CREATE TABLE pessoa (
	idPessoa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    cpf CHAR(11)
);

INSERT INTO pessoa (nome, cpf) VALUES 
	('Lucas', '37459398'),
	('Roberto', '74513221'),
	('Ignácio', '43495410'),
    ('Jorge', '12643624'),
    ('Gabriel', '48243621');
    
CREATE TABLE reserva (
	idReserva INT PRIMARY KEY AUTO_INCREMENT,
    dtReserva DATETIME,
    dtRetirada DATETIME,
    dtDevolucao DATETIME,
    fkPessoa INT UNIQUE,
	CONSTRAINT fkPessoa_Reserva
		FOREIGN KEY (fkPessoa)
			REFERENCES pessoa(idPessoa)
);

INSERT INTO reserva (dtReserva, dtRetirada, dtDevolucao) VALUES
	('2023-01-12', '2023-02-12', '2023-03-12'),
	('2024-05-10', '2024-06-10', '2024-07-10'),
	('2020-10-10', '2020-11-12', '2020-12-12'),
	('2006-12-12', '2006-12-13', '2006-12-14'),
	('2008-10-10', '2008-11-10', '2008-12-10');

-- Adição de FKs

UPDATE reserva SET fkPessoa = CASE
	WHEN idReserva = 1 THEN 1
	WHEN idReserva = 2 THEN 3
	WHEN idReserva = 3 THEN 5
	WHEN idReserva = 4 THEN 2
	WHEN IdReserva = 5 THEN 4
END
WHERE idReserva <= 5;

-- Select com Join (Padrão, com AS, CASE e IFNULL)

SELECT * FROM pessoa
	JOIN reserva
    ON idPessoa = fkPessoa;
    
SELECT p.idPessoa,
	p.nome AS Nome,
    p.cpf AS CPF,
    r.idReserva,
    r.dtReserva AS 'Data de Reserva',
    r.dtRetirada AS 'Data de Retirada',
    r.dtDevolucao AS 'Data de Devolução',
    r.fkPessoa
	FROM pessoa AS p
		JOIN reserva AS r
        ON idPessoa = fkPessoa;
        
SELECT * FROM pessoa
		JOIN reserva
		ON idPessoa = fkPessoa;
        
SELECT p.nome,
	CASE
		WHEN p.nome = 'Lucas' THEN 'Luquinhas'
		WHEN p.nome = 'Ignácio' THEN 'Ignis'
    END AS teste_dos_bons,
    r.dtReserva,
    CASE
		WHEN r.dtReserva = '2024-05-10' THEN '2024-06-10'
    END AS teste_dos_bons2
    FROM pessoa AS p
		JOIN reserva AS r
		ON idPessoa = fkPessoa;
    
INSERT INTO pessoa (nome, cpf) VALUES
			(NULL, NULL);
        
SELECT IFNULL(nome, 'Sem nome') AS 'Nome',
	IFNULL(cpf, 'CPF Cancelado') AS 'CPF'
    FROM pessoa;
    
-- Exercício 2: Tabelas Pessoa1 e Pessoa2

CREATE TABLE pessoa1 (
	idPessoa1 INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    dtNascimento DATE
);

INSERT INTO pessoa1	(nome, dtNascimento) VALUES
	('Gabriel', '1986-10-12'),
	('Roberto', '1964-05-10'),
	('Laranjo', '1999-10-10'),
	('Perdigão', '2004-12-20'),
	('Sadia', '1700-05-02');
    
CREATE TABLE pessoa2 (
	idPessoa2 INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    dtNascimento DATE,
    fkPessoa1 INT,
		CONSTRAINT fkPessoa1_Pessoa2
			FOREIGN KEY (fkPessoa1)
				REFERENCES pessoa1(idPessoa1)
);

INSERT INTO pessoa2 (nome, dtNascimento, fkPessoa1) VALUES
	('Roberta', '2008-12-12', 1),
	('Ricardo', '2006-12-12', 3),
	('Ronaldo', '2010-10-08', 4),
	('Robson', '2009-10-10', 2),
	('Rafael', '1430-12-12', 5);
    
-- Select com Join (Padrão, com AS, CASE e IFNULL)

SELECT * FROM pessoa1
	JOIN pessoa2
	ON idPessoa1 = fkPessoa1;
    
SELECT p1.idPessoa1,
	p1.nome AS 'Nome',
    p1.dtNascimento AS 'Data de Nascimento',
    p2.idPessoa2,
    p2.nome AS 'Nome',
    p2.dtNascimento AS 'Data de Nascimento',
    p2.fkPessoa1
    FROM pessoa1 AS p1
		JOIN pessoa2 AS p2
        ON idPessoa1 = fkPessoa1;
        
SELECT p1.nome,
	CASE
		WHEN p1.nome = 'Laranjo' THEN 'Laranjinha'
		WHEN p1.nome = 'Roberto' THEN 'Robertinho'
		END AS nome_daora,
    p2.nome,
    CASE
		WHEN p2.nome = 'Ricardo' THEN 'Ricardão'
        END AS nome_daora2
FROM pessoa1 AS p1
	JOIN pessoa2 AS p2
	ON idPessoa1 = fkPessoa1;

SELECT IFNULL(nome, 'Sem nome') AS 'Nome',
	IFNULL(dtNascimento, 'Ainda não existe') AS 'Data de Nascimento'
    FROM pessoa1;
    
-- Exercício 3: Carteira Nacional de Habilitação

-- Criando tabelas Categoria_B e Categoria_A

CREATE TABLE categoria_B (
	idCategoriaB INT PRIMARY KEY AUTO_INCREMENT,
    veiculo VARCHAR(45)
);

INSERT INTO categoria_B (veiculo) VALUES
	('Automóvel'),
	('Picape'),
	('Furgão'),
	('Caminhonete'),
	('SUV');

CREATE TABLE categoria_A (
	idCategoriaA INT PRIMARY KEY AUTO_INCREMENT,
    veiculo VARCHAR(45),
    acc TINYINT,
    fkCategoriaB INT,
    CONSTRAINT fkCategoriaA_CategoriaB
		FOREIGN KEY (fkCategoriaB)
			REFERENCES categoria_B (idCategoriaB)
);

INSERT INTO categoria_A (veiculo, fkCategoriaB) VALUES
	('Bicicleta', 3),
	('Ciclomotores', 4),
	('Motoneta', 5),
	('Motocicleta', 2),
	('Triciclo', 1);
    
CREATE TABLE categoria_B (
	idCategoriaB INT PRIMARY KEY AUTO_INCREMENT,
    veiculo VARCHAR(45)
);

-- Select com Join (Padrão, com AS, CASE e IFNULL)

SELECT * FROM categoria_A
	JOIN categoria_B
    ON fkCategoriaB = idCategoriaB;
    
SELECT cA.idCategoriaA,
	cA.veiculo AS 'Veículo',
    cA.acc AS 'ACC',
    cA.fkCategoriaB,
    cB.idCategoriaB,
    cB.veiculo AS 'Veículo'
    FROM categoria_A AS cA
		JOIN categoria_B AS cB
		ON fkCategoriaB = idCategoriaB;
        
SELECT cA.veiculo, 
	CASE
		WHEN cA.veiculo = 'Motocicleta' THEN 'Motoca'
		WHEN cA.veiculo = 'Triciclo' THEN 'Geningonça'
    END AS veiculo_legal,
    cB.veiculo,
    CASE
		WHEN cB.veiculo = 'Automóvel' THEN 'Sei la das quantas'
        WHEN cB.veiculo = 'Caminhonete' THEN 'Nome criativo'
	END AS veiculo_legal2
	FROM categoria_A AS cA
		JOIN categoria_B AS cB
		ON fkCategoriaB = idCategoriaB;
    
SELECT IFNULL(veiculo, 'Vai a pé') AS 'Veículo'
		FROM categoria_A;
        
-- Exercício 4: Regra de Negócio

-- Criando tabelas farmacia, endereco e farmaceutico

CREATE TABLE endereco(
	idEndereco INT PRIMARY KEY AUTO_INCREMENT,
    bairro VARCHAR(85),
    cidade VARCHAR(58),
    uf CHAR(2),
    numero VARCHAR(5)
);

INSERT INTO endereco (bairro, cidade, uf, numero) VALUES
	('Rua do Limoeiro', 'São Paulo', 'SP', 100),
	('Bairro Feliz', 'Cidade Feliz', 'RS', 98),
	('Alguma rua aí', 'Belford Roxo', 'RJ', 304),
	('Nunca visitei esse estado', 'Nome incrível', 'AL', 202),
	('Me falta criatividade', 'Paciência também', 'AC', 150);

CREATE TABLE farmacia(
	idFarmacia INT PRIMARY KEY AUTO_INCREMENT,
    nome_estabelecimento VARCHAR(100),
    fkEndereco INT NOT NULL,
		CONSTRAINT fkFarmacia_Endereco
			FOREIGN KEY (fkEndereco)
				REFERENCES endereco (idEndereco)
);

INSERT INTO farmacia (nome_estabelecimento, fkEndereco) VALUES
	('Farmácia 1º', 3),
	('Farmácia 2º', 2),
	('Farmácia 3º', 1),
	('Farmácia 4º', 4),
	('Farmácia 5º', 5);
    
CREATE TABLE farmaceutico(
	idFarmaceutico INT PRIMARY KEY AUTO_INCREMENT,
    fkFarmacia INT,
    nome VARCHAR(45) NOT NULL,
    email VARCHAR(45),
    salario DECIMAL(5,2),
		CONSTRAINT fkFarmaceutico_Farmacia
			FOREIGN KEY (fkFarmacia)
				REFERENCES farmacia (idFarmacia)
);

INSERT INTO farmaceutico (fkFarmacia, nome, email, salario) VALUES
	(1, 'Lucas', 'lucas@email.com', 1.98),
	(4, 'Gomes', 'gomes@email.com', 1.99),
	(2, 'Souza', 'souza@email.com', 2.00),
	(5, 'Lima', 'lima@email.com', 2.01),
	(3, 'Lucas denovo', 'lucaslucas@email.com', 3.96);
    
-- Select com JOIN (Padrão, com AS, CASE e NULL)

SELECT * FROM farmacia
	JOIN endereco 
		ON fkEndereco = idEndereco
	JOIN farmaceutico
		ON fkFarmacia = idFarmacia;
        
SELECT f1.nome_estabelecimento AS 'Nome do Estabelecimento',
	f2.nome AS 'Nome do Profissional',
	e.bairro AS 'Bairro'
    FROM farmacia AS f1
		JOIN endereco AS e
			ON fkEndereco = idEndereco
		JOIN farmaceutico AS f2
			ON fkFarmacia = idFarmacia;
            
SELECT f1.nome_estabelecimento,
	CASE
		WHEN f1.nome_estabelecimento = 'Farmácia 1º' THEN 'Farmácia 1º v2.0'
	END AS nome_estabelecimento_legal,
    f2.nome,
    CASE
		WHEN f2.nome = 'Lucas' THEN 'Luquinhas'
	END AS nome_legal,
    e.bairro,
    CASE
		WHEN e.bairro = 'Rua do Limoeiro' THEN 'Bairro legal'
	END AS bairro_legal
		FROM farmacia AS f1
			JOIN endereco AS e
				ON fkEndereco = idEndereco
			JOIN farmaceutico AS f2
				ON fkFarmacia = idFarmacia;
                
SELECT IFNULL(f1.nome_estabelecimento, 'Nome não definido') AS 'Nome do Estabelecimento',
	IFNULL(f2.nome, 'Sem nome') AS 'Nome do Profissional',
	IFNULL(e.bairro, 'Sem bairro') AS 'Bairro'
    FROM farmacia AS f1
		JOIN endereco AS e
			ON fkEndereco = idEndereco
		JOIN farmaceutico AS f2
			ON fkFarmacia = idFarmacia;
            
-- FIM