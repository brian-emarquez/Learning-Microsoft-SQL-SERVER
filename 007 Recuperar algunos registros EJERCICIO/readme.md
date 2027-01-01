### Recuperar algunos registros (where): ejercicios

- `Where_Ejercicio.sql`: tabla "agenda". El enunciado está al comienzo del archivo.
- `Where_Ejercicio_2.sql`: tabla "libros", con consultas por autor, editorial y título.

Los números de teléfono se guardan como texto, por lo que se comparan entre comillas:

```sql
select nombre from agenda where telefono = '4545454';
```
