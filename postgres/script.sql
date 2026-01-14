DROP SCHEMA IF EXISTS techskills cascade;
CREATE SCHEMA IF NOT EXISTS techskills;

-- =======================
-- TABELAS
-- =======================
CREATE TABLE IF NOT EXISTS techskills.clientes(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    email VARCHAR(100),
    data_nasc DATE,
    data_cadastro TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS techskills.enderecos(
    id SERIAL PRIMARY KEY, 
    logradouro VARCHAR(150) NOT NULL,
    cep VARCHAR(8) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(60) NOT NULL,
    complemento VARCHAR(100),
    referencia VARCHAR(200),
    cidade VARCHAR(100) NOT NULL,
    uf VARCHAR(2) NOT NULL
);

CREATE TABLE IF NOT EXISTS techskills.enderecos_cliente(
    client_id INTEGER NOT NULL,
    endereco_id INTEGER NOT NULL,
    tipo VARCHAR(30) NOT NULL CHECK(tipo in ('entrega', 'cobranca')),
    CONSTRAINT pk_enderecos_cliente PRIMARY KEY (client_id, endereco_id),
    CONSTRAINT fk_cliente FOREIGN KEY (client_id)
        REFERENCES techskills.clientes(id),
    CONSTRAINT fk_endereco FOREIGN KEY (endereco_id)
        REFERENCES techskills.enderecos(id)
);

CREATE TABLE IF NOT EXISTS techskills.pedido(
    id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    descricao VARCHAR(500),
    data_pedido TIMESTAMP NOT NULL,
    data_entrega TIMESTAMP NOT NULL,
    CONSTRAINT fk_cliente_pedido FOREIGN KEY (client_id)
        REFERENCES techskills.clientes(id)
);

CREATE TABLE IF NOT EXISTS techskills.itens(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(500),
    valor NUMERIC(10, 2) NOT NULL CHECK(valor >= 0),
    tempo_preparo INTERVAL,
    imagem VARCHAR(200)
);

CREATE TABLE IF NOT EXISTS techskills.item_pedido(
    item_id INTEGER NOT NULL,
    pedido_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK(quantidade > 0),
    CONSTRAINT pk_item_pedido PRIMARY KEY (item_id, pedido_id),
    CONSTRAINT fk_item FOREIGN KEY (item_id)
        REFERENCES techskills.itens(id),
    CONSTRAINT fk_pedidos FOREIGN KEY (pedido_id)
        REFERENCES techskills.pedido(id)
);


-- =======================
-- CLIENTES
-- =======================
INSERT INTO techskills.clientes (nome, cpf, email, data_nasc) VALUES
('Ana Souza', '12345678901', 'ana.souza@email.com', '1990-05-12'),
('Bruno Lima', '23456789012', 'bruno.lima@email.com', '1985-08-22'),
('Carla Ferreira', '34567890123', 'carla.f@email.com', '1992-01-15'),
('Daniel Santos', '45678901234', 'daniel.s@email.com', '1988-03-09'),
('Eduardo Oliveira', '56789012345', 'edu.oliveira@email.com', '1995-07-19'),
('Fernanda Rocha', '67890123456', 'fernanda.r@email.com', '1993-11-02'),
('Gabriel Martins', '78901234567', 'gabriel.m@email.com', '1987-06-25'),
('Helena Alves', '89012345678', 'helena.a@email.com', '1991-09-13'),
('Igor Costa', '90123456789', 'igor.c@email.com', '1994-02-28'),
('Juliana Mendes', '11223344556', 'juliana.m@email.com', '1989-12-05'),
('Lucas Ribeiro', '22334455667', 'lucas.r@email.com', '1996-04-17'),
('Mariana Pinto', '33445566778', 'mariana.p@email.com', '1992-10-30');


-- =======================
-- ENDEREÇOS
-- =======================
INSERT INTO techskills.enderecos (logradouro, cep, numero, bairro, complemento, referencia, cidade, uf) VALUES
('Rua das Flores', '01001000', '100', 'Centro', null, 'Próx. à praça', 'São Paulo', 'SP'),
('Av. Brasil', '22041001', '200', 'Copacabana', null, null, 'Rio de Janeiro', 'RJ'),
('Rua XV de Novembro', '80020010', '150', 'Centro', 'Ap 12', null, 'Curitiba', 'PR'),
('Rua das Palmeiras', '88015000', '80', 'Trindade', null, 'Esquina padaria', 'Florianópolis', 'SC'),
('Av. Independência', '90035010', '345', 'Cidade Baixa', null, null, 'Porto Alegre', 'RS'),
('Rua Bahia', '30160010', '22', 'Savassi', 'Bloco A', 'Shopping perto', 'Belo Horizonte', 'MG'),
('Rua Goiás', '74015010', '50', 'Setor Central', null, null, 'Goiânia', 'GO'),
('Av. Paulista', '01311000', '1000', 'Bela Vista', 'Conjunto 505', null, 'São Paulo', 'SP'),
('Rua Chile', '40020000', '60', 'Centro Histórico', null, 'Teatro próximo', 'Salvador', 'BA'),
('Rua Frei Caneca', '01307000', '25', 'Consolação', null, null, 'São Paulo', 'SP'),
('Rua Pernambuco', '30130010', '88', 'Funcionários', 'Ap 502', null, 'Belo Horizonte', 'MG'),
('Av. Goiás', '74900000', '145', 'Centro', null, 'Mercado Municipal', 'Goiânia', 'GO'),
('Rua João Pessoa', '90010010', '67', 'Centro', null, null, 'Porto Alegre', 'RS'),
('Rua das Laranjeiras', '22240003', '134', 'Laranjeiras', 'Casa 2', null, 'Rio de Janeiro', 'RJ'),
('Rua Ipiranga', '01046010', '222', 'Sé', null, null, 'São Paulo', 'SP'),
('Rua Rio Branco', '69010010', '99', 'Centro', null, null, 'Manaus', 'AM'),
('Av. Afonso Pena', '30130003', '3030', 'Centro', 'Ap 601', 'Próximo praça 7', 'Belo Horizonte', 'MG'),
('Rua da Aurora', '50050000', '150', 'Boa Vista', null, null, 'Recife', 'PE');

-- =======================
-- ENDEREÇOS POR CLIENTE
-- =======================
INSERT INTO techskills.enderecos_cliente VALUES (1, 1, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (1, 2, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (2, 3, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (3, 4, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (3, 5, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (4, 6, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (5, 7, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (5, 8, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (6, 9, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (7, 10, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (7, 11, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (8, 12, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (9, 13, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (10, 14, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (10, 15, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (11, 16, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (12, 17, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (12, 18, 'cobranca');

-- =======================
-- ITENS (CARDÁPIO)
-- =======================
INSERT INTO techskills.itens (nome, descricao, valor, tempo_preparo, imagem) VALUES
('Pizza Margherita', 'Molho de tomate, mussarela e manjericão', 35.00, '00:20:00', 'pizza1.jpg'),
('Pizza Calabresa', 'Calabresa fatiada e cebola', 38.00, '00:25:00', 'pizza2.jpg'),
('Pizza Portuguesa', 'Presunto, ovos, ervilha e cebola', 42.00, '00:30:00', 'pizza3.jpg'),
('Lasanha Bolonhesa', 'Massa com molho à bolonhesa e queijo', 28.00, '00:40:00', 'lasanha.jpg'),
('Hambúrguer Clássico', 'Pão, carne, queijo e alface', 22.00, '00:15:00', 'burger.jpg'),
('Hambúrguer Bacon', 'Com bacon crocante', 25.00, '00:18:00', 'burger_bacon.jpg'),
('Salada Caesar', 'Alface, frango e molho especial', 20.00, '00:10:00', 'salada.jpg'),
('Refrigerante Lata', '350ml', 6.00, '00:02:00', 'refri.jpg'),
('Suco Natural', 'Suco de laranja natural', 8.00, '00:05:00', 'suco.jpg'),
('Água Mineral', '500ml', 4.00, '00:01:00', 'agua.jpg'),
('Sorvete Chocolate', '2 bolas', 12.00, '00:05:00', 'sorvete.jpg'),
('Pastel de Carne', 'Frito, recheado com carne moída', 10.00, '00:08:00', 'pastel.jpg'),
('Coxinha de Frango', 'Frango desfiado e catupiry', 8.00, '00:07:00', 'coxinha.jpg');

-- =======================
-- PEDIDOS AUTOMÁTICOS
-- =======================
DO $$
DECLARE
    i INT;
    cliente INT;
BEGIN
    FOR i IN 1..75 LOOP
        cliente := (1 + (random()*11)::int); -- cliente de 1 a 12
        INSERT INTO techskills.pedido (client_id, descricao, data_pedido, data_entrega)
        VALUES (
            cliente,
            'Pedido número ' || i,
            now() - (i || ' days')::interval,
            now() - (i || ' days')::interval + (random() * interval '1 day') -- adicionado random()
        );
    END LOOP;
END$$;

-- =======================
-- ITENS NOS PEDIDOS (aleatórios)
-- =======================
DO $$
DECLARE
    p RECORD;
    item INT;
    qtd INT;
BEGIN
    FOR p IN SELECT id FROM techskills.pedido LOOP
        -- adicionar de 1 a 3 itens por pedido
        FOR i IN 1..(1 + (random()*2)::int) LOOP
            item := (1 + (random()*12)::int); -- item de 1 a 13
            qtd := 1 + (random()*4)::int;     -- quantidade de 1 a 5
            INSERT INTO techskills.item_pedido (item_id, pedido_id, quantidade)
            VALUES (item, p.id, qtd)
            ON CONFLICT DO NOTHING;
        END LOOP;
    END LOOP;
END$$;

-- ========================================
-- SCRIPT INCREMENTAL DE POPULAÇÃO
-- ========================================

-- =======================
-- NOVOS CLIENTES (24)
-- =======================
INSERT INTO techskills.clientes (nome, cpf, email, data_nasc) VALUES
('Nathalia Gomes', '44556677889', 'nathalia.g@email.com', '1990-11-21'),
('Otávio Nunes', '55667788990', 'otavio.n@email.com', '1987-04-10'),
('Paula Dias', '66778899001', 'paula.d@email.com', '1993-07-08'),
('Ricardo Torres', '77889900112', 'ricardo.t@email.com', '1989-09-17'),
('Sofia Martins', '88990011223', 'sofia.m@email.com', '1996-05-25'),
('Thiago Almeida', '99001122334', 'thiago.a@email.com', '1992-01-02'),
('Ursula Prado', '10111213141', 'ursula.p@email.com', '1991-08-19'),
('Victor Silva', '12131415161', 'victor.s@email.com', '1988-02-14'),
('Wellington Moura', '13141516171', 'wellington.m@email.com', '1990-12-22'),
('Xavier Castro', '14151617181', 'xavier.c@email.com', '1994-06-30'),
('Yasmin Carvalho', '15161718191', 'yasmin.c@email.com', '1995-10-05'),
('Zeca Barbosa', '16171819202', 'zeca.b@email.com', '1993-03-27'),
('Alessandra Pires', '17181920213', 'alessandra.p@email.com', '1991-07-09'),
('Bruno Cardoso', '18192021324', 'bruno.c@email.com', '1986-01-12'),
('Camila Tavares', '19202132435', 'camila.t@email.com', '1994-08-18'),
('Diego Monteiro', '20213243546', 'diego.m@email.com', '1989-11-04'),
('Elisa Ramos', '21232435457', 'elisa.r@email.com', '1997-12-15'),
('Felipe Duarte', '22324354568', 'felipe.d@email.com', '1992-04-06'),
('Giovana Pacheco', '23243545679', 'giovana.p@email.com', '1990-09-11'),
('Henrique Faria', '24354567890', 'henrique.f@email.com', '1988-07-03'),
('Isabela Castro', '25345678901', 'isabela.c@email.com', '1996-01-28'),
('João Pedro Reis', '26356789012', 'joaopedro.r@email.com', '1995-05-19'),
('Karen Duarte', '27367890123', 'karen.d@email.com', '1993-08-07'),
('Leandro Teixeira', '28378901234', 'leandro.t@email.com', '1987-03-13');

-- =======================
-- NOVOS ENDEREÇOS (30)
-- =======================
INSERT INTO techskills.enderecos (logradouro, cep, numero, bairro, complemento, referencia, cidade, uf) VALUES
('Rua das Acácias', '72000001', '101', 'Taguatinga', null, 'Próximo ao mercado', 'Brasília', 'DF'),
('Av. das Nações', '72000002', '202', 'Plano Piloto', null, 'Esquina do parque', 'Brasília', 'DF'),
('Rua Central', '64000001', '303', 'Centro', null, null, 'Teresina', 'PI'),
('Av. Boa Vista', '64000002', '404', 'Boa Vista', null, null, 'Teresina', 'PI'),
('Rua das Hortênsias', '79000001', '505', 'Jardim das Flores', null, 'Próximo à escola', 'Campo Grande', 'MS'),
('Av. Mato Grosso', '79000002', '606', 'Centro', null, null, 'Campo Grande', 'MS'),
('Rua Paraná', '87000001', '707', 'Zona 1', null, null, 'Maringá', 'PR'),
('Av. Colombo', '87000002', '808', 'Zona 7', null, 'Shopping perto', 'Maringá', 'PR'),
('Rua das Oliveiras', '59000001', '909', 'Alecrim', null, null, 'Natal', 'RN'),
('Av. Senador Salgado Filho', '59000002', '111', 'Lagoa Nova', null, null, 'Natal', 'RN'),
('Rua do Sol', '66000001', '222', 'Centro', null, null, 'Belém', 'PA'),
('Av. Nazaré', '66000002', '333', 'Nazaré', null, null, 'Belém', 'PA'),
('Rua Bahia', '49000001', '444', '13 de Julho', null, null, 'Aracaju', 'SE'),
('Av. Beira Mar', '49000002', '555', 'Atalaia', null, null, 'Aracaju', 'SE'),
('Rua Sergipe', '69000001', '666', 'Centro', null, null, 'Boa Vista', 'RR'),
('Av. Venezuela', '69000002', '777', 'São Vicente', null, null, 'Boa Vista', 'RR'),
('Rua Goiás', '77000001', '888', 'Plano Diretor', null, null, 'Palmas', 'TO'),
('Av. JK', '77000002', '999', 'Centro', null, null, 'Palmas', 'TO'),
('Rua Santa Luzia', '58000001', '123', 'Centro', null, null, 'João Pessoa', 'PB'),
('Av. Cabo Branco', '58000002', '234', 'Cabo Branco', null, null, 'João Pessoa', 'PB'),
('Rua Maranhão', '32000001', '345', 'Eldorado', null, null, 'Contagem', 'MG'),
('Av. José Faria da Rocha', '32000002', '456', 'Centro', null, null, 'Contagem', 'MG'),
('Rua Amazonas', '78000001', '567', 'Centro Sul', null, null, 'Cuiabá', 'MT'),
('Av. Getúlio Vargas', '78000002', '678', 'Duque de Caxias', null, null, 'Cuiabá', 'MT'),
('Rua Pernambuco', '65000001', '789', 'Centro', null, null, 'São Luís', 'MA'),
('Av. dos Holandeses', '65000002', '890', 'Calhau', null, null, 'São Luís', 'MA'),
('Rua Espírito Santo', '42000001', '901', 'Centro', null, null, 'Blumenau', 'SC'),
('Av. Beira Rio', '42000002', '123', 'Velha', null, null, 'Blumenau', 'SC'),
('Rua Paraná', '97000001', '234', 'Centro', null, null, 'Santa Maria', 'RS'),
('Av. Medianeira', '97000002', '345', 'Medianeira', null, null, 'Santa Maria', 'RS');

-- =======================
-- RELAÇÃO ENDEREÇOS/CLIENTES
-- =======================
-- Cada cliente novo terá pelo menos um endereço de entrega
-- Alguns terão também um de cobrança
INSERT INTO techskills.enderecos_cliente VALUES (13, 19, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (13, 20, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (14, 21, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (14, 22, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (15, 23, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (16, 24, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (16, 25, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (17, 26, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (18, 27, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (19, 28, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (19, 29, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (20, 30, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (21, 31, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (22, 32, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (23, 33, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (23, 34, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (24, 35, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (25, 36, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (25, 37, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (26, 38, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (27, 39, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (28, 40, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (28, 41, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (29, 42, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (30, 43, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (31, 44, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (32, 45, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (33, 46, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (34, 47, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (34, 48, 'cobranca');


-- =======================
-- NOVOS ITENS (6)
-- =======================
INSERT INTO techskills.itens (nome, descricao, valor, tempo_preparo, imagem) VALUES
('Pizza Quatro Queijos', 'Mussarela, gorgonzola, parmesão e provolone', 45.00, '00:30:00', 'pizza4.jpg'),
('Esfiha de Carne', 'Aberta, com carne temperada', 7.00, '00:07:00', 'esfiha.jpg'),
('Torta de Frango', 'Frango desfiado com creme', 15.00, '00:20:00', 'torta.jpg'),
('Suco de Uva', 'Suco natural de uva', 9.00, '00:05:00', 'suco_uva.jpg'),
('Milkshake Morango', 'Milkshake de morango 400ml', 14.00, '00:06:00', 'milkshake.jpg'),
('Bolo de Chocolate', 'Fatia de bolo com cobertura', 13.00, '00:08:00', 'bolo.jpg');

-- =======================
-- NOVOS PEDIDOS (92)
-- =======================
DO $$
DECLARE
    i INT;
    cliente INT;
BEGIN
    FOR i IN 1..92 LOOP
        cliente := (13 + (random()*23)::int); -- cliente de 13 a 36
        INSERT INTO techskills.pedido (client_id, descricao, data_pedido, data_entrega)
        VALUES (
            cliente,
            'Pedido novo número ' || i,
            now() - (i || ' days')::interval,
            now() - (i || ' days')::interval + (random() * interval '1 day') -- adicionado random()
        );
    END LOOP;
END$$;

-- =======================
-- ITENS NOS NOVOS PEDIDOS
-- =======================
DO $$
DECLARE
    p RECORD;
    item INT;
    qtd INT;
BEGIN
    FOR p IN SELECT id FROM techskills.pedido WHERE id > 75 LOOP
        -- adicionar de 1 a 4 itens por pedido
        FOR i IN 1..(1 + (random()*3)::int) LOOP
            item := (1 + (random()*18)::int); -- item de 1 a 19
            qtd := 1 + (random()*4)::int;     -- quantidade de 1 a 5
            INSERT INTO techskills.item_pedido (item_id, pedido_id, quantidade)
            VALUES (item, p.id, qtd)
            ON CONFLICT DO NOTHING;
        END LOOP;
    END LOOP;
END$$;


-- =======================
-- CLIENTES NOVOS
-- =======================
INSERT INTO techskills.clientes (nome, cpf, email, data_nasc) VALUES
('Jean Mello',      '12345678901', 'jean.mello@email.com', '1990-05-12'),
('Maria Silva',     '23456789012', 'maria.silva@email.com', '1985-09-23'),
('Carlos Pereira',  '34567890123', 'carlos.pereira@email.com', '1992-03-15'),
('Ana Souza',       '45678901234', 'ana.souza@email.com', '1998-11-02'),
('Pedro Oliveira',  '56789012345', 'pedro.oliveira@email.com', '1987-07-29'),
('Fernanda Costa',  '67890123456', 'fernanda.costa@email.com', '1995-01-19'),
('Lucas Almeida',   '78901234567', 'lucas.almeida@email.com', '2000-06-30'),
('Juliana Santos',  '89012345678', 'juliana.santos@email.com', '1993-12-10'),
('Rafael Gomes',    '90123456789', 'rafael.gomes@email.com', '1989-04-07'),
('Beatriz Rocha',   '01234567890', 'beatriz.rocha@email.com', '1997-08-25');
