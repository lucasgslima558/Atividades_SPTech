CREATE DATABASE adsb;

USE adsb;

CREATE TABLE Responsavel(
	idResponsavel INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    salario DECIMAL(5,2)
)auto_increment = 5000;

INSERT INTO Responsavel (nome, salario) VALUES 
	('Yasmin', 999.99),
    ('Wilian', 998.98),
    ('Ariel', 1.97);
    
CREATE TABLE Empresa(
	idEmpresa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    fkResponsavel INT UNIQUE, -- relacionamento 1:1 chave estrangeira não se repete
    CONSTRAINT fkEmpresa_Responsavel
		FOREIGN KEY (fkResponsavel) 
			REFERENCES Responsavel(idResponsavel)
);

INSERT INTO Empresa (nome, fkResponsavel) VALUES
	('Stefanini', 5002),
	('Accelture', 5001),
	('Minsait', 5000);
    
-- JOIN - JUNÇÃO/CONEXÃO/ASSOCIAÇÃO
-- INNER JOIN

SELECT Responsavel.nome, Empresa.nome FROM Responsavel JOIN Empresa
	ON idResponsavel = fkResponsavel;
    
SELECT r.nome AS Responsa,
	e.nome AS nomeEmpresa -- Encurtou o nome da tabela
    FROM Responsavel AS r -- Apelidou a tabela
		JOIN Empresa AS e
        ON idResponsavel = fkResponsavel; 
        
CREATE TABLE Aluno (
	ra CHAR(8) PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    email VARCHAR(45) UNIQUE
);

SELECT IFNULL(nome, 'Sem nome') FROM Responsavel;