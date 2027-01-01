use bd1;
go

/* Valores por defecto (default) */

drop table if exists libros;

create table libros(
  codigo int identity,
  titulo varchar(40),
  autor varchar(30) not null default 'Desconocido',
  editorial varchar(20),
  precio decimal(5,2),
  cantidad tinyint default 0
);

go

-- Omitimos "autor" y "cantidad": se guardan "Desconocido" y 0.
-- "precio" no tiene valor por defecto y admite nulos: se guarda "null".
insert into libros (titulo,editorial)
  values ('Java en 10 minutos','Paidos');

select * from libros;

-- La columna "COLUMN_DEF" muestra el valor por defecto de cada campo:
exec sp_columns libros;

-- Tambien podemos usar la palabra clave "default" en la lista de valores:
insert into libros (titulo,autor,precio,cantidad)
  values ('El gato con botas',default,default,100);

select * from libros;

-- Ingresamos un registro completo con valores por defecto:
insert into libros default values;

select * from libros;

-- "default" solo actua si se omite el campo: un "null" explicito en "autor",
-- definido "not null", genera error:
insert into libros (titulo,autor)
  values ('Alicia en el pais de las maravillas',null);
