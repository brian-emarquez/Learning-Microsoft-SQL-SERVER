### Null

"null" significa "dato desconocido" o "valor inexistente". No es lo mismo que un valor "0", una cadena vacía o una cadena literal "null".

```sql
 create table libros(
  titulo varchar(30) not null,
  autor varchar(20) not null,
  editorial varchar(15) null,
  precio float
 );
 ```

Un campo definido "not null" no admite valores nulos; si no se indica nada, los admite. Intentar guardar "null" en "titulo" genera un error.

Para buscar valores nulos se usa "is null" o "is not null", nunca "=":

```sql
select * from libros where editorial is null;
select * from libros where editorial is not null;
```
