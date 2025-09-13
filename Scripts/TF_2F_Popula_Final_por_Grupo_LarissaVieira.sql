-- -------- < Trabalho Final - Tema 2 - Popula > --------
--
--                    SCRIPT DE INSERÇÃO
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

-- INSERÇÕES
INSERT INTO CARGO (codCargo, nomeCargo, salarioPorHora, descricao) VALUES
(1, 'Gerente', 7.50, 'Responsável pela gestão geral'),
(2, 'Cozinheiro', 6.50, 'Responsável pela cozinha'),
(3, 'Garçom', 5.51, 'Atende os clientes'),
(4, 'Recepcionista', 5.51, 'Recebe os clientes'),
(5, 'Limpeza', 5.51, 'Responsável pela limpeza'),
(6, 'DJ', 50.00, 'Responsável por selecionar e mixar músicas nos eventos'),
(7, 'Segurança', 6.50, 'Reponsável por fazer a segurança dos estabelecimentos'),
(8, 'Chefe de cozinha', 6.50, 'Reponsável por liderar a cozinha'),
(9, 'Técnico de informática', 6.90, 'Reponsável pela gestão dos sistemas computacionais'),
(10, 'Secretário', 5.51, 'Auxiliar administrativo');

INSERT INTO FORNECEDOR (cnpjFornecedor, nome, telefone, numero, rua, cep, bairro, cidade, uf, avaliacao) VALUES
(12345678901234, 'Alimentos Brasília', 61987654321, 101, 'Rua das Acácias', 12345678, 'Asa Sul', 'Brasília', 'DF', '5'),
(23456789012345, 'Bebidas Capital', 61987654322, 102, 'Avenida das Nações', 23456789, 'Asa Norte', 'Brasília', 'DF', '4'),
(34567890123456, 'Tech Solutions DF', 61987654323, 103, 'Rua da Tecnologia', 34567890, 'Lago Sul', 'Brasília', 'DF', '3'),
(45678901234567, 'Construções Brasília', 61987654324, 104, 'Avenida Central', 45678901, 'Lago Norte', 'Brasília', 'DF', '2'),
(56789012345678, 'Supermercado Central', 61987654325, 105, 'Rua dos Comerciantes', 56789012, 'Sudoeste', 'Brasília', 'DF', '1'),
(67890123456789, 'Móveis Planalto', 61987654326, 106, 'Avenida dos Móveis', 67890123, 'Guará', 'Brasília', 'DF', '5'),
(78901234567890, 'Eletrônicos Brasília', 61987654327, 107, 'Rua dos Eletrônicos', 78901234, 'Águas Claras', 'Brasília', 'DF', '4'),
(89012345678901, 'Moda Capital', 61987654328, 108, 'Avenida da Moda', 89012345, 'Taguatinga', 'Brasília', 'DF', '3'),
(90123456789012, 'Auto Peças DF', 61987654329, 109, 'Rua das Oficinas', 90123456, 'Ceilândia', 'Brasília', 'DF', '2'),
(12345678901235, 'Farmácia Saúde DF', 61987654330, 110, 'Avenida da Saúde', 12345679, 'Núcleo Bandeirante', 'Brasília', 'DF', '1');

INSERT INTO CLIENTE (cpfCliente, nomeCliente, tipoPessoa, cnpj, indicacao, rua, cep, uf, bairro, cidade, numero) VALUES
(123456789012, 'Maria Silva', 'Fisica', NULL, 'Indicação A', 'Rua das Acácias', 12345678, 'DF', 'Asa Sul', 'Brasília', 101),
(234567890123, 'João Pereira', 'Fisica', NULL, 'Indicação B', 'Avenida das Nações', 23456789, 'DF', 'Asa Norte', 'Brasília', 102),
(345678901234, 'Empresa Tech Ltda', 'Juridica', 98765432101234, 'Indicação C', 'Rua da Tecnologia', 34567890, 'DF', 'Lago Sul', 'Brasília', 103),
(456789012345, 'Construções Brasília S/A', 'Juridica', 87654321012345, 'Indicação D', 'Avenida Central', 45678901, 'DF', 'Lago Norte', 'Brasília', 104),
(567890123456, 'Supermercado Central', 'Juridica', 76543210901234, 'Indicação E', 'Rua dos Comerciantes', 56789012, 'DF', 'Sudoeste', 'Brasília', 105),
(678901234567, 'Ana Costa', 'Fisica', NULL, 'Indicação F', 'Avenida dos Móveis', 67890123, 'DF', 'Guará', 'Brasília', 106),
(789012345678, 'Eletrônicos Brasília ME', 'Juridica', 65432109876543, 'Indicação G', 'Rua dos Eletrônicos', 78901234, 'DF', 'Águas Claras', 'Brasília', 107),
(890123456789, 'Carlos Lima', 'Fisica', NULL, 'Indicação H', 'Avenida da Moda', 89012345, 'DF', 'Taguatinga', 'Brasília', 108),
(901234567890, 'Auto Peças DF Ltda', 'Juridica', 54321098765432, 'Indicação I', 'Rua das Oficinas', 90123456, 'DF', 'Ceilândia', 'Brasília', 109),
(123456789013, 'Farmácia Saúde DF', 'Juridica', 43210987654321, 'Indicação J', 'Avenida da Saúde', 12345679, 'DF', 'Núcleo Bandeirante', 'Brasília', 110);

INSERT INTO COLABORADOR (cpf, dtNascimento, nomeCompleto, avaliacao, numero, rua, bairro, uf, cep, cidade, codCargo) VALUES
(987654321001, '1985-05-15', 'Ana Silva', '5', 101, 'Rua das Acácias', 'Asa Sul', 'DF', 12345678, 'Brasília', 1),
(876543210012, '1990-07-22', 'João Pereira', '4', 202, 'Avenida das Nações', 'Asa Norte', 'DF', 23456789, 'Brasília', 2),
(765432109023, '1983-11-05', 'Maria Oliveira', '3', 303, 'Rua da Tecnologia', 'Lago Sul', 'DF', 34567890, 'Brasília', 3),
(654321098034, '1978-03-12', 'Carlos Lima', '2', 404, 'Avenida Central', 'Lago Norte', 'DF', 45678901, 'Brasília', 4),
(543210987045, '1995-09-30', 'Fernanda Costa', '1', 505, 'Rua dos Comerciantes', 'Sudoeste', 'DF', 56789012, 'Brasília', 5),
(432109876056, '1987-02-18', 'Pedro Santos', '5', 606, 'Avenida dos Móveis', 'Guará', 'DF', 67890123, 'Brasília', 6),
(321098765067, '1992-06-14', 'Juliana Almeida', '4', 707, 'Rua dos Eletrônicos', 'Águas Claras', 'DF', 78901234, 'Brasília', 7),
(210987654078, '1980-10-25', 'Lucas Rocha', '3', 808, 'Avenida da Moda', 'Taguatinga', 'DF', 89012345, 'Brasília', 8),
(109876543089, '1985-12-01', 'Patrícia Gomes', '2', 909, 'Rua das Oficinas', 'Ceilândia', 'DF', 90123456, 'Brasília', 9),
(198765432100, '1993-04-08', 'Ricardo Silva', '1', 110, 'Avenida da Saúde', 'Núcleo Bandeirante', 'DF', 12345679, 'Brasília', 10);

INSERT INTO PRODUTO (codProduto, nomeProduto, notaFiscal, valor, dtFornecimento, cnpjFornecedor) VALUES
('P001', 'Arroz', 123456789012345, 5.50, '2024-01-10', 12345678901234),
('P002', 'Feijão', 234567890123456, 4.20, '2024-01-12', 23456789012345),
('P003', 'Açúcar', 345678901234567, 3.80, '2024-01-15', 34567890123456),
('P004', 'Café', 456789012345678, 10.00, '2024-01-18', 45678901234567),
('P005', 'Macarrão', 567890123456789, 2.50, '2024-01-20', 56789012345678),
('P006', 'Óleo de Soja', 678901234567890, 7.00, '2024-01-22', 67890123456789),
('P007', 'Leite', 789012345678901, 4.00, '2024-01-25', 78901234567890),
('P008', 'Farinha de Trigo', 890123456789012, 3.30, '2024-01-27', 89012345678901),
('P009', 'Sal', 901234567890123, 1.20, '2024-01-30', 90123456789012),
('P010', 'Manteiga', 112345678901234, 8.50, '2024-02-02', 12345678901235);

INSERT INTO ITEMCARDAPIO (codItem, nomeItem) VALUES
(1001, 'Hambúrguer Clássico'),
(1002, 'Pizza Margherita'),
(1003, 'Salada Caesar'),
(1004, 'Sopa de Legumes'),
(1005, 'Spaghetti à Bolonhesa'),
(1006, 'Lasanha de Carne'),
(1007, 'Filé de Frango Grelhado'),
(1008, 'Batata Frita'),
(1009, 'Torta de Maçã'),
(1010, 'Costela bovina');

INSERT INTO CATEGORIA (codCategoria, nomeCategoria) VALUES
(1, 'Descartáveis'),
(2, 'Bebidas'),
(3, 'Sobremesas'),
(4, 'Entradas'),
(5, 'Pratos Principais'),
(6, 'Saladas'),
(7, 'Sanduíches'),
(8, 'Sopas'),
(9, 'Massas'),
(10, 'Aperitivos');

INSERT INTO EVENTO (codEvento, descricao, nomeConjuge, tipoEvento, horaInicio, dataEvento, qtdPessoas, horasDuracao, numero, rua, bairro, cidade, uf) VALUES
(1, 'Casamento de João e Maria', 'Maria Silva', 'Casamento', '18:00:00', '2024-07-01', 100, 6, 101, 'Rua das Flores', 'Centro', 'Brasília', 'DF'),
(2, 'Aniversário de 50 anos', NULL, 'Aniversário', '20:00:00', '2024-08-15', 50, 4, 202, 'Avenida Principal', 'Asa Norte', 'Brasília', 'DF'),
(3, 'Conferência de Tecnologia', NULL, 'Conferência', '09:00:00', '2024-09-10', 200, 8, 303, 'Rua da Inovação', 'Sudoeste', 'Brasília', 'DF'),
(4, 'Festa de Reveillon', NULL, 'Festa', '22:00:00', '2024-12-31', 300, 5, 404, 'Avenida da Paz', 'Lago Sul', 'Brasília', 'DF'),
(5, 'Evento Corporativo', NULL, 'Evento Corporativo', '13:00:00', '2024-10-20', 150, 7, 505, 'Rua dos Negócios', 'Taguatinga', 'Brasília', 'DF'),
(6, 'Batizado', 'Pedro Santos', 'Batizado', '11:00:00', '2024-07-10', 50, 3, 606, 'Avenida das Águas', 'Águas Claras', 'Brasília', 'DF'),
(7, 'Workshop de Gastronomia', NULL, 'Workshop', '14:30:00', '2024-09-05', 80, 4, 707, 'Rua dos Chefs', 'Guará', 'Brasília', 'DF'),
(8, 'Feira de Empreendedorismo', NULL, 'Feira', '10:00:00', '2024-11-15', 500, 10, 808, 'Avenida Empresarial', 'Ceilândia', 'Brasília', 'DF'),
(9, 'Palestra de Educação Financeira', NULL, 'Palestra', '19:30:00', '2024-10-05', 120, 2, 909, 'Rua do Saber', 'Núcleo Bandeirante', 'Brasília', 'DF'),
(10, 'Show de Música ao Vivo', NULL, 'Show', '21:00:00', '2024-08-25', 200, 3, 1010, 'Avenida dos Artistas', 'Lago Norte', 'Brasília', 'DF');

INSERT INTO INGREDIENTE (codIngrediente, nomeIngrediente, qtdIngrediente, codProduto) VALUES
(1, 'Grãos de Arroz', '500g', 'P001'),
(2, 'Feijão Preto', '300g', 'P002'),
(3, 'Açúcar Refinado', '1kg', 'P003'),
(4, 'Café em Grãos', '250g', 'P004'),
(5, 'Macarrão Espaguete', '500g', 'P005'),
(6, 'Óleo de Soja', '500ml', 'P006'),
(7, 'Leite Integral', '1 litro', 'P007'),
(8, 'Farinha de Trigo', '1kg', 'P008'),
(9, 'Sal Refinado', '500g', 'P009'),
(10, 'Manteiga sem Sal', '200g', 'P010');

INSERT INTO FICHADO (cpf, numCarteiraTrabalho, grauEscolaridade) VALUES
(987654321001, 98765432101, 'Ensino Médio Completo'),
(876543210012, 87654321012, 'Ensino Superior Completo'),
(765432109023, 76543210923, 'Ensino Técnico'),
(654321098034, 65432109834, 'Ensino Médio Incompleto'),
(543210987045, 54321098745, 'Ensino Superior Completo'),
(432109876056, 43210987656, 'Ensino Fundamental Completo'),
(321098765067, 32109876567, 'Ensino Médio Completo'),
(210987654078, 21098765478, 'Ensino Superior Incompleto'),
(109876543089, 10987654389, 'Ensino Técnico'),
(198765432100, 21098765432, 'Ensino Médio Completo');

INSERT INTO telefone (cpf, telefone) VALUES
(987654321001, 6136818353),
(876543210012, 6124716725),
(765432109023, 6125518551),
(654321098034, 6134628471),
(543210987045, 6131835535),
(432109876056, 6131463247),
(321098765067, 6122402298),
(210987654078, 6124661116),
(109876543089, 6124988945),
(198765432100, 6137448427);

INSERT INTO telefoneCliente (cpfCliente, telefoneCliente) VALUES
(123456789012, 6134965322),
(234567890123, 6124879332),
(345678901234, 6121516636),
(456789012345, 6120830244),
(567890123456, 6135035155),
(678901234567, 6120361268),
(789012345678, 6124582276),
(890123456789, 6125764351),
(901234567890, 6134171682),
(123456789013, 6127347214);

INSERT INTO nomeProduto (cnpjFornecedor, nomeProduto) VALUES
(12345678901234, 'Arroz'),
(23456789012345, 'Feijão'),
(34567890123456, 'Açúcar'),
(45678901234567, 'Café'),
(56789012345678, 'Macarrão'),
(67890123456789, 'Óleo de Soja'),
(78901234567890, 'Leite'),
(89012345678901, 'Farinha de Trigo'),
(90123456789012, 'Sal'),
(12345678901235, 'Manteiga');

INSERT INTO trabalha (cpf, codEvento, horasTrabalhadas) VALUES
(987654321001, 1, 6),
(876543210012, 2, 4),
(765432109023, 3, 8),
(654321098034, 4, 5),
(543210987045, 5, 7),
(432109876056, 6, 3),
(321098765067, 7, 4),
(210987654078, 8, 10),
(109876543089, 9, 2),
(198765432100, 10, 3);

INSERT INTO fornece (codItem, codEvento) VALUES
(1001, 1),
(1002, 2),
(1003, 3),
(1004, 4),
(1005, 5),
(1006, 6),
(1007, 7),
(1008, 8),
(1009, 9),
(1010, 10);

INSERT INTO pertence (codItem, codCategoria) VALUES
(1001, 5), 
(1002, 5), 
(1003, 6), 
(1004, 8), 
(1005, 9), 
(1006, 5), 
(1007, 7), 
(1008, 4), 
(1009, 3), 
(1010, 5); 

INSERT INTO necessita (codIngrediente, codItem) VALUES
(10, 1001),
(2, 1002), 
(3, 1003), 
(4, 1004), 
(5, 1005), 
(6, 1006), 
(7, 1007), 
(8, 1008), 
(3, 1009), 
(10, 1010);

INSERT INTO precisa (codEvento, cnpjFornecedor) VALUES
(1, 12345678901234), 
(2, 23456789012345), 
(3, 34567890123456), 
(4, 45678901234567), 
(5, 56789012345678), 
(6, 67890123456789), 
(7, 78901234567890), 
(8, 89012345678901), 
(9, 90123456789012), 
(10, 12345678901235);

INSERT INTO CONTRATO (codEvento, valorTotal, modoPagamento, numParcelas, dataContrato, tipoContrato, descricao, cpfCliente) VALUES
(1, 15000.00, 'À vista', 1, '2024-06-20', 'salao+buffet+decoracao', 'Contrato para o casamento de João e Maria', 123456789012),
(2, 5000.00, 'Parcelado', 3, '2024-06-21', 'salao', 'Contrato para o aniversário de 50 anos', 234567890123),
(3, 10000.00, 'À vista', 1, '2024-06-22', 'salao', 'Contrato para a conferência de tecnologia', 345678901234),
(4, 8000.00, 'À vista', 1, '2024-06-23', 'salao+decoracao', 'Contrato para a festa de Reveillon', 456789012345),
(5, 12000.00, 'Parcelado', 2, '2024-06-24', 'buffet', 'Contrato para o evento corporativo', 567890123456),
(6, 3000.00, 'Parcelado', 1, '2024-06-25', 'salao', 'Contrato para o batizado', 678901234567),
(7, 4000.00, 'À vista', 1, '2024-06-26', 'salao+buffet', 'Contrato para o workshop de gastronomia', 789012345678),
(8, 15000.00, 'À vista', 1, '2024-06-27', 'salao+decoracao', 'Contrato para a feira de empreendedorismo', 890123456789),
(9, 2000.00, 'À vista', 1, '2024-06-28', 'salao', 'Contrato para a palestra de educação financeira', 901234567890),
(10, 6000.00, 'Parcelado', 2, '2024-06-29', 'salao', 'Contrato para o show de música ao vivo', 123456789013);

