### Operador relacional in

Se utiliza "in" para averiguar si el valor de un campo está incluido en una lista de valores especificada:

```sql
select * from libros
  where autor in ('Borges','Paenza');
```

Para los valores que no están en la lista se antepone "not":

```sql
select * from libros
  where autor not in ('Borges','Paenza');
```

Los registros cuyo autor es "null" no aparecen en ninguna de las dos consultas. Además, si la lista de "not in" contiene un "null", la consulta no devuelve ningún registro.
