CREATE DATABASE BANCO;
USE BANCO;

CREATE TABLE Departamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    localizacao VARCHAR(50)
);

CREATE TABLE Funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    salario DECIMAL(10,2),
    data_admissao DATE,
    Departamentos_id INT,
    FOREIGN KEY (Departamentos_id) REFERENCES Departamentos(id)
);

INSERT INTO Departamentos (nome, localizacao) VALUES
('TI', 'São Paulo'),
('RH', 'Rio de Janeiro'),
('Financeiro', 'Curitiba'),
('Mercearia', 'Marilia'),
('Logistica', 'Bauru'),
('Obra', 'Lins'),
('Coleta', 'Ubatuba');

-- DEPOIS FUNCIONARIOS
INSERT INTO Funcionarios (nome, cargo, salario, data_admissao, Departamentos_id) VALUES
('Carlos Silva', 'Analista', 4500.00, '2023-06-15', 1),
('Luiza Magalhaes', 'Lider', 3500.00, '2020-03-23', 2),
('Gustavo Gabriel', 'Gerente', 5050.00, '2010-07-21', 3),
('Lucas Dutra', 'Assistente de loja', 6000.00, '2000-09-01', 4),
('Maykon Souza', 'Analista', 2500.00, '2005-08-04', 5),
('Jhonatan Santos', 'Pedreiro', 3000.00, '2010-06-09', 6),
('Douglas Silva', 'Gari', 4000.00, '2004-05-09', 7);

CREATE TABLE Projetos (
     id INT AUTO_INCREMENT PRIMARY KEY,
     nome VARCHAR(100) NOT NULL,
     orcamento DECIMAL(10,2),
     data_inicio DATE,
     departamento_id INT,
     FOREIGN KEY (departamento_id) REFERENCES Departamentos(id)
);

INSERT INTO Projetos (nome, orcamento, data_inicio, departamento_id) VALUES 
('Sistema ERP', 50000.00, '2023-07-01', 1),
('Recrutamento Digital', 15000.00, '2023-08-15', 2),
('Automatizacao Financeira', 30000.00, '2023-09-10', 3);

CREATE TABLE equipe (
    ID_EQUIPE INT AUTO_INCREMENT PRIMARY KEY,
    ID_FUNCIONARIOS INT,
    ID_PROJETOS INT,
    FUNCAO VARCHAR(50),
    FOREIGN KEY (ID_FUNCIONARIOS) REFERENCES Funcionarios(id),
    FOREIGN KEY (ID_PROJETOS) REFERENCES Projetos(id)
);

CREATE TABLE tarefa (
ID_tarefa INT AUTO_INCREMENT PRIMARY KEY,
DESCRICAO VARCHAR(255) NOT NULL,
PRAZO DATE,
STATUS ENUM('Pendente', 'Em andamento', 'Concluida') DEFAULT 'Pendente',
ID_FUNCIONARIO INT,
ID_PROJETO INT,
FOREIGN KEY (ID_FUNCIONARIO) REFERENCES Funcionarios(id),
FOREIGN KEY (ID_PROJETO) REFERENCES Projetos(id)
);

CREATE TABLE cliente (
ID_CLIENTE INT AUTO_INCREMENT PRIMARY KEY,
NOME VARCHAR(100) NOT NULL,
CONTATO VARCHAR(50),
EMAIL VARCHAR(100)
);

CREATE TABLE contrato (
ID_CONTRATO INT AUTO_INCREMENT PRIMARY KEY,
ID_CLIENTE INT,
ID_PROJETO INT,
DATA_ASSINATURA DATE,
VALOR DECIMAL(12,2),
FOREIGN KEY (ID_CLIENTE) REFERENCES cliente(ID_CLIENTE),
FOREIGN KEY (ID_PROJETO) REFERENCES Projetos(id)
);

SELECT tarefa.DESCRICAO, tarefa.STATUS, Funcionarios.nome AS Funcionario
FROM tarefa
INNER JOIN Funcionarios
ON tarefa.ID_FUNCIONARIO = Funcionarios.id
WHERE tarefa.STATUS = 'Pendente';

SELECT Departamentos.nome AS Departamento, COUNT(Funcionarios.id) AS Total_Funcionarios
FROM Funcionarios
INNER JOIN Departamentos
ON Funcionarios.Departamentos_id = Departamentos.id
GROUP BY Departamentos.nome;

SELECT *
FROM cliente
ORDER BY nome ASC;

SELECT contrato.ID_CONTRATO, cliente.nome AS Cliente, Projetos.nome AS Projeto, contrato.VALOR
FROM contrato
INNER JOIN cliente
ON contrato.ID_CLIENTE = cliente.ID_CLIENTE
INNER JOIN Projetos
ON contrato.ID_PROJETO = Projetos.id;

SELECT nome, orcamento
FROM Projetos
WHERE orcamento > (
SELECT AVG(orcamento)
FROM Projetos
);

INSERT INTO cliente (NOME, CONTATO, EMAIL) VALUES
('Empresa Alpha','14999999999','alpha@email.com'),
('Empresa Beta','14988888888','beta@email.com'),
('Empresa Gama','14977777777','gama@email.com');

INSERT INTO contrato (ID_CLIENTE, ID_PROJETO, DATA_ASSINATURA, VALOR) VALUES
(1,1,'2024-01-10',60000),
(2,2,'2024-02-15',20000),
(3,3,'2024-03-20',35000);

UPDATE cliente
SET EMAIL = 'novoemail@empresa.com'
WHERE ID_CLIENTE = 1;

UPDATE Funcionarios
SET salario = 4800
WHERE id = 1;

DELETE FROM contrato
WHERE VALOR < 20000;

SELECT nome, cargo
FROM Funcionarios;

SELECT *
FROM Projetos
WHERE orcamento > 20000;

