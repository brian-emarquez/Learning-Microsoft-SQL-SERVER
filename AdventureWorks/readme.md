## Base de datos de ejemplo AdventureWorks

`AdventureWorksDW2022.bak` es una copia de seguridad de la versión *Data Warehouse*. Requiere SQL Server 2022 o superior.

[Página oficial de AdventureWorks](https://learn.microsoft.com/es-es/sql/samples/adventureworks-install-configure)

**Restaurar con SSMS**

1. Copie el archivo `.bak` en la carpeta de copias de seguridad de su instancia.
2. Clic derecho en *Databases* > *Restore Database...* > *Device* y seleccione el archivo.

**Restaurar con T-SQL**

Cambie las rutas por las de su instancia. La primera sentencia muestra los nombres lógicos que se usan en `move`:

```sql
restore filelistonly
  from disk = 'C:\ruta\AdventureWorksDW2022.bak';

restore database AdventureWorksDW2022
  from disk = 'C:\ruta\AdventureWorksDW2022.bak'
  with move 'AdventureWorksDW2022' to 'C:\ruta\AdventureWorksDW2022.mdf',
       move 'AdventureWorksDW2022_log' to 'C:\ruta\AdventureWorksDW2022_log.ldf';
```
