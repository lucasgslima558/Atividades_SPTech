CREATE DATABASE pratica9;

USE pratica9;

CREATE TABLE grupo (
	id_grupo INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    descricao TEXT(100)
);

CREATE TABLE aluno (
	ra INT PRIMARY KEY,
    fk_grupo INT,
    CONSTRAINT fkGrupo_Aluno
		FOREIGN KEY (fk_grupo)
			REFERENCES grupo (id_grupo),
	nome VARCHAR(45),
    emailInstitucional VARCHAR(45)
);

CREATE TABLE professor (
	id_professor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    disciplina VARCHAR(45)
);

CREATE TABLE avaliacao (
	fk_professor INT,
    CONSTRAINT fkAvaliacao_Professor
		FOREIGN KEY (fk_professor)
			REFERENCES professor (id_professor),
	fk_grupo INT,
    CONSTRAINT fkAvaliacao_Grupo
		FOREIGN KEY (fk_grupo)
			REFERENCES grupo (id_grupo),
	dtHoraAvaliacao DATETIME PRIMARY KEY,
    nota DECIMAL(3,1)
);

INSERT INTO grupo (nome, descricao) VALUES
	('Rãtech', 'Sistema de Monitoramento de Temperatura e Umidade de Rãs'),
    ('Tomatech', 'Sistema de Monitoramento de Umidade do Solo em Plantações de Tomate');
    
INSERT INTO aluno (ra, fk_grupo, nome, emailInstitucional) VALUES
	(01251202,1, 'Lucas', 'lucas@email.com'),
	(01252023,1, 'Ronaldo', 'ronaldo@email.com'),
	(0251223,2, 'Humberto', 'humberto@email.com'),
	(02512312,2, 'Homer', 'homer@email.com');
    
INSERT INTO professor (nome, disciplina) VALUES
	('Vivian Silva', 'Banco de Dados'), 
	('Davi Silva', 'Introdução a Sistemas Operacionais');
    
INSERT INTO avaliacao (fk_professor, fk_grupo, dtHoraAvaliacao, nota) VALUES
	(1, 1, '2025-10-11 12:00:00', '6.7'),
	(1, 2, '2025-10-11 12:30:00', '9.0'),
	(2, 1, '2025-10-11 13:00:00', '3.4'),
	(2, 2, '2025-10-11 13:30:00', '5.5');
    
-- Exibindo dados gerais

SELECT * FROM grupo;

SELECT * FROM aluno;

SELECT * FROM professor;

SELECT * FROM avaliacao;

SELECT g.nome AS 'Nome do Grupo',
	g.descricao AS 'Descrição',
	a.nome AS 'Nome do Aluno',
    a.emailInstitucional AS 'E-mail do Aluno'
    FROM grupo g
		JOIN aluno a
			ON g.id_grupo = a.fk_grupo;
            
SELECT g.nome AS 'Nome do Grupo',
	g.descricao AS 'Descrição',
	a.nome AS 'Nome do Aluno',
    a.emailInstitucional AS 'E-mail do Aluno'
    FROM grupo g
		JOIN aluno a
			ON g.id_grupo = a.fk_grupo
	WHERE g.nome = 'Rãtech';
    
SELECT ROUND(AVG(nota), 2) AS 'Média dos Grupos'
	FROM avaliacao;
    
SELECT MIN(nota) AS 'Nota mínima',
	MAX(nota) AS 'Nota máxima'
	FROM avaliacao;
    
SELECT SUM(nota) AS 'Soma das notas'
	FROM avaliacao;
    
SELECT p.nome AS 'Nome do Professor',
	p.disciplina AS 'Disciplina',
    g.nome AS 'Nome do Grupo',
    g.descricao AS 'Descrição',
    av.dtHoraAvaliacao AS 'Data e Hora da Avaliação'
    FROM professor p
		JOIN avaliacao av
			ON av.fk_professor = p.id_professor
		JOIN grupo g
			ON av.fk_grupo = g.id_grupo;
            
SELECT p.nome AS 'Nome do Professor',
	p.disciplina AS 'Disciplina',
    g.nome AS 'Nome do Grupo',
    g.descricao AS 'Descrição',
    av.dtHoraAvaliacao AS 'Data e Hora da Avaliação'
    FROM professor p
		JOIN avaliacao av
			ON av.fk_professor = p.id_professor
		JOIN grupo g
			ON av.fk_grupo = g.id_grupo
	WHERE g.id_grupo = 1;
    
SELECT g.nome AS 'Nome do Grupo'
	FROM grupo g
		JOIN avaliacao av
			ON av.fk_grupo = g.id_grupo
	WHERE av.fk_professor = 1;
    
SELECT g.nome AS 'Nome do Grupo',
	g.descricao AS 'Descrição',
    a.nome AS 'Nome do Aluno',
    a.emailInstitucional AS 'E-mail do Aluno',
    p.nome AS 'Nome do Professor',
    p.disciplina AS 'Disciplina',
    av.dtHoraAvaliacao AS 'Data e Hora da Avaliação'
    FROM grupo g
		JOIN aluno a
			ON a.fk_grupo = g.id_grupo
		JOIN avaliacao av
			ON av.fk_grupo = g.id_grupo
		JOIN professor p
			ON av.fk_professor = p.id_professor;
	
SELECT COUNT(DISTINCT(nota)) AS 'Notas distintas'
	FROM avaliacao;
    
SELECT fk_professor, 
	ROUND(AVG(nota), 2) AS 'Média dos Grupos',
	SUM(nota) AS 'Soma das notas'
    FROM avaliacao
		GROUP BY fk_professor;
    
SELECT fk_grupo,
	ROUND(AVG(nota), 2) AS 'Média dos Grupos',
	SUM(nota) AS 'Soma das notas'
    FROM avaliacao
		GROUP BY fk_grupo;
    
SELECT fk_professor,
	MAX(nota) AS 'Nota máxima',
    MIN(nota) AS 'Nota mínima'
    FROM avaliacao
		GROUP BY fk_professor;
        
SELECT fk_grupo,
	MAX(nota) AS 'Nota máxima',
    MIN(nota) AS 'Nota mínima'
    FROM avaliacao
		GROUP BY fk_grupo;