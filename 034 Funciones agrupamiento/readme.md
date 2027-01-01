### Funciones de agrupamiento (count, sum, min, max, avg)

Se pueden usar en una instrucción "select" y combinarlas con la cláusula "group by".

Todas estas funciones retornan "null" si ningún registro cumple con la condición del "where", excepto "count" que en tal caso retorna cero.

El tipo de dato del campo determina las funciones que se pueden emplear con ellas.

Las relaciones entre las funciones de agrupamiento y los tipos de datos son las siguientes:

- count: se puede emplear con cualquier tipo de dato.

- min y max: con cualquier tipo de dato.

- sum y avg: sólo en campos de tipo numérico.

La función "sum()" retorna la suma de los valores que contiene el campo especificado. Si queremos saber la cantidad total de libros que tenemos disponibles para la venta, debemos sumar todos los valores del campo "cantidad":

```sql
select sum(cantidad)
  from libros;
```

La función "avg()" retorna el valor promedio de un campo numérico. Igual que "sum", "min" y "max", ignora los valores nulos.

```sql
select avg(precio)
  from libros
  where titulo like '%PHP%';
```
