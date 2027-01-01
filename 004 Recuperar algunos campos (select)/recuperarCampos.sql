use bd1;
go

/************** RECUPERACION DE ALGUNOS CAMPOS ************/

/*Un videoclub que alquila películas en video almacena la información de sus películas en alquiler en
una tabla llamada "peliculas".

1- Elimine la tabla, si existe:
 drop table if exists peliculas;

2- Cree la tabla:
 create table peliculas(
  titulo varchar(20),
  actor varchar(20),
  duracion integer,
  cantidad integer
 );

3- Vea la estructura de la tabla (sp_columns).

4- Ingrese los siguientes registros:
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mision imposible','Tom Cruise',180,3);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mision imposible 2','Tom Cruise',190,2);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mujer bonita','Julia Roberts',118,3);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Elsa y Fred','China Zorrilla',110,2);

5- Realice un "select" mostrando solamente el título y actor de todas las películas

6- Muestre el título y duración de todas las peliculas

7- Muestre el título y la cantidad de copias*/

/************** SOLUCION ************/

drop table if exists peliculas;

create table peliculas(
	 titulo varchar(20),
	 actor varchar(20),
	 duracion integer,
	 cantidad integer
);

go
exec sp_columns peliculas;

go

insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mision imposible','Tom Cruise',180,3);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mision imposible 2','Tom Cruise',190,2);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Mujer bonita','Julia Roberts',118,3);
 insert into peliculas (titulo, actor, duracion, cantidad)
  values ('Elsa y Fred','China Zorrilla',110,2);

select titulo, actor from peliculas;
select titulo, duracion from peliculas;
select titulo, cantidad from peliculas;
