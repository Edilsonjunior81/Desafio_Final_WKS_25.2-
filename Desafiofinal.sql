CREATE DATABASE VelozCar;
USE VelozCar;

CREATE TABLE CLIENTE (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    endereco VARCHAR(200),
    telefone VARCHAR(15),
    email VARCHAR(100),
    data_cadastro DATE NOT NULL
);

CREATE TABLE FUNCIONARIO (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    cargo VARCHAR(50),
    telefone VARCHAR(15),
    email VARCHAR(100),
    data_admissao DATE NOT NULL
);

CREATE TABLE VEICULO (
    id_veiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa VARCHAR(7) UNIQUE NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    cor VARCHAR(30),
    ano_fabricacao INT,
    valor_diaria DECIMAL(10,2) NOT NULL,
    status ENUM('disponivel', 'alugado', 'manutencao') DEFAULT 'disponivel'
);

CREATE TABLE ALUGUEL (
    id_aluguel INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,
    id_veiculo INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status ENUM('ativo', 'finalizado', 'atrasado') DEFAULT 'ativo',
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES FUNCIONARIO(id_funcionario),
    FOREIGN KEY (id_veiculo) REFERENCES VEICULO(id_veiculo)
);

CREATE TABLE PAGAMENTO (
    id_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    id_aluguel INT NOT NULL UNIQUE,
    valor DECIMAL(10,2) NOT NULL,
    data_pagamento DATE,
    metodo ENUM('cartao', 'pix', 'boleto') NOT NULL,
    status ENUM('pendente', 'concluido', 'cancelado') DEFAULT 'pendente',
    FOREIGN KEY (id_aluguel) REFERENCES ALUGUEL(id_aluguel)
);

CREATE TABLE MANUTENCAO (
    id_manutencao INT PRIMARY KEY AUTO_INCREMENT,
    id_veiculo INT NOT NULL,
    descricao_servico VARCHAR(200) NOT NULL,
    custo DECIMAL(10,2) NOT NULL,
    data_manutencao DATE NOT NULL,
    responsavel VARCHAR(100),
    FOREIGN KEY (id_veiculo) REFERENCES VEICULO(id_veiculo)
);

INSERT INTO CLIENTE (nome, cpf, endereco, telefone, email, data_cadastro) VALUES
('João Silva', '12345678901', 'Rua A, 123 - Centro', '(11)9999-8888', 'joao@email.com', '2024-01-15'),
('Maria Santos', '23456789012', 'Av B, 456 - Jardins', '(11)9777-6666', 'maria@email.com', '2024-02-20'),
('Pedro Costa', '34567890123', 'Rua C, 789 - Vila Nova', '(11)9555-4444', 'pedro@email.com', '2024-03-10'),
('Ana Oliveira', '45678901234', 'Rua D, 1011 - Centro', '(11)9333-2222', 'ana@email.com', '2024-04-05'),
('Carlos Pereira', '56789012345', 'Av E, 1213 - Jardim Paulista', '(11)9111-0000', 'carlos@email.com', '2024-05-12');

INSERT INTO FUNCIONARIO (nome, cpf, cargo, telefone, email, data_admissao) VALUES
('Carlos Oliveira', '11122233344', 'Vendedor', '(11)9333-2222', 'carlos@velozcar.com', '2023-05-10'),
('Ana Pereira', '22233344455', 'Gerente', '(11)9111-0000', 'ana@velozcar.com', '2022-11-15'),
('Paulo Santos', '33344455566', 'Vendedor', '(11)9444-3333', 'paulo@velozcar.com', '2023-08-20');

INSERT INTO VEICULO (placa, modelo, cor, ano_fabricacao, valor_diaria, status) VALUES
('ABC1D23', 'Fiat Argo', 'Vermelho', 2023, 120.00, 'disponivel'),
('DEF4G56', 'Hyundai HB20', 'Prata', 2022, 130.00, 'disponivel'),
('GHI7J89', 'Volkswagen Gol', 'Preto', 2023, 110.00, 'disponivel'),
('JKL0M12', 'Chevrolet Onix', 'Branco', 2024, 140.00, 'disponivel'),
('MNO3P45', 'Renault Kwid', 'Azul', 2023, 100.00, 'disponivel');

INSERT INTO ALUGUEL (id_cliente, id_funcionario, id_veiculo, data_inicio, data_fim, valor_total, status) VALUES
(1, 1, 1, '2024-10-01', '2024-10-05', 600.00, 'finalizado'),
(2, 2, 3, '2024-10-10', '2024-10-15', 550.00, 'finalizado'),
(3, 1, 5, '2024-10-12', '2024-10-14', 300.00, 'finalizado'),
(4, 3, 2, '2024-10-15', '2024-10-20', 650.00, 'ativo'),
(5, 2, 4, '2024-10-16', '2024-10-18', 420.00, 'ativo');

INSERT INTO PAGAMENTO (id_aluguel, valor, data_pagamento, metodo, status) VALUES
(1, 600.00, '2024-10-05', 'cartao', 'concluido'),
(2, 550.00, '2024-10-15', 'pix', 'concluido'),
(3, 300.00, '2024-10-14', 'boleto', 'concluido'),
(4, 650.00, NULL, 'cartao', 'pendente'),
(5, 420.00, NULL, 'pix', 'pendente');

INSERT INTO MANUTENCAO (id_veiculo, descricao_servico, custo, data_manutencao, responsavel) VALUES
(1, 'Troca de óleo e revisão geral', 250.00, '2024-09-28', 'Oficina Central'),
(3, 'Alinhamento e balanceamento', 180.00, '2024-09-30', 'Oficina Central'),
(5, 'Troca de pastilhas de freio', 320.00, '2024-10-05', 'Oficina Central');

SELECT COUNT(*) AS total_clientes FROM CLIENTE;

SELECT AVG(valor_diaria) AS media_diaria FROM VEICULO;

SELECT SUM(valor_total) AS total_ativos FROM ALUGUEL WHERE status = 'ativo';

SELECT status, COUNT(*) AS quantidade 
FROM ALUGUEL 
GROUP BY status;

SELECT 
    a.id_aluguel,
    c.nome AS cliente,
    v.modelo AS veiculo,
    a.data_inicio,
    a.data_fim,
    a.valor_total,
    a.status
FROM ALUGUEL a
JOIN CLIENTE c ON a.id_cliente = c.id_cliente
JOIN VEICULO v ON a.id_veiculo = v.id_veiculo;

SELECT 
    p.id_pagamento,
    c.nome AS cliente,
    v.modelo AS veiculo,
    a.valor_total,
    p.metodo,
    p.status
FROM PAGAMENTO p
JOIN ALUGUEL a ON p.id_aluguel = a.id_aluguel
JOIN CLIENTE c ON a.id_cliente = c.id_cliente
JOIN VEICULO v ON a.id_veiculo = v.id_veiculo
WHERE p.status = 'pendente';

UPDATE VEICULO 
SET status = 'manutencao' 
WHERE id_veiculo = 2;

UPDATE VEICULO 
SET valor_diaria = 150.00 
WHERE modelo = 'Fiat Argo';

CREATE VIEW vw_alugueis_ativos AS
SELECT 
    a.id_aluguel,
    c.nome AS cliente,
    v.modelo AS veiculo,
    a.data_inicio,
    a.data_fim,
    a.valor_total,
    p.status AS status_pagamento
FROM ALUGUEL a
JOIN CLIENTE c ON a.id_cliente = c.id_cliente
JOIN VEICULO v ON a.id_veiculo = v.id_veiculo
JOIN PAGAMENTO p ON a.id_aluguel = p.id_aluguel
WHERE a.status = 'ativo';

CREATE VIEW vw_veiculos_disponiveis AS
SELECT 
    modelo,
    cor,
    ano_fabricacao,
    valor_diaria
FROM VEICULO
WHERE status = 'disponivel';

CREATE VIEW vw_historico_manutencoes AS
SELECT 
    v.modelo,
    v.placa,
    m.descricao_servico,
    m.custo,
    m.data_manutencao,
    m.responsavel
FROM MANUTENCAO m
JOIN VEICULO v ON m.id_veiculo = v.id_veiculo
ORDER BY m.data_manutencao DESC;

SELECT modelo, cor, ano_fabricacao, valor_diaria
FROM VEICULO
WHERE status = 'disponivel';

SELECT nome, cpf, data_cadastro
FROM CLIENTE
ORDER BY data_cadastro DESC;

SELECT 
    a.id_aluguel,
    c.nome AS cliente,
    v.modelo AS veiculo,
    a.data_fim,
    DATEDIFF(a.data_fim, CURDATE()) AS dias_para_termino
FROM ALUGUEL a
JOIN CLIENTE c ON a.id_cliente = c.id_cliente
JOIN VEICULO v ON a.id_veiculo = v.id_veiculo
WHERE a.status = 'ativo'
AND DATEDIFF(a.data_fim, CURDATE()) BETWEEN 0 AND 7;

SELECT 
    YEAR(data_inicio) AS ano,
    MONTH(data_inicio) AS mes,
    SUM(valor_total) AS faturamento_total
FROM ALUGUEL
WHERE status = 'finalizado'
GROUP BY YEAR(data_inicio), MONTH(data_inicio)
ORDER BY ano, mes;