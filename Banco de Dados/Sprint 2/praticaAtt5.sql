-- Exercício 01

CREATE DATABASE pet;

USE pet;

CREATE TABLE cliente (
	idCliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    sobrenome VARCHAR(45),
    telFixo CHAR(8),
    telCelular CHAR(9),
    bairro VARCHAR(45),
    cidade VARCHAR(45),
    uf CHAR(2)
);

CREATE TABLE pet (
	idPet INT AUTO_INCREMENT,
    fkCliente INT,
    CONSTRAINT pkPetCliente
		PRIMARY KEY (idPet, fkCliente),
	nome VARCHAR(45),
    tipo VARCHAR(45),
    raca VARCHAR(45),
    dtNasc DATE,
    CONSTRAINT fkPetCliente
		FOREIGN KEY (fkCliente)
			REFERENCES cliente (idCliente)
) AUTO_INCREMENT = 101;

INSERT INTO cliente (nome, sobrenome, telCelular, telFixo, bairro, cidade, uf) VALUES
	('Lucas', 'Homes', '119342213', '11949392', 'Bairro Feliz', 'São Paulo', 'SP'),
	('Gomes', 'Lomes', '119241001', '11919322', 'Bairro Triste', 'Salvador', 'BH'),
	('Souza', 'Homes', '119134040', '11936592', 'Bairro Neutro', 'Não_faço_ideia', 'MS');
    
INSERT INTO pet (fkCliente, nome, tipo, raca, dtNasc) VALUES
	(1, 'Jade', 'Gato', 'Vira-lata', '2015-10-06'),
	(1, 'Nina', 'Gato', 'Azul russo', '2019-05-10'),
	(3, 'Rex', 'Cachorro', 'Golden Retriever', '2010-09-13');
    
SELECT * FROM cliente;

SELECT * FROM pet;

ALTER TABLE cliente MODIFY COLUMN nome VARCHAR(50);

SELECT * FROM pet WHERE tipo LIKE 'Gato';

SELECT nome, dtNasc FROM pet;

SELECT * FROM pet ORDER BY nome ASC;

SELECT * FROM cliente ORDER BY bairro DESC;

SELECT * FROM pet WHERE nome LIKE 'J%';

SELECT * FROM cliente WHERE sobrenome = 'Homes';

UPDATE cliente SET telCelular = '119859423'
	WHERE idCliente = 2;
    
SELECT * FROM cliente 
	WHERE idCliente = 2;
    
SELECT *
	FROM pet
	JOIN cliente
		ON idCliente = fkCliente;
        
SELECT *
	FROM pet
	JOIN cliente
		ON idCliente = fkCliente
	WHERE idCliente = 3;
    
DELETE FROM pet
	WHERE idPet = 3;
    
SELECT * FROM pet;

DROP DATABASE pet;

-- Exercício 02

CREATE DATABASE pessoa;

USE pessoa;

CREATE TABLE pessoa (
	idPessoa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    profissao VARCHAR(45),
    dtNasc DATE
);

CREATE TABLE gasto (
	idGasto INT AUTO_INCREMENT,
    fkPessoa INT,
    CONSTRAINT pkGastoPessoa
		PRIMARY KEY (idGasto, fkPessoa),
	dtGasto DATETIME,
    valor DECIMAL(6,2),
    descricao VARCHAR(100),
    CONSTRAINT fkGastoPessoa
		FOREIGN KEY (fkPessoa)
			REFERENCES pessoa (idPessoa)
);

INSERT INTO pessoa (nome, profissao, dtNasc) VALUES
	('Gabriel', 'Bombeiro', '2005-09-26'),
	('Herick', 'Barbeiro', '2006-10-27'),
	('Isaque', 'Bartender', '2007-11-28');
    
INSERT INTO gasto (fkPessoa, dtGasto, valor) VALUES
	(1, '2025-10-05', 145.49),
	(1, '2025-10-05', 148.49),
	(3, '2025-10-05', 500.49);
    
SELECT * FROM pessoa;

SELECT * FROM gasto;

SELECT nome FROM pessoa
	WHERE nome LIKE 'G%';
    
SELECT dtGasto FROM gasto
	WHERE dtGasto LIKE '2025%';
    
SELECT pessoa.nome,
	gasto.valor
    FROM gasto
	JOIN pessoa
		ON idPessoa = fkPessoa;
        
SELECT pessoa.nome,
	gasto.valor
    FROM gasto
	JOIN pessoa
		ON idPessoa = fkPessoa
	WHERE nome = 'Isaque';
    
UPDATE gasto SET valor = 159.99
	WHERE idGasto = 3;
    
DELETE FROM gasto
	WHERE idGasto = 3;
    
-- Exercício 03

CREATE DATABASE PraticaFuncionario;

USE PraticaFuncionario;

CREATE TABLE setor (
	idSetor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    andar VARCHAR(45)
);

CREATE TABLE funcionario (
	idFuncionario INT PRIMARY KEY AUTO_INCREMENT,
    fkSetor INT,
    CONSTRAINT fkSetorFuncionario
		FOREIGN KEY (fkSetor)
			REFERENCES setor (idSetor),
	nome VARCHAR(45),
    telefone CHAR(9),
    salario DECIMAL(6,2)
    CONSTRAINT chkSalario
		CHECK (salario > 0)
);

CREATE TABLE acompanhante (
	idAcompanhante INT AUTO_INCREMENT,
    fkFuncionario INT,
    CONSTRAINT pkAcompanhanteFuncionario
		PRIMARY KEY (idAcompanhante, fkFuncionario),
	nome VARCHAR(45),
    tipoRelacao VARCHAR(45),
    dtNasc DATE
);

INSERT INTO setor (nome, andar) VALUES
	('TI', '1'),
	('Infraestrutura', '2'),
	('RH', '3');
    
INSERT INTO funcionario (fkSetor, nome, telefone, salario) VALUES
	(1, 'Gerôncio', '119832567', 1.90),
	(1, 'Ignácio', '123456789', 2500.00),
	(2, 'Eduardo', '987654321', 1800.00),
	(3, 'Regisvaldo', '135792468', 1500.00);
    
INSERT INTO acompanhante (fkFuncionario, nome, tipoRelacao, dtNasc) VALUES
	(1, 'Gerôncio Pai', 'Filho', '2009-05-12'),
    (2, 'Ignácio Filho', 'Pai', '1967-06-13'),
    (3, 'Eduardão', 'Tio', '1989-10-12');
    
SELECT * FROM setor;

SELECT * FROM funcionario;

SELECT * FROM acompanhante;

SELECT setor.nome,
	setor.andar,
    funcionario.nome
    FROM funcionario
	JOIN setor
		ON idSetor = fkSetor;
        
SELECT setor.nome,
	setor.andar,
    funcionario.nome
    FROM funcionario
	JOIN setor
		ON idSetor = fkSetor
	WHERE setor.nome = 'TI';
    
SELECT funcionario.nome,
	acompanhante.nome,
    acompanhante.tipoRelacao
    FROM acompanhante
	JOIN funcionario
		ON idFuncionario = fkFuncionario;
        
SELECT funcionario.nome,
	acompanhante.nome,
    acompanhante.tipoRelacao
    FROM acompanhante
	JOIN funcionario
		ON idFuncionario = fkFuncionario
	WHERE funcionario.nome = 'Gerôncio';
    
SELECT funcionario.nome,
	acompanhante.nome,
    setor.nome
    FROM acompanhante
    JOIN funcionario
		ON idFuncionario = fkFuncionario
	JOIN setor
		ON idSetor = fkSetor;
        
-- Exercício 04

CREATE DATABASE Treinador;

USE Treinador;

CREATE TABLE treinador (
	idTreinador INT PRIMARY KEY AUTO_INCREMENT,
    fkTreinadorNovato INT,
    CONSTRAINT fkNovato
		FOREIGN KEY (fkTreinadorNovato)
			REFERENCES treinador (idTreinador),
	nome VARCHAR(45),
    telefone VARCHAR(45) NOT NULL,
    email VARCHAR(45)
);

CREATE TABLE nadador (
	idNadador INT PRIMARY KEY AUTO_INCREMENT,
    fkTreinador INT,
    CONSTRAINT fkNadadorTreinador
		FOREIGN KEY (fkTreinador)
			REFERENCES treinador (idTreinador),
	nome VARCHAR(45),
    estadoOrigem CHAR(2),
    dtNasc DATE
);

INSERT INTO treinador (fkTreinadorNovato, nome, telefone, email) VALUES
	(NULL, 'Lucas', '123456789', 'lucas@email.com'),
	(NULL, 'Guilherme', '987654321', 'guilherme@email.com'),
	(1, 'Gabriel', '135792468', 'gabriel@email.com'),
	(2, 'Bianca', '975318642', 'bianca@email.com');
    
INSERT INTO nadador (fkTreinador, nome, estadoOrigem, dtNasc) VALUES
	(1, 'Roberto', 'SP', '2006-12-12'),
	(2, 'Vivian', 'SP', '2007-10-13'),
	(3, 'Isak', 'RS', '2007-10-13');
    
SELECT * FROM treinador;

SELECT * FROM nadador;

SELECT * FROM treinador
	JOIN nadador
		ON idTreinador = fkTreinador;

SELECT * FROM treinador
	JOIN nadador
		ON idTreinador = fkTreinador
	WHERE treinador.nome = 'Lucas';
    
SELECT treinador.nome,
	treinadorNovato.nome
    FROM treinador
	JOIN treinador AS treinadorNovato
		ON treinador.idTreinador = treinadorNovato.fkTreinadorNovato;
        
SELECT treinador.nome AS 'Nome do Treinador',
	treinadorNovato.nome
    FROM treinador
	JOIN treinador AS treinadorNovato
		ON treinador.idTreinador = treinadorNovato.fkTreinadorNovato
	WHERE treinador.nome = 'Guilherme';
    
SELECT treinador.nome,
	treinadorNovato.nome,
    nadador.nome
    FROM treinador
    JOIN treinador AS treinadorNovato
		ON treinador.idTreinador = treinadorNovato.fkTreinadorNovato
	JOIN nadador
		ON treinador.idTreinador = nadador.fkTreinador;
        
SELECT treinador.nome AS 'Nome do Treinador',
	treinadorNovato.nome,
    nadador.nome
    FROM treinador
    JOIN treinador AS treinadorNovato
		ON treinador.idTreinador = treinadorNovato.fkTreinadorNovato
	JOIN nadador
		ON treinador.idTreinador = nadador.fkTreinador
	WHERE treinador.nome = 'Lucas';