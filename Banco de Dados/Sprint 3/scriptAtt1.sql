-- Exercício 1

-- Criação das tabelas
CREATE TABLE usuarios (
    id INT PRIMARY KEY, -- Primary key estava escrito "Primari" key
    nome VARCHAR(100),
    email VARCHAR(100), -- Tipagem do arquivo estava como "VCHAR"
    data_nascimento DATE
); 

CREATE TABLE pedidos (
    id INT PRIMARY KEY,
    id_usuario INT,
    data_pedido DATETIME,
    valor DECIMAL(10,2),
    CONSTRAINT fkUsuarioPedido -- Adicionei constraint por questões de organização, mas não era necessário
		FOREIGN KEY (id_usuario) -- Foreign Key incorreta; era usuario_id 
			REFERENCES usuarios(id)
);

-- Inserção de dados
INSERT INTO usuarios (id, nome, email, data_nascimento)
VALUES (1, 'João Silva', 'joao@email.com', '1988-05-12'),
       (2, 'Maria Souza', 'maria@email', '1992-08-23');
       
INSERT INTO pedidos (id, id_usuario, data_pedido, valor)
VALUES (1, 1, '2023-03-10 14:30', 259.90),
       (2, 2, '2023-04-02 10:45', 399.50); -- Valor desta linha estava com aspas
       
-- Atualização de dados
UPDATE usuarios
SET email = 'joao.silva@email.com'
-- WHERE nome = 'João Silva'; -- Nome escolhido estava sem aspas, mas função do UPDATE também obstrui modo seguro.
WHERE id = 1;

-- Remoção de pedidos com valor menor que 300
DELETE FROM pedidos -- Ausência de FROM 
-- WHERE valor < 300; WHERE obstrui modo seguro
WHERE id = 1;

-- Consulta com JOIN
SELECT u.nome, p.data_pedido, p.valor
FROM usuarios u
JOIN pedidos p ON p.id_usuario = u.id; -- ON não estava usando a FK

-- Consulta com LEFT JOIN
SELECT u.nome, p.data_pedido
FROM usuarios u
LEFT JOIN pedidos p ON u.id = p.id_usuario; -- p.id_usuario estava escrito incorretamente

-- Consulta com RIGHT JOIN
SELECT u.nome, p.data_pedido
FROM usuarios u
RIGHT JOIN pedidos p ON u.id = p.id_usuario; -- Ambos valores no ON estavam relacionados à mesma tabela

-- Alteração da tabela
ALTER TABLE usuarios
MODIFY COLUMN email VARCHAR(150), -- MODIFY sem "COLUMN", faltou vírgula para permitir o uso do ADD COLUMN a seguir
ADD COLUMN telefone VARCHAR(20);


-- Exercício 2

-- Criação das tabelas
CREATE TABLE clientes (
    id INT PRIMARY KEY,
    nome VARCHAR(100), -- Tipagem descrita como 'VARCH'
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE vendas (
    id INT PRIMARY KEY,
    id_cliente INT,
    data_venda DATE,
    valor_total DECIMAL(10,2), -- Tipagem descrita como 'DECIML'
    FOREIGN KEY (id_cliente) REFERENCES clientes(id) -- Nome de FK estava incorreta, ausência de parênteses na FOREIGN KEY
);

-- Inserção de dados
INSERT INTO clientes (id, nome, telefone, email)
VALUES (1, 'Carlos Lima', '1199999999', 'carlos@email.com'),
       (2, 'Fernanda Dias', NULL, 'fernanda@email.com');
       
INSERT INTO vendas (id, id_cliente, data_venda, valor_total)
VALUES (1, 1, '2023-02-15', 150.00),
       (2, 2, '2023-03-01', NULL); -- Venda com valor NULL?
       
-- Consulta com WHERE e ORDER BY
SELECT nome, valor_total
FROM vendas v JOIN clientes c ON v.id_cliente = c.id
WHERE valor_total >= 100
ORDER BY valor_total DESC; -- Nome da variável descrita como "valot_total", ORDER sem BY

-- Uso de IFNULL
SELECT nome, IFNULL(telefone, 'Sem telefone') AS telefone -- Falta de "AS"
FROM clientes;

-- Uso de CONCAT
SELECT CONCAT(nome, ' - ', email) AS contato -- CONCAT utilizando "+" e não ","
FROM clientes;

-- Uso de CASE
SELECT nome, valor_total,
    CASE 
        WHEN valor_total > 200 THEN 'Alto' -- Ausência de WHEN
        WHEN valor_total BETWEEN 100 AND 200 THEN 'Médio' -- Ausência de WHEN
        ELSE 'Baixo'
    END AS categoria
FROM vendas v
JOIN clientes c ON c.id = v.id_cliente;


-- Exercício 3

-- Criação das tabelas
CREATE TABLE livros (
    id INT PRIMARY KEY, -- PRIMARY sem KEY
    titulo VARCHAR(150),
    autor VARCHAR(100),
    ano_publicacao INT,
    disponivel BOOL
);

CREATE TABLE emprestimos (
    id INT PRIMARY KEY,
    livro_id INT,
    nome_leitor VARCHAR(100),
    data_emprestimo DATE,
    data_devolucao DATE, -- Ausência de vírgula
    FOREIGN KEY (livro_id) REFERENCES livros(id) -- Descrito como "FOREIGN KEYS" e não "FOREIGN KEY"
);

-- Inserção de dados
INSERT INTO livros (id, titulo, autor, ano_publicacao, disponivel)
VALUES (1, '1984', 'George Orwell', 1949, true),
       (2, 'Dom Casmurro', 'Machado de Assis', 1899, false);

INSERT INTO emprestimos (id, livro_id, nome_leitor, data_emprestimo, data_devolucao)
VALUES (1, 2, 'Ana Paula', '2023-01-10', NULL),
       (2, 1, 'Carlos Alberto', '2023-02-05', '2023-02-20'); -- livro_id inserido como 3, sendo que só foram cadastrados 2 livros
       
-- Consulta com WHERE e ORDER BY
SELECT titulo, ano_publicacao
FROM livros
WHERE disponivel = true -- true com aspas, quebra funcionamento do comando
ORDER BY ano_publicacao DESC; -- ORDER sem BY

-- Uso de IFNULL
SELECT nome_leitor, IFNULL(data_devolucao, 'Não devolvido') AS data_devolucao -- Falta de AS
FROM emprestimos;

-- Uso de CONCAT
SELECT CONCAT(nome_leitor, ' - ', titulo) AS leitura -- Uso de "+" e não "," no CONCAT
FROM emprestimos e
JOIN livros l ON e.livro_id = l.id;

-- Uso de CASE
SELECT titulo, disponivel,
    CASE 
        WHEN disponivel = true THEN 'Disponível' -- Ausência de WHEN
        WHEN disponivel = false THEN 'Emprestado' -- Ausência de WHEN
        ELSE 'Desconhecido'
    END AS status
FROM livros;


-- Exercício 4

-- Criação das tabelas
CREATE TABLE alunos (
    id INT PRIMARY KEY, -- "PRIMARY KEY" descrito como "PRIMERY KEY"
    nome VARCHAR(100),
    data_nascimento DATE,
    peso FLOAT,
    altura FLOAT,
    telefone VARCHAR(15)
);

CREATE TABLE treinos (
    id INT PRIMARY KEY,
    aluno_id INT,
    tipo VARCHAR(50),
    duracao INT, -- em minutos
    data DATE,
    FOREIGN KEY (aluno_id) REFERENCES alunos(id) -- Ausência de parênteses pós FOREIGN KEY
);

-- Inserção de dados
INSERT INTO alunos (id, nome, data_nascimento, peso, altura, telefone)
VALUES (1, 'Lucas Nogueira', '1995-09-12', 78.5, 1.75, '11988776655'),
       (2, 'Patrícia Alves', '1988-03-22', 65.3, NULL, '11999887766'); -- Altura NULL? Ser humano não existente

INSERT INTO treinos (id, aluno_id, tipo, duracao, data)
VALUES (1, 1, 'Cardio', '45', '2023-05-10'), -- Seguindo a lógica do INSERT abaixo, a duração desta linha estava sem aspas
       (2, 2, 'Musculação', '60', '2023-05-12'); -- valor numérico como string
       
-- Consulta com WHERE e ORDER BY
SELECT nome, peso, altura
FROM alunos
WHERE peso > 70 AND altura IS NOT NULL
ORDER BY altura DESC; -- ORDER sem BY

-- IFNULL para altura
SELECT nome, IFNULL(altura, 'Alienígina') AS altura -- Falta de contexto na condição do IFNULL. Como não existe um ser vivo sem altura, considerei ele um E.T.
FROM alunos;
       
-- CONCAT para mensagem personalizada
SELECT CONCAT('Aluno: ', nome, ' - Telefone: ', telefone) AS dados_completos -- Falta de AS
FROM alunos;       
       
-- CASE para avaliação do treino
SELECT a.nome, t.tipo, t.duracao,
    CASE
        WHEN t.duracao < 30 THEN 'Curto' -- Ausência de WHEN
        WHEN t.duracao BETWEEN 30 AND 60 THEN 'Moderado' -- AusÇencia de WHEN
        ELSE 'Longo'
    END AS intensidade
FROM treinos t
	JOIN alunos a
		ON t.aluno_id = a.id; -- Pede variáveis da tabela alunos, mas não possuí JOIN
        
        
-- Exercício 5

-- Criação das tabelas
CREATE TABLE jogadores (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    nickname VARCHAR(50),
    pais_origem VARCHAR(50)
);

CREATE TABLE torneios (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    premiacao DECIMAL(8,2),
    data_torneio DATE
);

CREATE TABLE inscricoes (
    jogador_id INT,
    torneio_id INT,
    data_inscricao DATE,
    status VARCHAR(20),
    PRIMARY KEY (jogador_id, torneio_id), -- Ausência de parênteses e PRIMARY sem KEY
    FOREIGN KEY (jogador_id) REFERENCES jogadores(id), -- REFERENCES sem o 'S'
    FOREIGN KEY (torneio_id) REFERENCES torneios(id)
);

-- Inserção de dados
INSERT INTO jogadores (id, nome, nickname, pais_origem)
VALUES (1, 'Lucas Pereira', 'Lukao', 'Brasil'),
       (2, 'Emily Chan', 'ShadowQueen', 'China');

INSERT INTO torneios (id, nome, premiacao, data_torneio)
VALUES (1, 'Summer Cup', 5000.00, '2023-07-10'), -- Premiação de tipagem decimal sem .00
       (2, 'Winter Clash', 7500.00, '2023-12-15');

INSERT INTO inscricoes (jogador_id, torneio_id, data_inscricao, status)
VALUES (1, 1, '2023-06-01', 'confirmado'),
       (2, 2, '2023-11-20', NULL);
       
-- Atualização
UPDATE inscricoes
SET status = 'confirmado' -- Ausência de aspas
WHERE jogador_id = 2 AND torneio_id = 2;

-- Exclusão
-- DELETE FROM inscricoes -- Ausência de FROM
-- WHERE status IS NULL; Modo seguro realmente não gosta de mim, mas é por um bem maior
-- Dito isso, não tem mais instâncias nulas para apagar.

-- Consulta com JOIN
SELECT j.nome, t.nome, i.status
FROM jogadores j
JOIN inscricoes i ON i.jogador_id = j.id
JOIN torneios t ON t.id = i.torneio_id;

-- LEFT JOIN
SELECT j.nome, t.nome
FROM jogadores j
LEFT JOIN inscricoes i ON j.id = i.jogador_id
LEFT JOIN torneios t ON i.torneio_id = t.id;

-- RIGHT JOIN
SELECT j.nome, t.nome
FROM jogadores j
RIGHT JOIN inscricoes i ON j.id = i.jogador_id
RIGHT JOIN torneios t ON i.torneio_id = t.id;

-- WHERE e ORDER BY
SELECT nickname, pais_origem
FROM jogadores
WHERE pais_origem = 'Brasil'
ORDER BY pais_origem; -- ORDER sem BY

-- IFNULL e CONCAT
SELECT CONCAT(nome, ' (', nickname, ')') AS jogador,
       IFNULL(pais_origem, 'Não informado') AS pais
FROM jogadores;

-- CASE
SELECT j.nome, i.status,
    CASE
        WHEN i.status = 'confirmado' THEN 'Participante' -- Ausência de WHEN
        WHEN i.status IS NULL THEN 'Aguardando' -- Ausência de WHEN
        ELSE 'Outro'
    END AS situacao
FROM jogadores j
JOIN inscricoes i ON j.id = i.jogador_id;

-- ALTER TABLE
ALTER TABLE jogadores
ADD COLUMN nacionalidade VARCHAR(50), -- ADD sem COLUMN
MODIFY COLUMN nickname VARCHAR(100); -- MODIFY sem COLUMN