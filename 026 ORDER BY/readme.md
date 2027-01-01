## ORDER BY

La sintaxis básica es la siguiente:

```sql
 select * from NOMBRETABLA
  order by CAMPO;
```

```sql
select * from libros
 order by titulo;
```

Por defecto el orden es ascendente ("asc"); para el descendente se usa "desc". Se puede ordenar por varios campos, cada uno en su sentido:

```sql
select * from libros
 order by titulo asc, editorial desc;
```

También se puede indicar la posición de la columna en la lista de selección, aunque es preferible usar el nombre: la consulta cambia de significado si se modifica la lista.

```sql
select titulo,autor,precio
 from libros
 order by 3; -- ordena por precio
```

Sin "order by", SQL Server no garantiza ningún orden.
