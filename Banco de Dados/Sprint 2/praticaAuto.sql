-- Exercício 01

CREATE DATABASE adsb_sprint2;

USE adsb_sprint2;

CREATE TABLE empresa(
	idEmpresa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    fkSupervisor INT,
    CONSTRAINT fkSupervisorEmpresa
		FOREIGN KEY (fkSupervisor)
			REFERENCES empresa (idEmpresa),
    fkArea INT,
    CONSTRAINT fkAreaEmpresa
		FOREIGN KEY (fkArea)
			REFERENCES area (idArea)
);

CREATE TABLE area(
	idArea INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(45)
);

INSERT INTO empresa (nome) VALUES
	('Iwata'),
    ('Gomes'),
    ('Rocha');
    
INSERT INTO area (nome) VALUES
	('RH'),
    ('TI'),
    ('Infra');
    
UPDATE empresa SET fkArea =
	CASE 
    WHEN idEmpresa = 1 THEN 2
    WHEN idEmpresa = 2 THEN 3
    WHEN idEmpresa = 3 THEN 1
    END
WHERE idEmpresa IN (1,2,3);

UPDATE empresa SET fkSupervisor =
	CASE
    WHEN idEmpresa = 1 THEN 1
    WHEN idEmpresa = 2 THEN 1
    WHEN idEmpresa = 3 THEN 2
    END
WHERE idEmpresa IN (1,2,3);

SELECT * FROM empresa
	JOIN area
    ON fkArea = idArea;
    
SELECT funcionario.nome,
	supervisor.nome,
    area.nome
    FROM empresa AS funcionario
		JOIN empresa AS supervisor
			ON funcionario.fkSupervisor = funcionario.idEmpresa
		JOIN area AS area
			ON funcionario.fkArea = idArea;
            
SELECT funcionario.idEmpresa, 
	funcionario.nome AS 'Nome do Funcionário',
    supervisor.fkSupervisor AS idSupervisor,
	supervisor.nome AS 'Nome do Supervisor',
    area.idArea,
    area.nome AS 'Área'
    FROM empresa AS funcionario
		JOIN empresa AS supervisor
			ON funcionaria.fkSupervisor = supervisor.idEmpresa
		JOIN area AS area
			ON funcionario.fkArea = area.idArea
	WHERE area.nome = 'Infra';
    

    
SELECT funcionario.idEmpresa,
	funcionario.nome AS 'Nome do Funcionário',
    CASE
    WHEN supervisor.idEmpresa = 1 THEN 'Super daora'
    WHEN supervisor.idEmpresa = 2 THEN 'Super legal'
    END AS supervisor_legal,
    supervisor.fkSupervisor AS idSupervisor,
    supervisor.nome AS 'Nome do Supervisor',
    area.idArea,
    area.nome AS 'Área'
    FROM empresa AS funcionario
		JOIN empresa AS supervisor
			ON funcionario.fkSupervisor = supervisor.idEmpresa
		JOIN area AS area
			ON funcionario.fkArea = area.idArea
	WHERE area.nome = 'Infra';
    
-- Exercício 02

CREATE TABLE usuario(
	idUsuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    fkEmail INT,
    CONSTRAINT fkEmailUsuario
		FOREIGN KEY (fkEmail)
			REFERENCES email (idEmail),
    fkUsuarioGerente INT,
    CONSTRAINT fkGerenteUsuario
		FOREIGN KEY (fkUsuarioGerente)
			REFERENCES usuario (idUsuario)
);

CREATE TABLE email(
	idEmail INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(45)
);

INSERT INTO email (email) VALUES
	('iwatasoares@email.com'),
	('lucasgomes@email.com'),
	('larissa@email.com');
    
INSERT INTO usuario (nome, fkEmail) VALUES
	('Bianca', 1),
	('Lucas', 2),
	('Larissa', 3);
    
UPDATE usuario SET fkEmail =
	CASE
    WHEN idUsuario = 1 THEN 2
    WHEN idUsuario = 2 THEN 3
    WHEN idUsuario = 3 THEN 1
    END
WHERE idUsuario IN(1,2,3);
    
/* 
Não consegui encaixar na minha cabecinha minúscula o PORQUÊ
desse select não estar exibindo nada.
Vou tirar dúvida com isso na quinta-feira
*/
SELECT usuario.idUsuario,
	usuario.nome,
	gerente.fkUsuarioGerente,
    gerente.nome,
	email.email 
    FROM usuario
    JOIN usuario AS gerente
		ON usuario.fkUsuarioGerente = gerente.idUsuario
	JOIN email
		ON usuario.fkEmail = email.idEmail;

SELECT usuario.nome,
	usuario.fkEmail,
    gerente.fkUsuarioGerente,
    email.email
    FROM usuario
		JOIN email
			ON usuario.fkEmail = email.idEmail
WHERE usuario.fkEmail = 1;

SELECT usuario.nome,
	usuario.fkEmail,
	gerente.fkUsuarioGerente,
    email.email,
    CASE
    WHEN usuario.nome = 'Lucas' THEN 'Luqueta'
    WHEN usuario.nome = 'Bianca' THEN 'Iwata'
    END AS nome_daora
    FROM usuario
		JOIN usuario AS gerente
			ON usuario.fkUsuarioGerente = gerente.idUsuario
		JOIN email
			ON usuario.fkEmail = email.idEmail
WHERE usuario.fkEmail = 1;