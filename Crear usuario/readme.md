## Crear usuario en SQL Server

Un **login** permite conectarse al servidor; un **usuario** da acceso a una base de datos concreta.

```sql
-- 1. Login en el servidor (reemplace la clave por una propia y segura)
use master;
go
create login usuario_lectura
  with password = '<escriba-una-clave-segura>', check_policy = on;
go

-- 2. Usuario en la base de datos
use bd1;
go
create user usuario_lectura for login usuario_lectura;
go

-- 3. Permisos: solo los necesarios
alter role db_datareader add member usuario_lectura;    -- leer
-- alter role db_datawriter add member usuario_lectura; -- escribir
```

Para usar logins de SQL Server, la instancia debe tener activado el modo de autenticación mixto.

Evite usar `sa` o asignar `db_owner` y `sysadmin` a las aplicaciones, y no guarde claves reales en el repositorio.

**Eliminar**

```sql
use bd1;
go
drop user if exists usuario_lectura;
go
drop login usuario_lectura;
```
