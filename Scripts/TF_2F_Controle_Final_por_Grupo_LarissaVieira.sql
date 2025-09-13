-- -------- < Trabalho Final - Tema 2 - Controle > --------
--
--                    SCRIPT DE CONTROLE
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

USE TF_2F_larissavieira;


CREATE ROLE 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.EVENTO TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.fornece TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.ITEMCARDAPIO TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.necessita TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.INGREDIENTE TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.pertence TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.CATEGORIA TO 'role_chefcozinha';
GRANT SELECT ON TF_2F_larissavieira.trabalha TO 'role_chefcozinha';

GRANT UPDATE ON TF_2F_larissavieira.CATEGORIA TO 'role_chefcozinha';
GRANT UPDATE ON TF_2F_larissavieira.necessita TO 'role_chefcozinha';
GRANT UPDATE ON TF_2F_larissavieira.pertence TO 'role_chefcozinha';
GRANT UPDATE ON TF_2F_larissavieira.ITEMCARDAPIO TO 'role_chefcozinha';

GRANT INSERT ON TF_2F_larissavieira.ITEMCARDAPIO TO 'role_chefcozinha';
GRANT INSERT ON TF_2F_larissavieira.pertence TO 'role_chefcozinha';
GRANT INSERT ON TF_2F_larissavieira.necessita TO 'role_chefcozinha';
GRANT INSERT ON TF_2F_larissavieira.PRODUTO TO 'role_chefcozinha';


CREATE ROLE 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.CARGO TO 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.COLABORADOR TO 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.FICHADO TO 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.telefone TO 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.EVENTO TO 'role_colaborador';
GRANT SELECT ON TF_2F_larissavieira.trabalha TO 'role_colaborador';


CREATE ROLE 'role_admin';
GRANT ALL PRIVILEGES ON TF_2F_larissavieira.* TO 'role_admin';


CREATE ROLE 'role_cliente';
GRANT SELECT ON TF_2F_larissavieira.CONTRATO TO 'role_cliente';
GRANT SELECT ON TF_2F_larissavieira.EVENTO TO 'role_cliente';
GRANT SELECT ON TF_2F_larissavieira.ITEMCARDAPIO TO 'role_cliente';
GRANT SELECT ON TF_2F_larissavieira.CATEGORIA TO 'role_cliente';
GRANT SELECT ON TF_2F_larissavieira.fornece TO 'role_cliente';

GRANT UPDATE ON TF_2F_larissavieira.CONTRATO TO 'role_cliente';
GRANT UPDATE ON TF_2F_larissavieira.fornece TO 'role_cliente';
GRANT UPDATE ON TF_2F_larissavieira.EVENTO TO 'role_cliente';

GRANT INSERT ON TF_2F_larissavieira.CONTRATO TO 'role_cliente';
GRANT INSERT ON TF_2F_larissavieira.fornece TO 'role_cliente';
GRANT INSERT ON TF_2F_larissavieira.EVENTO TO 'role_cliente';


CREATE USER 'MariaOliveira'@'chef' IDENTIFIED BY 'chef_password1';
CREATE USER 'AnaCosta'@'chef' IDENTIFIED BY 'chef_password2';


CREATE USER 'maria'@'admin' IDENTIFIED BY 'admin_password1';
CREATE USER 'lari'@'admin' IDENTIFIED BY 'admin_password2';


CREATE USER 'AnaPereira'@'cliente' IDENTIFIED BY 'cliente_password1';
CREATE USER 'JoãoSilva'@'cliente' IDENTIFIED BY 'cliente_passwor2d';

CREATE USER 'PatriciaGomes'@'colaborador' IDENTIFIED BY 'colaborador_password1';


GRANT 'role_chefcozinha' TO 'MariaOliveira'@'chef';
GRANT 'role_chefcozinha' TO 'AnaCosta'@'chef';

GRANT 'role_colaborador' TO 'PatriciaGomes'@'colaborador';

GRANT 'role_admin' TO 'maria'@'admin';
GRANT 'role_admin' TO 'lari'@'admin';

GRANT 'role_cliente' TO 'AnaPereira'@'cliente';
GRANT 'role_cliente' TO 'JoãoSilva'@'cliente';



-- FLUSH PRIVILEGES;





