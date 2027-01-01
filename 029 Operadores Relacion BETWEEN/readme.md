### Operador relacional between

"between" comprueba si un valor está dentro de un intervalo. Incluye ambos extremos:

```sql
select * from libros
  where precio between 20 and 40;
```

Equivale a:

```sql
select * from libros
  where precio >= 20 and precio <= 40;
```

Para los valores que están fuera del intervalo se antepone "not":

```sql
select * from libros
  where precio not between 20 and 35;
```

Los registros con valor "null" no aparecen en ninguna de las dos consultas.

Con campos de fecha y hora es preferible usar `>=` y `<`, porque "between" solo incluye el último día hasta las 00:00:00.
