--Criação de tabelas se, restroções

Create table paciente (
id_pac			int,
nome_pac		varchar(100),
tel_pac			numeric(10),
data_nasc_pac	date
);

create table medicos(
id_med	int,
nome_med varchar(100),
especialidade_med varchar(100)
);

create table consultas(
id_cons		int,
data_cons	date,
valor_cons	numeric(7,2),
id_med		int
);

--Criar as alterações
--Criar restrições do tipo primary key e foreing key
alter table paciente add constraint pk_id_pac primary key (id_pac);

--Campos nulos
alter table paciente alter column nome_pac set not null;

--primary table medicos
alter table medicos add constraint pk_id_med primary key (id_med);

--foreign key na tabela consultas
alter table consultas add constraint fk_id_med foreign key (id_med)
references medicos (id_med);
alter table consultas add column id_pac int;
alter table consultas add constraint fk_id_pac foreign key (id_pac)
references paciente (id_pac);

--renomear o nome da tabela paciente para pacientes
alter table paciente rename to pacientes;

select * from pacientes;

--exclusão coluna 
alter table pacientes drop column tel_pac;
select * from pacientes;

--exclusão de restrição
alter table consultas drop constraint fk_id_med;


--exclusão de tabela
drop table pacientes cascade;
drop table medicos, consultas cascade;






















