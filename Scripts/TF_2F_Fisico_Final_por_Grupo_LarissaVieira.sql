-- -------- < Trabalho Final - Tema 2 - Fisico > --------
--
--                    SCRIPT DE CRIACAO (DDL)
--
-- Data Criacao ...........: 23/06/2024
-- Autor(es) ..............: Larissa de Jesus Vieira, Victor Andreozzi de La Rocque Couto, Maria Luisa Alves Rodrigues, Mateus Bastos dos Santos
-- Banco de Dados .........: MySQL 8.0
-- Base de Dados (nome) ...: TF_2F_larissavieira
--
-- PROJETO => 01 Base de Dados
--         => 19 Tabelas
--         => 4 Perfis (role)
--         => 7 Usuários
--
-- Ultimas Alteracoes
-- ---------------------------------------------------------

-- BASE DE DADOS
CREATE DATABASE
	IF NOT EXISTS TF_2F_larissavieira;
    
USE TF_2F_larissavieira;

-- TABELAS
CREATE TABLE CARGO (
    codCargo DECIMAL(3) NOT NULL,
    nomeCargo VARCHAR(30) NOT NULL,
    salarioPorHora DECIMAL(3) NOT NULL,
    descricao VARCHAR(200),
    CONSTRAINT CARGO_PK PRIMARY KEY (codCargo)
) ENGINE = InnoDB;

CREATE TABLE FORNECEDOR (
    cnpjFornecedor DECIMAL(15) NOT NULL,
    nome VARCHAR(40) NOT NULL,
    telefone DECIMAL(13),
    numero DECIMAL(3),
    rua VARCHAR(30),
    cep DECIMAL(9),
    bairro VARCHAR(30),
    cidade VARCHAR(30),
    uf CHAR(2),
    avaliacao ENUM('1','2','3','4','5') NOT NULL,
    CONSTRAINT FORNECEDOR_PK PRIMARY KEY (cnpjFornecedor)
) ENGINE = InnoDB;

CREATE TABLE CLIENTE (
    cpfCliente DECIMAL(12) NOT NULL,
    nomeCliente VARCHAR(60) NOT NULL,
    tipoPessoa ENUM('Juridica', 'Fisica') NOT NULL,
    cnpj DECIMAL(15),
    indicacao VARCHAR(100),
    rua VARCHAR(30) NOT NULL,
    cep DECIMAL(9) NOT NULL,
    uf CHAR(2) NOT NULL,
    bairro VARCHAR(30) NOT NULL,
    cidade VARCHAR(30) NOT NULL,
    numero DECIMAL(4) NOT NULL,
    CONSTRAINT CLIENTE_PK PRIMARY KEY (cpfCliente)
) ENGINE = InnoDB;

CREATE TABLE COLABORADOR (
    cpf DECIMAL(12) NOT NULL,
    dtNascimento DATE NOT NULL,
    nomeCompleto VARCHAR(60) NOT NULL,
    avaliacao ENUM('1','2','3','4','5') NOT NULL,
    numero DECIMAL(4),
    rua VARCHAR(30),
    bairro VARCHAR(30),
    uf CHAR(2),
    cep DECIMAL(9),
    cidade VARCHAR(30),
    codCargo DECIMAL(3) NOT NULL,
    CONSTRAINT COLABORADOR_PK PRIMARY KEY (cpf),
    CONSTRAINT COLABORADOR_CARGO_FK FOREIGN KEY (codCargo) REFERENCES CARGO (codCargo) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE PRODUTO (
    codProduto VARCHAR(6) NOT NULL,
    nomeProduto VARCHAR(30) NOT NULL,
    notaFiscal DECIMAL(45),
    valor DECIMAL(4),
    dtFornecimento DATE NOT NULL,
    cnpjFornecedor DECIMAL(15) NOT NULL,
    CONSTRAINT PRODUTO_PK PRIMARY KEY (codProduto),
    CONSTRAINT PRODUTO_FORNECEDOR_FK FOREIGN KEY (cnpjFornecedor) REFERENCES FORNECEDOR (cnpjFornecedor) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE ITEMCARDAPIO (
    codItem DECIMAL(4) NOT NULL,
    nomeItem VARCHAR(30) NOT NULL,
    CONSTRAINT ITEMCARDAPIO_PK PRIMARY KEY (codItem)
) ENGINE = InnoDB;

CREATE TABLE CATEGORIA (
    codCategoria DECIMAL(3) NOT NULL,
    nomeCategoria VARCHAR(20) NOT NULL,
    CONSTRAINT CATEGORIA_PK PRIMARY KEY (codCategoria)
) ENGINE = InnoDB;

CREATE TABLE EVENTO (
    codEvento DECIMAL(5) NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    nomeConjuge VARCHAR(60),
    tipoEvento VARCHAR(20) NOT NULL,
    horaInicio TIME NOT NULL,
    dataEvento DATE NOT NULL,
    qtdPessoas DECIMAL(3),
    horasDuracao DECIMAL(2),
    numero DECIMAL(4),
    rua VARCHAR(30),
    bairro VARCHAR(30),
    cidade VARCHAR(30),
    uf CHAR(2),
    CONSTRAINT EVENTO_PK PRIMARY KEY (codEvento)
) ENGINE = InnoDB;

CREATE TABLE INGREDIENTE (
    codIngrediente DECIMAL(4) NOT NULL,
    nomeIngrediente VARCHAR(20) NOT NULL,
    qtdIngrediente VARCHAR(15),
    codProduto VARCHAR(6) NOT NULL,
    CONSTRAINT INGREDIENTE_PK PRIMARY KEY (codIngrediente),
    CONSTRAINT INGREDIENTE_PRODUTO_FK FOREIGN KEY (codProduto) REFERENCES PRODUTO (codProduto) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE FICHADO (
    cpf DECIMAL(12) NOT NULL,
    numCarteiraTrabalho DECIMAL(12) NOT NULL,
    grauEscolaridade VARCHAR(30) NOT NULL,
    CONSTRAINT FICHADO_PK PRIMARY KEY (cpf),
    CONSTRAINT FICHADO_COLABORADOR_FK FOREIGN KEY (cpf) REFERENCES COLABORADOR (cpf) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE telefone (
    cpf DECIMAL(12) NOT NULL,
    telefone DECIMAL(13) NOT NULL,
    CONSTRAINT telefone_PK PRIMARY KEY (cpf, telefone),
    CONSTRAINT telefone_COLABORADOR_FK FOREIGN KEY (cpf) REFERENCES COLABORADOR (cpf)
) ENGINE = InnoDB;

CREATE TABLE telefoneCliente (
    cpfCliente DECIMAL(12) NOT NULL,
    telefoneCliente DECIMAL(13) NOT NULL,
    CONSTRAINT telefoneCliente_PK PRIMARY KEY (cpfCliente, telefoneCliente),
    CONSTRAINT telefoneCliente_CLIENTE_FK FOREIGN KEY (cpfCliente) REFERENCES CLIENTE (cpfCliente)
) ENGINE = InnoDB;

CREATE TABLE nomeProduto (
    cnpjFornecedor DECIMAL(15) NOT NULL,
    nomeProduto VARCHAR(20) NOT NULL,
    CONSTRAINT nomeProduto_FORNECEDOR_FK FOREIGN KEY (cnpjFornecedor) REFERENCES FORNECEDOR (cnpjFornecedor)
) ENGINE = InnoDB;

CREATE TABLE trabalha (
    cpf DECIMAL(12) NOT NULL,
    codEvento DECIMAL(5) NOT NULL,
    horasTrabalhadas DECIMAL(2),
    CONSTRAINT trabalha_COLABORADOR_FK FOREIGN KEY (cpf) REFERENCES COLABORADOR (cpf),
    CONSTRAINT trabalha_EVENTO_FK FOREIGN KEY (codEvento) REFERENCES EVENTO (codEvento)
) ENGINE = InnoDB;

CREATE TABLE fornece (
    codItem DECIMAL(4) NOT NULL,
    codEvento DECIMAL(5) NOT NULL,
    CONSTRAINT fornece_ITEMCARDAPIO_FK FOREIGN KEY (codItem) REFERENCES ITEMCARDAPIO (codItem),
    CONSTRAINT fornece_EVENTO_FK FOREIGN KEY (codEvento) REFERENCES EVENTO (codEvento)
) ENGINE = InnoDB;

CREATE TABLE pertence (
    codItem DECIMAL(4) NOT NULL,
    codCategoria DECIMAL(3) NOT NULL,
    CONSTRAINT pertence_ITEMCARDAPIO_FK FOREIGN KEY (codItem) REFERENCES ITEMCARDAPIO (codItem) ,
    CONSTRAINT pertence_CATEGORIA_FK FOREIGN KEY (codCategoria) REFERENCES CATEGORIA (codCategoria) 
) ENGINE = InnoDB;

CREATE TABLE necessita (
    codIngrediente DECIMAL(4) NOT NULL,
    codItem DECIMAL(4) NOT NULL,
    CONSTRAINT necessita_INGREDIENTE_FK FOREIGN KEY (codIngrediente) REFERENCES INGREDIENTE (codIngrediente) ON DELETE RESTRICT,
    CONSTRAINT necessita_ITEMCARDAPIO_FK FOREIGN KEY (codItem) REFERENCES ITEMCARDAPIO (codItem) 
) ENGINE = InnoDB;

CREATE TABLE precisa (
    codEvento DECIMAL(5) NOT NULL,
    cnpjFornecedor DECIMAL(15) NOT NULL,
    CONSTRAINT precisa_EVENTO_FK FOREIGN KEY (codEvento) REFERENCES EVENTO (codEvento),
    CONSTRAINT precisa_FORNECEDOR_FK FOREIGN KEY (cnpjFornecedor) REFERENCES FORNECEDOR (cnpjFornecedor) ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE CONTRATO (
    codEvento DECIMAL(5) NOT NULL,
    valorTotal DECIMAL(6) NOT NULL,
    modoPagamento VARCHAR(30) NOT NULL,
    numParcelas DECIMAL(2) NOT NULL,
    dataContrato DATE NOT NULL,
    tipoContrato ENUM('salao', 'buffet', 'decoracao', 'salao+buffet', 'salao+decoracao', 'buffet+decoracao', 'salao+buffet+decoracao') NOT NULL,
    descricao VARCHAR(100),
    cpfCliente DECIMAL(12) NOT NULL,
    CONSTRAINT CONTRATO_PK PRIMARY KEY (codEvento),
    CONSTRAINT CONTRATO_EVENTO_FK FOREIGN KEY (codEvento) REFERENCES EVENTO (codEvento) ON DELETE CASCADE,
    CONSTRAINT CONTRATO_CLIENTE_FK FOREIGN KEY (cpfCliente) REFERENCES CLIENTE (cpfCliente)
) ENGINE = InnoDB;