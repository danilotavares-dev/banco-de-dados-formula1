create database db_formula1;
use db_formula1;

create table paises (
	id int unsigned auto_increment primary key,
    nome varchar(50) not null
);

create table equipes (
	sigla char(3) primary key,
    nome varchar(100) not null,
    id_pais int unsigned not null
);

create table pilotos (
	num_piloto int unsigned primary key,
    nome varchar(100) not null,
    id_pais int unsigned not null,
    sigla_equipe char(3) not null
);

create table corridas (
	sigla_gp char(3) primary key,
    nome varchar(60) not null,
    id_pais int unsigned not null,
    qtd_voltas int unsigned not null
);

create table participantes (
	sigla_gp char(3),
    num_piloto int unsigned,
    posicao_largada int unsigned not null,
    primary key (sigla_gp, num_piloto)
);


-- FOREIGN KEYS

alter table equipes add constraint fk_equipes_pais foreign key (id_pais) references paises (id);

alter table pilotos add constraint fk_pilotos_pais foreign key (id_pais) references paises (id);
alter table pilotos add constraint fk_pilotos_equipe foreign key (sigla_equipe) references equipes (sigla);

alter table corridas add constraint fk_corridas_pais foreign key (id_pais) references paises (id);

alter table participantes add constraint fk_participantes_gp foreign key (sigla_gp) references corridas (sigla_gp);
alter table participantes add constraint fk_participantes_num_piloto foreign key (num_piloto) references pilotos (num_piloto);


-- QUERIES DO EXERCICIO.

-- 1.Inserir no mínimo 5 pilotos do Brasil, 3 da Itália e 2 da França. / 2.Popular todas as tabelas.

-- paises
insert into paises (id, nome) values 
(null, 'Brasil'),
(null, 'França'),
(null, 'Itália'),
(null, 'Reino Unido'),
(null, 'Alemanha'),
(null, 'Austrália'),
(null, 'China'),
(null, 'Japão'),
(null, 'Canadá'),
(null, 'Mônaco'),
(null, 'Espanha'),
(null, 'Áustria'),
(null, 'Bélgica'),
(null, 'Hungria'),
(null, 'Países Baixos'),
(null, 'Azerbaijão'),
(null, 'Singapura'),
(null, 'México'),
(null, 'Catar'),
(null, 'Emirados Árabes Unidos'),
(null, 'Estados Unidos');

-- equipes
insert into equipes (sigla, nome, id_pais) values
('AUD', 'Audi F1 Team', 5),
('AML', 'Aston Martin Aramco Formula One Team', 4),
('ALP', 'BWT Alpine F1 Team', 2),
('CAD', 'Cadillac Formula 1 Team', 6),
('FER', 'Scuderia Ferrari HP', 3),
('HAS', 'MoneyGram Haas F1 Team', 6),
('MCL', 'McLaren Mastercard Formula 1 Team', 4),
('MER', 'Mercedes-AMG Petronas F1 Team', 5),
('RBR', 'Oracle Red Bull Racing', 4),
('VCR', 'Visa Cash App Racing Bulls', 3),
('WIL', 'Williams Racing', 4);

-- pilotos
insert into pilotos (num_piloto, nome, id_pais, sigla_equipe) values
(6, 'Nelson Piquet', 1, 'WIL'),
(12, 'Ayrton Senna', 1, 'MCL'),
(5, 'Emerson Fittipaldi', 1, 'MCL'),
(2, 'Rubens Barrichello', 1, 'FER'),
(3, 'Felipe Massa', 1, 'FER'),
(22, 'Danilo Tavares', 1, 'RBR'),

(27, 'Michele Alboreto', 3, 'FER'),
(7, 'Riccardo Patrese', 3, 'WIL'),
(99, 'Antonio Giovinazzi', 3, 'AUD'),

(1, 'Alain Prost', 2, 'FER'),
(10, 'Pierre Gasly', 2, 'ALP');

-- corridas
insert into corridas (sigla_gp, nome, id_pais, qtd_voltas) values
('AUS', 'GP da Austrália', 7, 58),
('CHN', 'GP da China', 8, 56),
('JPN', 'GP do Japão', 9, 53),
('MIA', 'GP de Miami', 6, 57),
('CAN', 'GP do Canadá', 10, 70),
('MON', 'GP de Mônaco', 11, 78),
('BCN', 'GP de Barcelona-Catalunha', 12, 66),
('AUT', 'GP da Áustria', 13, 71),
('GBR', 'GP da Grã-Bretanha', 4, 52),
('BEL', 'GP da Bélgica', 14, 44),
('HUN', 'GP da Hungria', 15, 70),
('NED', 'GP dos Países Baixos', 16, 72),
('ITA', 'GP da Itália', 3, 53),
('MAD', 'GP da Espanha (Madrid)', 12, 56),
('AZE', 'GP do Azerbaijão', 17, 51),
('SGP', 'GP de Singapura', 18, 62),
('USA', 'GP dos EUA', 6, 56),
('MEX', 'GP do México', 19, 71),
('BRA', 'GP de São Paulo', 1, 71),
('LVG', 'GP de Las Vegas', 6, 50),
('QAT', 'GP do Catar', 20, 57),
('ABU', 'GP de Abu Dhabi', 21, 58);

-- participantes
insert into participantes (sigla_gp, num_piloto, posicao_largada) values
('AUS', 12, 1),
('AUS', 1,  2),
('AUS', 27, 3),
('CHN', 1,  1),
('CHN', 10, 2),
('CHN', 12, 3),
('JPN', 27, 1),
('JPN', 12, 2),
('JPN', 1,  3),
('MIA', 10, 1),
('MIA', 1,  2),
('MIA', 12, 3);

-- 3.Listar paises que começam com a letra B e terminam com L.
select nome 
from paises 
where lower(nome) like 'b%' and lower(nome) like '%l';

-- 4.Listar nome dos pilotos de Brasil, França e Itália.
select p.nome
from pilotos p
join paises pa on p.id_pais = pa.id
where pa.nome in ('Brasil', 'França', 'Italia');

-- 5.Listar nome dos pilotos.
select nome from pilotos;

-- 6.listar nome dos GPs e quantidade de voltas.
select c.nome, c.qtd_voltas
from corridas c;

-- 7.Listar o nome dos pilotos e seus países
select p.nome as piloto, pa.nome as pais
from pilotos p 
join paises pa on p.id_pais = pa.id;

-- 8.Inserir 'salário' na tabela pilotos.
alter table pilotos 
add column salario decimal(15, 2) unsigned;

-- 9.Popular o atributo 'salário'.
update pilotos set salario = 50000000.00 where num_piloto = 12;
update pilotos set salario = 40000000.00 where num_piloto = 1;
update pilotos set salario = 45000000.00 where num_piloto = 6;
update pilotos set salario = 30000000.00 where num_piloto = 2;
update pilotos set salario = 35000000.00 where num_piloto = 3;
update pilotos set salario = 25000000.00 where num_piloto = 27;
update pilotos set salario = 20000000.00 where num_piloto = 7;
update pilotos set salario = 15000000.00 where num_piloto = 99;
update pilotos set salario = 38000000.00 where num_piloto = 10;
update pilotos set salario = 28000000.00 where num_piloto = 5;
update pilotos set salario = 100000.00 where num_piloto = 22;

-- 10.Listar nome dos pilotos cujos salários sejam entre 70 e 100 mil.
select nome 
from pilotos 
where salario >= 70000 and salario <= 100000;

-- 11.Retornar a cada id_pais, a mádia salarial dos pilotos.
select id_pais, avg(salario) as media_salario
from pilotos
group by id_pais;

-- 12.Exibir todos os diferentes valores dos salários contidos na tabela pilotos (em ordem crescente de valor)
select salario 
from pilotos  
order by salario asc;


-- CONSULTAS GERAIS
select * from paises;
select * from equipes;
select * from pilotos;
select * from corridas;
select * from participantes;