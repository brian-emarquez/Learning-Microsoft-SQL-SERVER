use bd1;
go

/* Null */

 drop table if exists libros;

 create table libros(
  titulo varchar(30) not null,
  autor varchar(30) not null,
  editorial varchar(15) null,
  precio float
 );

go

  insert into libros (titulo,autor,editorial,precio)
  values('El aleph','Borges','Emece',null);

   insert into libros (titulo,autor,editorial,precio)
  values('Alicia en el pais','Lewis Carroll',null,0);

-- "titulo" se definio "not null", no admite valores nulos (genera error):
   insert into libros (titulo,autor,editorial,precio)
  values(null,'Borges','Siglo XXI',25);

   exec sp_columns libros;
   select * from libros;
