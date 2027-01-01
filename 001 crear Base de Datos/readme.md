### Crear base de datos

Creamos la base de datos `bd1`, que usan todas las lecciones, solo si todavía no existe:

```sql
if db_id('bd1') is null
  create database bd1;
go

use bd1;
go
```

Creamos una tabla:

```sql
drop table if exists usuario;

create table usuario(
  usuarios varchar(30),
  clave varchar(10)
);
```

`drop table if exists` está disponible desde SQL Server 2016. En código anterior verá la forma equivalente:

```sql
if object_id('usuario') is not null
  drop table usuario;
```

**Procedimientos almacenados**

Estructura de una tabla y lista de tablas del esquema `dbo`:

```sql
exec sp_columns usuario;
exec sp_tables @table_owner='dbo';
```

> Las claves se guardan aquí como texto para simplificar los ejercicios. En una aplicación real nunca se almacenan así: se guarda un hash con sal.
