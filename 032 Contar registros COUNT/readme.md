### Contar registros (count)

"count(*)" cuenta los registros de una tabla, incluidos los que tienen valores nulos:

```sql
select count(*)
  from libros;
```

Se puede combinar con "where":

```sql
select count(*)
  from libros
  where editorial='Planeta';
```

"count(CAMPO)" cuenta solo los registros cuyo valor en ese campo no es nulo:

```sql
select count(precio)
  from libros;
```

"count" retorna un "int". Si la cantidad puede superar ese rango se usa "count_big", que se ve en la lección siguiente.
