/*
BASE DE DATOS DE PRUEBA: MAESTRO / DETALLE

Atencion: el script borra y vuelve a crear las tablas Clientes y Facturas.

Los tipos de "NoFactura" y "Total" se mantienen porque el proyecto de C#
(MestroDetalle1.rar) se genero a partir de ellos. En un diseno nuevo use
"int" para NoFactura y "decimal(10,2)" para Total.
*/

if db_id('MaestroDetalle') is null
  create database MaestroDetalle;
go

use MaestroDetalle;
go

-- Primero la tabla detalle, porque su clave foranea depende de la tabla maestra:
drop table if exists Facturas;
drop table if exists Clientes;
go

create table Clientes (
  IDCliente int identity(1,1) primary key,
  Nombre varchar(50),
  Apellido varchar(50),
  Sexo bit
);

create table Facturas (
  IDFactura int identity(1,1) primary key,
  Fecha datetime,
  NoFactura numeric(18,2),
  Total nvarchar(10),
  idCliente int
);
go

-- Relacion entre tablas: cada factura pertenece a un cliente existente
alter table Facturas
  add constraint FK_Facturas_Clientes
  foreign key (idCliente) references Clientes(IDCliente);
go

insert into Clientes (Nombre, Apellido, Sexo)
  values ('brian', 'marquez', 1);
insert into Clientes (Nombre, Apellido, Sexo)
  values ('fabiola', 'chavez', 0);

-- El formato 'aaaammdd' no depende del idioma de la sesion:
insert into Facturas (Fecha, NoFactura, Total, idCliente)
  values ('20240216', 1, '2000', 1);
insert into Facturas (Fecha, NoFactura, Total, idCliente)
  values ('20240215', 2, '3000', 2);

-- Consultas de prueba
select * from Clientes;
select * from Facturas;
select * from Facturas where idCliente = 2;

-- Cada factura junto con los datos de su cliente:
select f.IDFactura, f.Fecha, f.Total, c.Nombre, c.Apellido
  from Facturas as f
  join Clientes as c on c.IDCliente = f.idCliente;
