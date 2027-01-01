### Búsqueda de patrones (like)

"like" y "not like" son operadores relacionales que comparan cadenas con un patrón.

| Comodín | Significado |
|:-------:|-------------|
| `%` | Cualquier cantidad de caracteres, incluso ninguno |
| `_` | Un solo carácter |
| `[P-S]` | Un carácter dentro del rango o conjunto |
| `[^PN]` | Un carácter que no está en el conjunto |

```sql
select * from libros where autor like '%Borges%';
select * from libros where titulo not like 'M%';
select * from libros where autor like '%Carrol_';
select * from libros where editorial like '[P-S]%';
select * from libros where editorial like '[^PN]%';
```

Un patrón que comienza con `%` no puede aprovechar la búsqueda en un índice y resulta lento en tablas grandes.
