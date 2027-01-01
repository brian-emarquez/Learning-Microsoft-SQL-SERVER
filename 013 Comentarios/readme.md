### Comentarios

Los comentarios aclaran el código y SQL Server los ignora. Hay dos formas:

- `--` comenta hasta el final de la línea.
- `/* ... */` comenta un bloque de una o más líneas.

Trabajamos con la tabla "libros", que almacena los datos de los libros de una librería:

```sql
drop table if exists libros;

create table libros(
  titulo varchar(30),
  autor varchar(20),
  editorial varchar(15)
);
go

insert into libros (titulo,autor,editorial)
  values ('El aleph','Borges','Emece');
```

Mostramos todos los libros y agregamos un comentario de línea:

```sql
select * from libros; -- mostramos los registros de libros
```

Mostramos el título y autor de todos los libros y agregamos un bloque de comentarios:

```sql
select titulo, autor
/* mostramos títulos y
   nombres de los autores */
  from libros;
```
