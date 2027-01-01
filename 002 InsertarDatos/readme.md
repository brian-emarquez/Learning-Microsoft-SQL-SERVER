### Insertar datos

Para agregar un registro usamos `insert into`, con la lista de campos y la lista de valores en el mismo orden:

```sql
insert into usuarios (nombre, clave) values ('brian', '123acd');
```

Para ver los registros de la tabla:

```sql
select * from usuarios;
```

También se pueden insertar varios registros en una sola sentencia:

```sql
insert into usuarios (nombre, clave)
  values ('brian', '123acd'),
         ('maria', '124acd');
```

Las cadenas se escriben entre comillas simples.
