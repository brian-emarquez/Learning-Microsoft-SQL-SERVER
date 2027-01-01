-- Creamos la base de datos "bd1", si todavia no existe.
-- El resto de las lecciones trabaja sobre ella.
if db_id('bd1') is null
  create database bd1;
go

use bd1;
go

-- Borramos la tabla si ya existe:
drop table if exists usuario;
go

create table usuario(
  usuarios varchar(30),
  clave varchar(10)
);
go

-- Vemos las tablas del esquema "dbo" y la estructura de "usuario"
-- mediante procedimientos almacenados:
exec sp_tables @table_owner='dbo';
exec sp_columns usuario;

-- Borramos la tabla:
drop table usuario;
