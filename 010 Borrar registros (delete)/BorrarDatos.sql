use bd1;
go

drop table if exists usuarios;

create table usuarios(
  nombre varchar(30),
  clave varchar(10)
);

go

insert into usuarios (nombre,clave)
  values ('Marcelo','River');
insert into usuarios (nombre,clave)
  values ('Susana','chapita');
insert into usuarios (nombre,clave)
  values ('CarlosFuentes','Boca');
insert into usuarios (nombre,clave)
  values ('FedericoLopez','Boca');

select * from usuarios;

-- Buena practica: antes de un "delete", ejecute un "select" con el mismo "where"
-- para comprobar que registros se van a borrar.

-- Eliminamos el registro cuyo nombre de usuario es "Marcelo"
delete from usuarios where nombre = 'Marcelo';

-- Intentamos eliminarlo nuevamente (no se borra registro)
-- No es un error: el mensaje indica "0 filas afectadas"
delete from usuarios where nombre = 'Marcelo';

-- Eliminamos todos los registros cuya clave es 'Boca'

delete from usuarios where clave = 'Boca';
select * from usuarios;

-- Eliminemos todos los registros (sin "where" se vacia la tabla)
delete from usuarios;
select * from usuarios;
