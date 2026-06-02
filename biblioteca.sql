create database db_biblioteca;
use db_biblioteca;

create table tbl_usuario (
    cod_usuario int not null auto_increment,
    nome varchar(100) not null,
    cpf char(11) not null unique,
    telefone varchar(20),
    email varchar(100),
    endereco varchar(150),
    
    primary key (cod_usuario)
);

create table tbl_funcionario (
    cod_funcionario int not null auto_increment,
    nome varchar(100) not null,
    cpf char(11) not null unique,
    cargo varchar(50),
    telefone varchar(20),
    data_admissao date,
    
    primary key (cod_funcionario)
);

create table tbl_editora (
    cod_editora int not null auto_increment,
    nome varchar(100) not null,
    telefone varchar(20),
    email varchar(100),
    
    primary key (cod_editora)
);

create table tbl_categoria (
    cod_categoria int not null auto_increment,
    nome varchar(50) not null,
    
    primary key (cod_categoria)
);

create table tbl_autor (
    cod_autor int not null auto_increment,
    nome varchar(100) not null,
    nacionalidade varchar(50),
    
    primary key (cod_autor)
);

create table tbl_livro (
    cod_livro int not null auto_increment,
    titulo varchar(150) not null,
    isbn varchar(20) not null unique,
    ano_publicacao year,
    qtd_exemplar int not null,
    descricao text,
    cod_categoria int not null,
    cod_editora int not null,
    
    primary key (cod_livro),
    
    foreign key (cod_categoria)
        references tbl_categoria(cod_categoria),
        
    foreign key (cod_editora)
        references tbl_editora(cod_editora)
);

create table tbl_livro_autor (
    cod_livro int not null,
    cod_autor int not null,
    
    primary key (cod_livro, cod_autor),
    
    foreign key (cod_livro)
        references tbl_livro(cod_livro),
        
    foreign key (cod_autor)
        references tbl_autor(cod_autor)
);

create table tbl_reserva (
    cod_reserva int not null auto_increment,
    data_reserva date not null,
    status_reserva varchar(30),
    cod_usuario int not null,
    cod_livro int not null,
    
    primary key (cod_reserva),
    
    foreign key (cod_usuario)
        references tbl_usuario(cod_usuario),
        
    foreign key (cod_livro)
        references tbl_livro(cod_livro)
);

create table tbl_emprestimo (
    cod_emprestimo int not null auto_increment,
    data_emprestimo date not null,
    data_prev_devolucao date not null,
    data_devolucao date,
    cod_usuario int not null,
    cod_funcionario int not null,
    cod_livro int not null,
    
    primary key (cod_emprestimo),
    
    foreign key (cod_usuario)
        references tbl_usuario(cod_usuario),
        
    foreign key (cod_funcionario)
        references tbl_funcionario(cod_funcionario),
        
    foreign key (cod_livro)
        references tbl_livro(cod_livro)
);

create table tbl_multa (
    cod_multa int not null auto_increment,
    valor decimal(10,2) not null,
    motivo varchar(200),
    status_pagamento varchar(30),
    cod_emprestimo int not null,
    
    primary key (cod_multa),
    
    foreign key (cod_emprestimo)
        references tbl_emprestimo(cod_emprestimo)
);


INSERT INTO tbl_categoria (nome) VALUES
('Romance'),
('Ficção Científica'),
('Terror'),
('Programação'),
('História');

INSERT INTO tbl_editora (nome, telefone, email) VALUES
('Companhia das Letras', '1133334444', 'contato@companhia.com'),
('Saraiva', '1144445555', 'atendimento@saraiva.com'),
('Novatec', '1155556666', 'suporte@novatec.com'),
('Intrinseca', '1166667777', 'contato@intrinseca.com'),
('Record', '1177778888', 'atendimento@record.com');


INSERT INTO tbl_autor (nome, nacionalidade) VALUES
('Machado de Assis', 'Brasileira'),
('George Orwell', 'Britânica'),
('Stephen King', 'Americana'),
('Robert Martin', 'Americana'),
('Yuval Noah Harari', 'Israelense');


INSERT INTO tbl_usuario (nome, cpf, telefone, email, endereco) VALUES
('João Silva', '11111111111', '71999990001', 'joao@gmail.com', 'Salvador - BA'),
('Maria Souza', '22222222222', '71999990002', 'maria@gmail.com', 'Feira de Santana - BA'),
('Pedro Santos', '33333333333', '71999990003', 'pedro@gmail.com', 'Lauro de Freitas - BA'),
('Ana Oliveira', '44444444444', '71999990004', 'ana@gmail.com', 'Camaçari - BA'),
('Lucas Costa', '55555555555', '71999990005', 'lucas@gmail.com', 'Salvador - BA');


INSERT INTO tbl_funcionario (nome, cpf, cargo, telefone, data_admissao) VALUES
('Carlos Mendes', '66666666666', 'Bibliotecário', '71988880001', '2022-03-15'),
('Fernanda Lima', '77777777777', 'Atendente', '71988880002', '2023-05-20'),
('Ricardo Alves', '88888888888', 'Bibliotecário', '71988880003', '2021-08-10');


INSERT INTO tbl_livro
(titulo, isbn, ano_publicacao, qtd_exemplar, descricao, cod_categoria, cod_editora)
VALUES
('Dom Casmurro', '9781111111111', 1899, 10, 'Clássico da literatura brasileira.', 1, 1),
('1984', '9782222222222', 1949, 8, 'Distopia política.', 2, 2),
('O Iluminado', '9783333333333', 1977, 5, 'Romance de terror.', 3, 5),
('Clean Code', '9784444444444', 2008, 12, 'Boas práticas de programação.', 4, 3),
('Sapiens', '9785555555555', 2011, 7, 'História da humanidade.', 5, 4);


INSERT INTO tbl_livro_autor (cod_livro, cod_autor) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);


INSERT INTO tbl_reserva
(data_reserva, status_reserva, cod_usuario, cod_livro)
VALUES
('2025-05-01', 'Ativa', 1, 2),
('2025-05-03', 'Concluída', 2, 4),
('2025-05-05', 'Cancelada', 3, 1),
('2025-05-07', 'Ativa', 4, 5),
('2025-05-10', 'Ativa', 5, 3);


INSERT INTO tbl_emprestimo
(data_emprestimo, data_prev_devolucao, data_devolucao,
cod_usuario, cod_funcionario, cod_livro)
VALUES
('2025-05-15', '2025-05-29', '2025-05-28', 1, 1, 4),
('2025-05-20', '2025-06-03', '2025-06-02', 1, 2, 5),
('2025-05-12', '2025-05-26', '2025-05-25', 2, 1, 1),
('2025-05-18', '2025-06-01', NULL, 2, 3, 3),
('2025-05-14', '2025-05-28', '2025-05-27', 3, 2, 4),
('2025-05-22', '2025-06-05', NULL, 3, 1, 5);


INSERT INTO tbl_multa
(valor, motivo, status_pagamento, cod_emprestimo)
VALUES
(5.00, 'Atraso de 1 dia', 'Pendente', 2),
(12.50, 'Atraso de 3 dias', 'Pago', 4),
(20.00, 'Livro devolvido com atraso', 'Pendente', 5);


SELECT *
FROM tbl_usuario;


SELECT titulo, isbn, qtd_exemplar
FROM tbl_livro;


SELECT DISTINCT nacionalidade
FROM tbl_autor;


SELECT
    cod_multa,
    valor,
    valor * 1.10 AS valor_com_acrescimo
FROM tbl_multa;


SELECT *
FROM tbl_livro
WHERE qtd_exemplar > 5;


SELECT *
FROM tbl_livro
WHERE ano_publicacao > 2015
AND qtd_exemplar > 3;


SELECT *
FROM tbl_funcionario
WHERE cargo = 'Bibliotecário'
OR cargo = 'Atendente';


SELECT *
FROM tbl_reserva
WHERE NOT status_reserva = 'Cancelada';


SELECT *
FROM tbl_usuario
WHERE nome LIKE 'João%';

SELECT *
FROM tbl_livro
WHERE ano_publicacao BETWEEN 2010 AND 2020;


SELECT *
FROM tbl_funcionario
WHERE cargo IN ('Bibliotecário', 'Atendente');


SELECT *
FROM tbl_livro
ORDER BY titulo;


SELECT COUNT(*) AS total_usuarios
FROM tbl_usuario;


SELECT AVG(valor) AS media_multas
FROM tbl_multa;


SELECT MAX(valor) AS maior_multa
FROM tbl_multa;


SELECT MIN(valor) AS menor_multa
FROM tbl_multa;

SELECT SUM(valor) AS total_multas
FROM tbl_multa;


SELECT
    u.nome AS usuario,
    l.titulo AS livro,
    e.data_emprestimo
FROM tbl_emprestimo e
INNER JOIN tbl_usuario u
    ON e.cod_usuario = u.cod_usuario
INNER JOIN tbl_livro l
    ON e.cod_livro = l.cod_livro;


SELECT
    u.nome,
    COUNT(*) AS total_emprestimos
FROM tbl_emprestimo e
INNER JOIN tbl_usuario u
    ON e.cod_usuario = u.cod_usuario
GROUP BY u.nome;

SELECT
    u.nome,
    COUNT(*) AS total_emprestimos
FROM tbl_emprestimo e
INNER JOIN tbl_usuario u
    ON e.cod_usuario = u.cod_usuario
GROUP BY u.nome
HAVING COUNT(*) > 2;


SELECT *
FROM tbl_livro
WHERE qtd_exemplar =
(
    SELECT MAX(qtd_exemplar)
    FROM tbl_livro
);


SELECT nome
FROM tbl_usuario

UNION

SELECT nome
FROM tbl_funcionario;


DELIMITER $$

CREATE TRIGGER trg_status_multa
BEFORE INSERT ON tbl_multa
FOR EACH ROW
BEGIN
    SET NEW.status_pagamento = 'Pendente';
END $$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE sp_emprestimos_usuario
(
    IN p_cod_usuario INT
)
BEGIN
    SELECT
        l.titulo,
        e.data_emprestimo,
        e.data_prev_devolucao
    FROM tbl_emprestimo e
    INNER JOIN tbl_livro l
        ON e.cod_livro = l.cod_livro
    WHERE e.cod_usuario = p_cod_usuario;
END $$

DELIMITER ;

CALL sp_emprestimos_usuario(1);
