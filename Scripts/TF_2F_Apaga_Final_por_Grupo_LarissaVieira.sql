-- -------- < Trabalho Final - Tema 2 - Apaga > --------
--
--                    SCRIPT APAGA (DDL)
--
-- Data Criacao ...........: 24/06/2024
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
USE TF_2F_larissavieira;

-- TABELAS
DROP TABLE IF EXISTS precisa;
DROP TABLE IF EXISTS pertence;
DROP TABLE IF EXISTS fornece;
DROP TABLE IF EXISTS trabalha;
DROP TABLE IF EXISTS necessita;
DROP TABLE IF EXISTS nomeProduto;
DROP TABLE IF EXISTS telefoneCliente;
DROP TABLE IF EXISTS telefone;
DROP TABLE IF EXISTS CONTRATO;
DROP TABLE IF EXISTS FICHADO;
DROP TABLE IF EXISTS INGREDIENTE;
DROP TABLE IF EXISTS EVENTO;
DROP TABLE IF EXISTS CATEGORIA;
DROP TABLE IF EXISTS ITEMCARDAPIO;
DROP TABLE IF EXISTS PRODUTO;
DROP TABLE IF EXISTS COLABORADOR;
DROP TABLE IF EXISTS CLIENTE;
DROP TABLE IF EXISTS FORNECEDOR;
DROP TABLE IF EXISTS CARGO;

DROP USER IF EXISTS 'MariaOliveira'@'chef';
DROP USER IF EXISTS 'AnaCosta'@'chef';
DROP USER IF EXISTS 'maria'@'admin';
DROP USER IF EXISTS 'lari'@'admin';
DROP USER IF EXISTS 'AnaPereira'@'cliente';
DROP USER IF EXISTS 'JoãoSilva'@'cliente';
DROP USER IF EXISTS 'PatriciaGomes'@'colaborador';
DROP ROLE IF EXISTS 'role_chefcozinha';
DROP ROLE IF EXISTS 'role_colaborador';
DROP ROLE IF EXISTS 'role_admin';
DROP ROLE IF EXISTS 'role_cliente';