CREATE TABLE Funcionario(
idFuncionario INT NOT NULL  PRIMARY KEY AUTO_INCREMENT,
nomeFuncionario VARCHAR (50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE,
celular CHAR(11) NOT NULL  
);

CREATE TABLE Cliente(
idCliente INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nomeCliente VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE 
);

CREATE TABLE Equipamento(
idEquipamento INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nomeEquipamento VARCHAR(50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL(5,2) 
);

CREATE TABLE Aluguel(
idAluguel INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
idCliente INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorAPagar DECIMAL(10,2),
valorPago DECIMAL (10,2),
pago BIT,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_Aluguel_Cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
CONSTRAINT fk_Aluguel_Funcionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario)
);

CREATE TABLE AluguelEquipamento(
idAluguelEquipamento INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
idEquipamento INT NOT NULL,
idAluguel INT NOT NULL,
valorItem DECIMAL(10,2) NOT NULL,
valorUnitario DECIMAL(10,2) NOT NULL,
qtd INT,
CONSTRAINT fk_AluguelEquipamento_Equipamento FOREIGN KEY (idEquipamento) REFERENCES Equipamento(idEquipamento),
CONSTRAINT fk_AluguelEquipamento_Aluguel FOREIGN KEY (idAluguel) REFERENCES Aluguel(idAluguel)
);

ALTER TABLE Cliente
ADD (
email VARCHAR(50) NOT NULL,
cidade VARCHAR(50), 
estado CHAR(2),
cep CHAR(8),
tipoLogradouro VARCHAR(15),
nomeLogradouro VARCHAR(60),
numero VARCHAR(6),
complemento VARCHAR(30)
);

INSERT INTO Cliente
(nomeCliente, cpf, email, cidade, estado, cep, tipoLogradouro, nomeLogradouro, numero, complemento)
VALUES
('Donald', '02654235114', 'donald@uol.com.br', 'Santos', 'SP', '11065002', 'Av Bernardino de Campos', 'Campo Grande', '400', NULL),
('Margarida', '03911718284', 'margarida@uol.com.br', 'São Vicente', 'SP', '11320903','Avenida Presidente Wilson', 'Centro', '802', NULL),
('Patinhas', '08386379499', 'patinhas@uol.com.br', 'Florianópolis', 'SC', '88010001', 'Rua Felipe Schmidt', '400', 'Centro', NULL),
('Huguinho', '09570154373', 'huguinho@gmail.com', 'Santos', 'SP', '11060002', 'Av Ana Costa', 'Gonzaga', '400', NULL),
('Luizinho', '10433218100', 'luizinho@gmail.com', 'Praia Grande', 'SP', '11700005', 'Av Presidente Costa e Silva', 'Boqueirão', '500', NULL),
('Zezinho', '16155940789', 'zezinho@gmail.com', 'São Vicente', 'SP', '11310011', 'Rua Martim Afonso', 'Centro', '300', NULL),
('Pardal', '23884969692', 'pardal@uol.com.br', 'Santos', 'SP', '11070102', 'Rua Doutor Carvalho de Mendonça', 'Vila Belmiro', '500', NULL),
('Zé Carioca', '27824896315' , 'ze.carioca@example.com', 'Rio de Janeiro', 'RJ', '22010000', 'Avenida Atlântica', 'Copa Cabana', '800', NULL),
('Mickey', '31034131656', 'mickey@hotmail.com', 'Recife', 'PE', '50030170', 'Rua do Bom Jesus', 'Recife Antigo', '183', NULL),
('Minie', '35030564160', 'minie@gmail.com', 'Recife', 'PE', '50040090','Rua da Aurora', 'Santo Amaro', '901', NULL),
('Pateta', '39537672409', 'pateta@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('Branca de Neve', '47525534144', 'branca.de.neve@hotmail.com', 'São Joaquim', 'SC', '88600000', 'Rua Manoel Joaquim Pinto', 'Centro', '330', NULL),
('Aladin', '48018451427', 'aladin@gmail.com', 'Belém', 'PA', ' 66010000', 'Av Presidente Vargas', 'Campina', '200', NULL),
('Cinderela', '74087024660', 'cinderela@hotmail.com', 'Goiânia', 'GO', '74120090', 'Avenida 85', 'Setor Oeste', '1000', NULL),
('Mulan', '48932528870', 'mulan@gmail.com', 'Rio das Ostras', 'RJ', '28893076', 'Rodovia Amaral Peixoto', 'Centro', '200', NULL),
('Moana', '53287101269', 'moana@gmail.com', 'Paraty', 'RJ', ' 23970000', 'Rua Dr.Manuel Costa', 'Centro Histórico', '23', NULL),
('Asnésio', '62704828105', 'asnesio@uol.com.br', 'Belo Horizonte', 'MG', '30160011', 'Rua da Bahia', 'Centro', '900', NULL),
('Maga Patalógica', '81618495950', 'maga.patalogica@gmail.com', 'Cubatão', 'SP', '11510310', 'Av Doutor Fernando Costa', 'Vila Couto', '200', NULL),
('Capitão Boeing', '92832764851', 'capitao.boeing@uol.com.br', 'Manaus', 'AM', '69010060', 'Rua 10 de Julho', 'Centro', '200', NULL),
('Pão Duro Mac Money', '96001338914', 'pao.duro@ig.com.br', 'Osasco', 'SP', '06093006', 'Rua Antônio Agu', 'Centro', '700', NULL);

INSERT INTO Funcionario
(nomeFuncionario, cpf, celular)
VALUES 
('Cebolinha', '06742896760', '13966701905'),
('Cascão', '17768599446', '13978536490'),
('Chico Bento', '81969773448', '13994485410');

INSERT INTO Equipamento
(nomeEquipamento,qtd,valorHora)
VALUES 
('Cadeiras 02 posições', '50', '2.00'),
('Cadeiras 04 posições', '100', '3.50'),
('Guarda Sol P', '40', '2.00'),
('Guarda Sol G', '60', '3.00'),
('Mesinha', '30', '1.50');

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) 
VALUES (11, 1, '2024-12-08 10:00:00');

SET @id_aluguel_pateta = LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (1, @id_aluguel_pateta, 2.00, 2.00, 1);

UPDATE Equipamento SET qtd = qtd - 1 WHERE idEquipamento = 1;

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) 
VALUES (9, 3, '2024-12-10 14:00:00');

SET @id_aluguel_mickey = LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_aluguel_mickey, 3.50, 7.00, 2);

INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_aluguel_mickey, 3.00, 3.00, 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE idEquipamento = 2;
UPDATE Equipamento SET qtd = qtd - 1 WHERE idEquipamento = 4;

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (1, 1, '2024-12-27 09:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (2, 1, '2024-12-27 09:30:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (3, 1, '2024-12-27 10:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);

UPDATE Equipamento SET qtd = qtd - 3 WHERE idEquipamento = 3;

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (4, 3, '2024-12-28 11:00:00');
SET @id_p1 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p1, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p1, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (5, 3, '2024-12-28 11:15:00');
SET @id_p2 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p2, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p2, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (6, 3, '2024-12-28 11:30:00');
SET @id_p3 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p3, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p3, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (7, 3, '2024-12-28 11:45:00');
SET @id_p4 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p4, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p4, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (8, 3, '2024-12-28 12:00:00');
SET @id_p5 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p5, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p5, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (10, 3, '2024-12-28 12:15:00');
SET @id_p6 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (2, @id_p6, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (4, @id_p6, 3.00, 3.00, 1);

UPDATE Equipamento SET qtd = qtd - 12 WHERE idEquipamento = 2;
UPDATE Equipamento SET qtd = qtd - 6 WHERE idEquipamento = 4;

SELECT nomeCliente, email 
FROM Cliente 
ORDER BY nomeCliente ASC;

SELECT nomeFuncionario, celular 
FROM Funcionario 
ORDER BY nomeFuncionario ASC;

SELECT * FROM Aluguel 
ORDER BY dataHoraRetirada ASC;

SELECT nomeCliente, cidade, estado 
FROM Cliente 
WHERE cidade IN ('Santos', 'São Vicente', 'Praia Grande', 'Cubatão') 
ORDER BY nomeCliente ASC;

SELECT nomeEquipamento, qtd 
FROM Equipamento 
ORDER BY qtd DESC;

SELECT nomeCliente, cidade, estado 
FROM Cliente 
WHERE complemento IS NULL 
ORDER BY nomeCliente ASC;

SELECT nomeCliente, estado 
FROM Cliente 
WHERE estado != 'SP';

SELECT nomeCliente 
FROM Cliente 
WHERE nomeCliente LIKE 'A%';

SELECT * FROM Cliente 
WHERE nomeCliente LIKE 'M%' AND estado = 'PE';

SELECT nomeEquipamento, qtd 
FROM Equipamento 
WHERE nomeEquipamento LIKE '%Cadeira%' 
ORDER BY qtd DESC;

SELECT * FROM Aluguel 
WHERE dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2024-12-31 23:59:59' 
ORDER BY dataHoraRetirada ASC;

INSERT INTO Aluguel (
    idCliente,
    idFuncionario,
    dataHoraRetirada,
    dataHoraDevolucao,
    valorAPagar,
    valorPago,
    pago,
    formaPagamento,
    qtVezes
)
VALUES (
    14,
    2,
    '2024-11-18 15:30:00',
    NULL,
    3.00,
    NULL,
    0,
    NULL,
    NULL
);

SET @id_aluguel_novembro = LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (
    idEquipamento,
    idAluguel,
    valorItem,
    valorUnitario,
    qtd
)
VALUES (
    4,
    @id_aluguel_novembro,
    3.00,
    3.00,
    1
);

UPDATE Equipamento
SET qtd = qtd - 1
WHERE idEquipamento = 4;

SELECT
    f.nomeFuncionario,
    f.cpf,
    DATE(a.dataHoraRetirada) AS dataAluguel,
    e.nomeEquipamento
FROM Funcionario f
LEFT JOIN Aluguel a
    ON a.idFuncionario = f.idFuncionario
LEFT JOIN AluguelEquipamento ae
    ON ae.idAluguel = a.idAluguel
LEFT JOIN Equipamento e
    ON e.idEquipamento = ae.idEquipamento
ORDER BY f.nomeFuncionario ASC, a.dataHoraRetirada ASC;

SELECT
    c.nomeCliente,
    c.cpf,
    a.dataHoraRetirada AS dataNaPraia,
    f.nomeFuncionario AS atendente
FROM Aluguel a
INNER JOIN Cliente c
    ON c.idCliente = a.idCliente
INNER JOIN Funcionario f
    ON f.idFuncionario = a.idFuncionario
WHERE a.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
ORDER BY a.dataHoraRetirada DESC;

SELECT
    e.nomeEquipamento,
    COALESCE(SUM(ae.qtd), 0) AS totalAlugado
FROM Equipamento e
LEFT JOIN AluguelEquipamento ae
    ON ae.idEquipamento = e.idEquipamento
GROUP BY e.idEquipamento, e.nomeEquipamento
ORDER BY totalAlugado DESC, e.nomeEquipamento ASC;

SELECT
    SUM(ae.valorItem) AS arrecadacaoBruta
FROM Aluguel a
INNER JOIN AluguelEquipamento ae
    ON ae.idAluguel = a.idAluguel
WHERE a.dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2024-12-31 23:59:59';

UPDATE Equipamento
SET valorHora = ROUND(valorHora * 1.10, 2)
WHERE valorHora IS NOT NULL;

SELECT nomeEquipamento, valorHora
FROM Equipamento
ORDER BY nomeEquipamento ASC;

SELECT
    CASE
        WHEN a.pago = 0 OR a.pago IS NULL THEN 'EM ABERTO'
        ELSE a.formaPagamento
    END AS formaPagamento,
    COUNT(DISTINCT a.idCliente) AS quantidadeClientes
FROM Aluguel a
GROUP BY
    CASE
        WHEN a.pago = 0 OR a.pago IS NULL THEN 'EM ABERTO'
        ELSE a.formaPagamento
    END
ORDER BY quantidadeClientes DESC, formaPagamento ASC;

SELECT
    DATE(a.dataHoraRetirada) AS dia,
    SUM(ae.valorItem) AS faturamentoDia
FROM Aluguel a
INNER JOIN AluguelEquipamento ae
    ON ae.idAluguel = a.idAluguel
WHERE a.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
GROUP BY DATE(a.dataHoraRetirada)
ORDER BY dia ASC;

-- Restaurar o estoque do equipamento usado no item 1
UPDATE Equipamento
SET qtd = qtd + 1
WHERE idEquipamento = 4;

-- Excluir primeiro a tabela filha
DELETE FROM AluguelEquipamento
WHERE idAluguel = @id_aluguel_novembro;

-- Depois excluir da tabela pai
DELETE FROM Aluguel
WHERE idAluguel = @id_aluguel_novembro;

SELECT
    e.nomeEquipamento,
    COALESCE(SUM(
        CASE
            WHEN a.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
            THEN ae.qtd
            ELSE 0
        END
    ), 0) AS totalUnidadesAlugadas
FROM Equipamento e
LEFT JOIN AluguelEquipamento ae
    ON ae.idEquipamento = e.idEquipamento
LEFT JOIN Aluguel a
    ON a.idAluguel = ae.idAluguel
GROUP BY e.idEquipamento, e.nomeEquipamento
HAVING totalUnidadesAlugadas < 5
ORDER BY totalUnidadesAlugadas ASC, e.nomeEquipamento ASC;


