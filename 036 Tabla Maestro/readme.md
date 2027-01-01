## Tabla maestro / detalle con C#

Un cliente (maestro) puede tener muchas facturas (detalle). La clave foránea `FK_Facturas_Clientes` impide guardar una factura de un cliente inexistente.

![Formulario maestro detalle](assets/maestro.png)

1. Ejecute `scripts.sql`: crea la base de datos `MaestroDetalle`, las tablas y los datos de prueba. Si las tablas ya existen, **las borra y las vuelve a crear**.
2. Descomprima `MestroDetalle1.rar` y abra la solución en Visual Studio.
3. En `App.config`, cambie `Data Source` por el nombre de su servidor.
