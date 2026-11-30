-- PEDIDOS(NUMERO, DATA, CODCLIENTE,  CEP,  TOTAL_PEDIDO)
-- CLIENTES(CODCLIENTE, NOME, CEP, TELEFONE,  CPF_CNPJ, INSC_EST)
-- CEPS(CEP, CODENDERECO, CODCIDADE)
-- ENDERECOS(CODENDERECO, RUA)
-- CIDADES(CODCIDADE, MUNICIPIO, UF)
-- ITENS_PEDIDO(NUMPEDIDO, CODITEM, QUANTIDADE, PRECO_UNIT, TOTAL_ITEM)
-- ITENS(CODITEM, DESCRICAO, PRECO_UNIT)

-- COMANDO DE EXCLUSÃO DE TABELAS
DROP TABLE IF EXISTS enderecos CASCADE;
CREATE TABLE enderecos (
	-- codendereco int NOT NULL PRIMARY KEY, 
	-- codendereco serial NOT NULL PRIMARY KEY DEFAULT nextval('enderecos_codendereco_seq')
	codendereco int NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	rua varchar(100) NOT NULL
);

DROP TABLE IF EXISTS cidades CASCADE;
CREATE TABLE cidades (
	codcidade int NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	cidade varchar(100) NOT NULL, 
	uf char(2) NOT NULL CHECK (uf IN ('PR', 'SC', 'RS'))
);

DROP TABLE IF EXISTS itens CASCADE;
CREATE TABLE itens (
	coditem int NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	descricao varchar(100) NOT NULL, 
	precounit numeric(10,2) NOT NULL DEFAULT 0 CHECK (precounit >= 0)
);

DROP TABLE IF EXISTS ceps CASCADE;
CREATE TABLE ceps(
	cep char(8) NOT NULL PRIMARY KEY,
	codendereco int NOT NULL, -- REFERENCES enderecos(codendereco)
	codcidade int NOT NULL,
	CONSTRAINT fk_ceps_enderecos FOREIGN KEY(codendereco)
	   REFERENCES enderecos(codendereco),
	CONSTRAINT fk_ceps_cidades FOREIGN KEY(codcidade)
	   REFERENCES cidades(codcidade)
);

DROP TABLE IF EXISTS clientes CASCADE;
CREATE TABLE clientes (
	codcliente int NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY, 
	nome varchar(100) CONSTRAINT nn_nome NOT NULL, 
	cep char(8) CONSTRAINT nn_cep NOT NULL, 
	telefone char(11),  
	cpf_cnpj char(14) CONSTRAINT nn_cpfcnpj NOT NULL 
	                  CONSTRAINT uk_cpfcnpj UNIQUE, 
	insc_est char(15),
	CONSTRAINT fk_clientes_ceps FOREIGN KEY(cep) REFERENCES ceps(cep)
);

-- PEDIDOS(NUMERO, DATA, CODCLIENTE,  CEP,  TOTAL_PEDIDO)
DROP TABLE IF EXISTS pedidos CASCADE;
CREATE TABLE pedidos(
	numero int CONSTRAINT nn_numero NOT NULL 
	           CONSTRAINT pk_pedidos PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	data date CONSTRAINT nn_data NOT NULL,
	codcliente int CONSTRAINT nn_codcliente NOT NULL,
	cep char(8) CONSTRAINT nn_cep NOT NULL,
	total_pedido numeric(15,2),
	CONSTRAINT fk_pedidos_clientes FOREIGN KEY(codcliente)
	           REFERENCES clientes(codcliente),
	CONSTRAINT fk_pedidos_ceps FOREIGN KEY(cep) REFERENCES ceps(cep)
);

-- ITENS_PEDIDO(NUMPEDIDO, CODITEM, QUANTIDADE, PRECO_UNIT, TOTAL_ITEM)
-- com chave primária composta
DROP TABLE IF EXISTS itens_pedido CASCADE;
CREATE TABLE itens_pedido (
	numpedido int CONSTRAINT nn_numero NOT NULL,
	coditem int CONSTRAINT nn_coditem NOT NULL,
	qtde float CONSTRAINT nn_qtde NOT NULL 
	           CONSTRAINT ck_qtde CHECK (qtde > 0),
	preco_unit numeric(10,2) CONSTRAINT nn_preco_unit NOT NULL
	           CONSTRAINT ck_preco_unit CHECK(preco_unit > 0),
	total_item numeric(15,2) CONSTRAINT nn_total_item NOT NULL
	           CONSTRAINT ck_total_item CHECK(total_item > 0),
	CONSTRAINT pk_itens_pedido PRIMARY KEY(numpedido,coditem),
	CONSTRAINT fk_ip_pedidos FOREIGN KEY(numpedido)
	           REFERENCES pedidos(numero),
    CONSTRAINT fk_ip_itens FOREIGN KEY(coditem) 
	           REFERENCES itens(coditem)
);

DROP TABLE IF EXISTS vendedores CASCADE;
CREATE TABLE vendedores(
	id int NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	nome varchar(100) NOT NULL
);