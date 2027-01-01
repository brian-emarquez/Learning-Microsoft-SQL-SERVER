## Comandos

**Contar tablas de una base de datos**

```sql
use bd1;
go

select count(*)
  from information_schema.tables
  where table_type = 'BASE TABLE';
```
