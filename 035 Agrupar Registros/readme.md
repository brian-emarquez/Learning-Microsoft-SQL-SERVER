### Agrupar registros (group by)

Las funciones de agregado solas producen un valor de resumen para todos los registros de un campo. Con la cláusula "group by" generamos un valor de resumen por cada grupo.

Si queremos saber la cantidad de libros de cada editorial, podríamos repetir una consulta por editorial:

```sql
select count(*) from libros
  where editorial='Planeta';
```

Con "group by" lo obtenemos en una sola:

```sql
select editorial, count(*)
  from libros
  group by editorial;
```

Todo campo de la lista de selección que no esté dentro de una función de agregado debe figurar en el "group by". Los valores "null" forman un grupo propio.

El "where" filtra los registros antes de agrupar:

```sql
select editorial, count(*)
  from libros
  where precio<30
  group by editorial;
```

"group by all" también muestra los grupos sin registros que cumplan el "where", pero está obsoleto. La alternativa es contar con una condición:

```sql
select editorial, count(case when precio<30 then 1 end)
  from libros
  group by editorial;
```
