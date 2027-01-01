### Operador relacional is null

Para recuperar los registros que tienen el valor "null" en un campo se usa "is null":

```sql
select * from libros
  where editorial is null;
```

Para los que no lo tienen, "is not null":

```sql
select * from libros
  where editorial is not null;
```

No se debe usar `editorial = null`: una comparación con "null" nunca es verdadera y la consulta no devuelve registros. Tampoco es lo mismo "null" que una cadena vacía (`''`) o que 0.
